// ignore_for_file: omit_local_variable_types

import "dart:typed_data";

import "package:cbor/cbor.dart";
import "package:collection/collection.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "../../binary/binary_reader.dart";
import "../../binary/binary_writer.dart";
import "../exceptions/signing_exceptions.dart";
import "../hd/address/cardano_address.dart";
import "../hd/signing/drep_diff_info.dart";
import "../hd/signing/proposal_diff_info.dart";
import "../hd/signing/signing_types.dart";
import "../hd/signing/vote_info.dart";
import "../hd/util/CborDeserializationException.dart";
import "../utils/cbor_scan.dart";
import "../utils/transformations.dart";
import "0_body/0_inputs/transaction_input.dart";
import "0_body/19_voting/gov_action_id.dart";
import "0_body/4_cert/certificate.dart";
import "0_body/transaction_body.dart";
import "1_witness_set/witness_set.dart";
import "cbor_encodable.dart";
import "metadata.dart";
import "shared/asset.dart";
import "shared/utxo.dart";
import "tx_effects.dart";

part "transaction.freezed.dart";

bool debugAssertEnabled = false;

void conditionalAssert(bool Function() fct, [String? message]) {
  if (debugAssertEnabled) {
    assert(fct(), message);
  }
}

/// outer wrapper of a Cardano blockchain transaction.
@Freezed(copyWith: false) // hand-written below, see [$CardanoTransactionCopyWith]
sealed class CardanoTransaction with _$CardanoTransaction implements CborEncodable {
  factory CardanoTransaction({
    required CardanoTransactionBody body,
    required WitnessSet witnessSet,
    required bool? isValidDi,
    required CBORMetadata? auxiliaryData,
    required bool overrideBodyMetadataHash, // NEVER USE THIS FOR PARTIAL SIGN
  }) => CardanoTransaction._hidden(
    body: overrideBodyMetadataHash
        ? CardanoTransactionBody.create(
            //rebuild body to include metadataHash
            inputs: body.inputs,
            outputs: body.outputs,
            fee: body.fee,
            ttl: body.ttl,
            certs: body.certs,
            withdrawals: body.withdrawals,
            metadataHash: auxiliaryData?.computeBlake2bHash256(),
            //optionally add hash if metadata present
            validityStartInterval: body.validityStartInterval,
            mint: body.mint,
            scriptDataHash: body.scriptDataHash,
            collateral: body.collateral,
            requiredSigners: body.requiredSigners,
            networkId: body.networkId,
            collateralReturn: body.collateralReturn,
            totalCollateral: body.totalCollateral,
            referenceInputs: body.referenceInputs,
            votingProcedures: body.votingProcedures,
            proposalProcedures: body.proposalProcedures,
            currentTreasuryValue: body.currentTreasuryValue,
            donation: body.donation,
          )
        : body,
    witnessSet: witnessSet,
    isValidDi: isValidDi,
    auxiliaryData: auxiliaryData,
  );
  const CardanoTransaction._();

  const factory CardanoTransaction._hidden({
    required CardanoTransactionBody body, // 0
    required WitnessSet witnessSet, // 1
    // null: the transaction array has no isValid flag, [body, witnessSet, auxiliaryData], as in the Dijkstra era's
    // mempool transactions (and pre-Alonzo ones). The ledger treats it as valid. Kept from a parsed transaction so it
    // re-serializes to its bytes.
    required bool? isValidDi, // 2
    required CBORMetadata? auxiliaryData, // 3
    @Default(CborLengthType.definite) CborLengthType lengthType,
  }) = _CardanoTransaction;

  $CardanoTransactionCopyWith<CardanoTransaction> get copyWith => $CardanoTransactionCopyWith(this, (value) => value);

  /// Serializing the result re-encodes the body: for a parsed body that does not re-serialize to its bytes, the
  /// signatures are of [CardanoTransactionBody.blake2bHash256Hex], not of that encoding. Such a transaction has to be
  /// submitted as its original bytes with the new witnesses, as CIP-30 dApps do with the witness set.
  CardanoTransaction copyWithAdditionalSignatures(WitnessSet additionalWitnessSet) =>
      copyWith(witnessSet: witnessSet + additionalWitnessSet);

  /// See [CardanoTransactionBody.hasAscendingKeyOrder].
  bool get hasAscendingBodyKeyOrder => body.hasAscendingKeyOrder;

  /// The body is parsed from its bytes in [transactionBytes], see [CardanoTransactionBody.deserializeBytes]. Its hash
  /// is theirs, which [serializeAsBytes] need not reproduce, see [copyWithAdditionalSignatures].
  factory CardanoTransaction.deserializeBytes(Uint8List transactionBytes) {
    final list = cbor.decode(transactionBytes) as CborList;
    // if (list.length != 1) throw CborDeserializationException();
    final tx = list.length == 1 ? list[0] as CborList : list;

    // [body, witnessSet, isValid, auxiliaryData] up to Conway, or [body, witnessSet, auxiliaryData] without the flag,
    // which the Dijkstra era recommends for transactions submitted to the mempool (the block producer sets it)
    final (CborValue? cIsValidDi, CborValue cAuxData) = switch (tx.length) {
      4 => (tx[2], tx[3]),
      3 => (null, tx[2]),
      _ => throw CborDeserializationException("transaction has ${tx.length} items instead of 3 or 4"),
    };
    if (cIsValidDi != null && cIsValidDi is! CborBool) {
      throw CborDeserializationException("isValid is ${cIsValidDi.runtimeType} instead of a bool");
    }
    if (cIsValidDi == null && cAuxData is CborBool) {
      throw const CborDeserializationException("transaction without auxiliary data or nil after the isValid flag");
    }

    // the body is the first item of the transaction array, itself the only item of the wrapper array if there is one
    final bodyStart = cborContentStart(transactionBytes, list.length == 1 ? cborContentStart(transactionBytes, 0) : 0);
    final bodyEnd = scanCborItem(transactionBytes, bodyStart).end;

    final result = CardanoTransaction._hidden(
      body: CardanoTransactionBody.deserializeBytes(Uint8List.sublistView(transactionBytes, bodyStart, bodyEnd)),
      witnessSet: WitnessSet.deserialize(cMap: tx[1] as CborMap),
      isValidDi: cIsValidDi is CborBool ? cIsValidDi.value : null,
      auxiliaryData: CBORMetadata.deserialize(cValue: cAuxData),
      lengthType: tx.type,
    );

    conditionalAssert(() => const DeepCollectionEquality().equals(result.serializeAsBytes(), transactionBytes));
    conditionalAssert(() => result.serializeHexString() == transactionBytes.hexEncode());

    return result;
  }

  /// For passing to a worker. Unlike [serializeAsBytes], keeps the body hash: it is of the body bytes as parsed, which
  /// its serialization need not reproduce.
  Uint8List marshal() => useBinaryWriter((writer) {
    writer.writeByteList(body.blake2bHash256.marshal());
    writer.writeByteList(serializeAsBytes());
  });

  /// See [marshal].
  factory CardanoTransaction.unmarshal(Uint8List bytes) => useBinaryReader(bytes, (reader) {
    final blake2bHash256 = Blake2bHash256.unmarshal(reader.readByteList());
    return CardanoTransaction.deserializeBytes(reader.readByteList()).copyWith.body(blake2bHash256: blake2bHash256);
  });

  /// See [CardanoTransaction.deserializeBytes].
  factory CardanoTransaction.deserializeFromHex(String transactionHex) {
    return CardanoTransaction.deserializeBytes(transactionHex.hexDecode());
  }

  /// The body hash is of [cBody] as package:cbor re-encodes it, not of the bytes it was decoded from, and duplicate keys
  /// in them are not detected. Use [CardanoTransaction.deserializeBytes] for untrusted bytes.
  factory CardanoTransaction.deserialize({
    required CborMap cBody,
    required CborMap cWitnessSet,
    required CborBool cIsValidDi,
    required CborValue cAuxData,
    CborLengthType lengthType = CborLengthType.definite,
  }) {
    final body = CardanoTransactionBody.deserialize(cMap: cBody);
    final WitnessSet witnessSet = WitnessSet.deserialize(cMap: cWitnessSet);
    final CBORMetadata auxiliaryData = CBORMetadata.deserialize(cValue: cAuxData);

    return CardanoTransaction._hidden(
      body: body,
      witnessSet: witnessSet,
      isValidDi: cIsValidDi.value,
      auxiliaryData: auxiliaryData,
      lengthType: lengthType,
    );
  }

  @override
  CborList serialize({required bool forJson}) {
    return CborList.of(
      [
        body.serialize(forJson: forJson),
        witnessSet.serialize(forJson: forJson),
        if (isValidDi case final bool isValid) CborBool(isValid),
        auxiliaryData?.serialize(forJson: forJson) ?? const CborNull(),
      ],
      type: lengthType,
    );
  }

  /// Summarises what this transaction does to the wallet identified by [receiveAddressBech32] and [walletUtxos].
  ///
  /// [txDiManagement] decides what happens when [isValidDi] is false. The flag is not part of the signed body and can
  /// be switched after signing without breaking any signature, so the default refuses such transactions by throwing
  /// [TransactionMarkedInvalidException]. Only pass a `dangerously*` option for transactions already on chain; see
  /// [TxDiManagement].
  ///
  /// The collateral is not part of the summary, so a transaction whose collateral exposure (the wallet's collateral
  /// inputs minus the collateral return to [receiveAddressBech32]) is above [maxCollateralAdaExposure] ADA or includes
  /// native tokens is refused with [CollateralExposureTooHighException].
  ///
  /// Built on [TxEffects], which has every effect of the body without the wallet's UTxOs; this resolves them.
  TxDiff diff({
    required String receiveAddressBech32,
    required String drepCredential,
    required String constitutionalCommitteeColdCredential,
    required String constitutionalCommitteeHotCredential,
    required Iterable<Utxo> walletUtxos,
    TxDiManagement txDiManagement = TxDiManagement.safeAlwaysReject,
    double maxCollateralAdaExposure = 15.0,
  }) {
    final drepCredentialBytes = drepCredential.hexDecode();
    final constitutionalCommitteeColdCredentialBytes = constitutionalCommitteeColdCredential.hexDecode();
    final constitutionalCommitteeHotCredentialBytes = constitutionalCommitteeHotCredential.hexDecode();

    final receiveAddress = CardanoAddress.fromBech32OrBase58(receiveAddressBech32);
    final stakeCredentialsBytes = receiveAddress.stakeCredentialsBytes;
    final stakeBech32Address = receiveAddress.stakeBech32Encoded;
    if (stakeBech32Address == null) {
      throw Exception("receiveAddressBech32 is not a base or stake address: $receiveAddressBech32");
    }

    final effects = TxEffects.of(this);
    final wallet = TxEffectsWallet(
      receiveAddress: receiveAddress,
      dRepKeyHash: drepCredentialBytes,
      committeeColdKeyHash: constitutionalCommitteeColdCredentialBytes,
      committeeHotKeyHash: constitutionalCommitteeHotCredentialBytes,
    );

    final utxoByHashAndId = walletUtxos.groupFoldBy(
      (e) => "${e.identifier.transactionHash.hexValue}#${e.identifier.index}",
      (previous, element) => element,
    );
    List<Utxo> walletUtxosOf(List<CardanoTransactionInput> inputs) =>
        inputs.map((e) => utxoByHashAndId["${e.transactionHash.hexValue}#${e.index}"]).nonNulls.toList();
    Value sumOf(Iterable<Value> values, {BigInt? lovelace}) => values.fold(
      Value.v0(lovelace: CborInt(lovelace ?? BigInt.zero)),
      (previousValue, element) => previousValue + element,
    );

    // The ledger takes the collateral inputs and creates only the collateral return if a script fails. The requester
    // can arrange that (script evaluation is fixed by the body, and isValid can be switched after signing), so the
    // wallet's collateral is at risk whatever the transaction is meant to do.
    final collateralFromThisWallet = walletUtxosOf(effects.collateralInputs);
    final collateralSpent = sumOf(collateralFromThisWallet.map((e) => e.content.value));
    final collateralReturn = effects.collateralReturn;
    final collateralReturned = collateralReturn != null && wallet.isOwnOutput(collateralReturn)
        ? collateralReturn.value
        : Value.v0(lovelace: CborInt(BigInt.zero));
    final collateralExposure = collateralSpent - collateralReturned;
    final exposesTokens = collateralExposure.multiAssets.any(
      (e) => e.assets.any((a) => a.value.toBigInt() > BigInt.zero),
    );
    if (collateralExposure.lovelace.toBigInt() / BigInt.from(1000000) > maxCollateralAdaExposure || exposesTokens) {
      throw CollateralExposureTooHighException(
        txHash: body.blake2bHash256Hex(),
        exposure: collateralExposure,
        maxAdaExposure: maxCollateralAdaExposure,
        walletAddressBech32: receiveAddressBech32,
      );
    }

    // The isValid flag is not covered by the signature (witnesses sign the body hash only) and can be switched after
    // signing, so it is only trustworthy for transactions already on chain. See TxDiManagement.
    if (isValidDi == false) {
      switch (txDiManagement) {
        case TxDiManagement.safeAlwaysReject:
          throw TransactionMarkedInvalidException(txHash: body.blake2bHash256Hex());
        case TxDiManagement.dangerouslyAssumeOnlyCollateralBurnOnInvalidDi:
          // Phase-2 script validation failed: the ledger consumes the collateral inputs and creates only the
          // collateral return output. Regular inputs, outputs, withdrawals, certificates, votes and proposals have no
          // effect.
          return TxDiff(
            diff: collateralReturned - collateralSpent,
            usedUtxos: collateralFromThisWallet,
            stakeDelegationPoolId: null,
            dRepDelegation: null,
            dRepRegistration: null,
            dRepUpdate: null,
            authorizeConstitutionalCommitteeHot: null,
            resignConstitutionalCommitteeCold: null,
            votes: const [],
            proposals: const [],
            dRepDeregistration: false,
            stakeDeregistration: false,
          );
        case TxDiManagement.dangerouslyAssumeTrue:
        // Summarised below as if the flag were true: this is what a flipped flag makes the body do.
      }
    }

    // The summary below matches the wallet's certificates, withdrawals and votes by hash only, not by credential type
    // as TxEffectsWallet does, and takes the withdrawal reward address from stakeBech32Encoded, which is always a key
    // one. Kept as it was: TxDiff is pinned by tx_diff_characterization_test.dart.
    final consumedUtxosFromThisWallet = walletUtxosOf(effects.inputs);
    final withdrawn = effects.withdrawals
        .where((item) => item.stakeAddressBech32 == stakeBech32Address)
        .fold(BigInt.zero, (previousValue, element) => previousValue + element.coin);
    final incoming = sumOf(effects.ownOutputs(wallet).map((e) => e.value));
    final outgoing = sumOf(consumedUtxosFromThisWallet.map((e) => e.content.value), lovelace: withdrawn);

    final thisWalletVotes = effects.votes
        .where(
          (e) =>
              e.voter.vKeyHash.deepEquals(drepCredentialBytes) ||
              e.voter.vKeyHash.deepEquals(constitutionalCommitteeHotCredentialBytes),
        )
        .map((e) => VoteInfo(action: e.action, vote: e.procedure.vote))
        .toList();

    final bodyHash = body.blake2bHash256Hex();
    final certificates = effects.certificates;

    bool isWalletStake(Uint8List vKeyHash) => vKeyHash.deepEquals(stakeCredentialsBytes);
    bool isWalletDRep(Uint8List vKeyHash) => vKeyHash.deepEquals(drepCredentialBytes);

    return TxDiff(
      diff: incoming - outgoing,
      usedUtxos: consumedUtxosFromThisWallet,
      stakeDelegationPoolId: certificates
          .map(
            (e) => switch (e) {
              Certificate_StakeRegistrationLegacy() => null,
              Certificate_StakeDeRegistrationLegacy() => null,
              Certificate_StakeDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.stakePoolId : null,
              Certificate_PoolRegistration() => null,
              Certificate_PoolRetirement() => null,
              Certificate_StakeRegistration() => null,
              Certificate_StakeDeRegistration() => null,
              Certificate_VoteDelegation() => null,
              Certificate_StakeVoteDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.stakePoolId : null,
              Certificate_StakeRegistrationDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.stakePoolId : null,
              Certificate_VoteRegistrationDelegation() => null,
              Certificate_StakeVoteRegistrationDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.stakePoolId : null,
              Certificate_AuthorizeCommitteeHot() => null,
              Certificate_ResignCommitteeCold() => null,
              Certificate_RegisterDRep() => null,
              Certificate_UnregisterDRep() => null,
              Certificate_UpdateDRep() => null,
            },
          )
          .nonNulls
          .lastOrNull
          ?.bech32PoolId,
      authorizeConstitutionalCommitteeHot: certificates
          .map(
            (e) => switch (e) {
              Certificate_AuthorizeCommitteeHot() =>
                e.committeeColdCredential.vKeyHash.deepEquals(constitutionalCommitteeColdCredentialBytes)
                    ? e.committeeHotCredential
                    : null,
              _ => null,
            },
          )
          .nonNulls
          .lastOrNull,
      resignConstitutionalCommitteeCold: certificates
          .map(
            (e) => switch (e) {
              Certificate_ResignCommitteeCold() =>
                e.committeeColdCredential.vKeyHash.deepEquals(constitutionalCommitteeColdCredentialBytes)
                    ? e.committeeColdCredential
                    : null,
              _ => null,
            },
          )
          .nonNulls
          .lastOrNull,
      dRepDelegation: certificates
          .map(
            (e) => switch (e) {
              Certificate_VoteDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.dRep : null,
              Certificate_StakeVoteDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.dRep : null,
              Certificate_VoteRegistrationDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.dRep : null,
              Certificate_StakeVoteRegistrationDelegation() =>
                e.stakeCredential.vKeyHash.deepEquals(stakeCredentialsBytes) ? e.dRep : null,
              Certificate_StakeRegistrationLegacy() => null,
              Certificate_StakeDeRegistrationLegacy() => null,
              Certificate_StakeDelegation() => null,
              Certificate_PoolRegistration() => null,
              Certificate_PoolRetirement() => null,
              Certificate_StakeRegistration() => null,
              Certificate_StakeDeRegistration() => null,
              Certificate_StakeRegistrationDelegation() => null,
              Certificate_AuthorizeCommitteeHot() => null,
              Certificate_ResignCommitteeCold() => null,
              Certificate_RegisterDRep() => null,
              Certificate_UnregisterDRep() => null,
              Certificate_UpdateDRep() => null,
            },
          )
          .nonNulls
          .lastOrNull,
      dRepRegistration: certificates
          .map(
            (e) => switch (e) {
              Certificate_RegisterDRep() =>
                e.dRepCredential.vKeyHash.deepEquals(drepCredentialBytes)
                    ? DRepDiffInfo(
                        dRepId: e.dRepCredential.vKeyHash.bech32Encode("drep"),
                        metadataUrl: e.anchor?.anchorUrl,
                      )
                    : null,
              _ => null,
            },
          )
          .nonNulls
          .lastOrNull,
      dRepUpdate: certificates
          .map(
            (e) => switch (e) {
              Certificate_UpdateDRep() =>
                e.dRepCredential.vKeyHash.deepEquals(drepCredentialBytes)
                    ? DRepDiffInfo(
                        dRepId: e.dRepCredential.vKeyHash.bech32Encode("drep"),
                        metadataUrl: e.anchor?.anchorUrl,
                      )
                    : null,
              _ => null,
            },
          )
          .nonNulls
          .lastOrNull,
      // Certificates apply in order, so the last one that registers or deregisters the wallet's credential decides
      // its state after the transaction. Certificates of other credentials do not change it.
      dRepDeregistration:
          certificates
              .map(
                (e) => switch (e) {
                  Certificate_RegisterDRep() when isWalletDRep(e.dRepCredential.vKeyHash) => false,
                  Certificate_UnregisterDRep() when isWalletDRep(e.dRepCredential.vKeyHash) => true,
                  _ => null,
                },
              )
              .nonNulls
              .lastOrNull ??
          false,
      stakeDeregistration:
          certificates
              .map(
                (e) => switch (e) {
                  Certificate_StakeRegistrationLegacy() when isWalletStake(e.stakeCredential.vKeyHash) => false,
                  Certificate_StakeRegistration() when isWalletStake(e.stakeCredential.vKeyHash) => false,
                  Certificate_StakeRegistrationDelegation() when isWalletStake(e.stakeCredential.vKeyHash) => false,
                  Certificate_VoteRegistrationDelegation() when isWalletStake(e.stakeCredential.vKeyHash) => false,
                  Certificate_StakeVoteRegistrationDelegation() when isWalletStake(e.stakeCredential.vKeyHash) => false,
                  Certificate_StakeDeRegistrationLegacy() when isWalletStake(e.stakeCredential.vKeyHash) => true,
                  Certificate_StakeDeRegistration() when isWalletStake(e.stakeCredential.vKeyHash) => true,
                  _ => null,
                },
              )
              .nonNulls
              .lastOrNull ??
          false,
      proposals: effects.proposals
          .mapIndexed(
            (index, e) => ProposalDiffInfo(
              proposalId: GovActionId(transactionId: bodyHash, govActionIndex: index),
              proposal: e.govAction,
            ),
          )
          .toList(),
      votes: thisWalletVotes,
    );
  }
}

// ponytail: hand-written copy of the copyWith freezed 3 generated. freezed 4 builds it on the
// public `CardanoTransaction(...)` factory instead of `_hidden` (https://github.com/rrousselGit/freezed/issues/1376).
// Back to `@freezed` once that is fixed.
abstract mixin class $CardanoTransactionCopyWith<$Res> {
  factory $CardanoTransactionCopyWith(CardanoTransaction value, $Res Function(CardanoTransaction) then) =
      _CardanoTransactionCopyWithImpl;

  @useResult
  $Res call({
    CardanoTransactionBody body,
    WitnessSet witnessSet,
    bool? isValidDi,
    CBORMetadata? auxiliaryData,
    CborLengthType lengthType,
  });

  $CardanoTransactionBodyCopyWith<$Res> get body;
  $WitnessSetCopyWith<$Res> get witnessSet;
  $CBORMetadataCopyWith<$Res>? get auxiliaryData;
}

class _CardanoTransactionCopyWithImpl<$Res> implements $CardanoTransactionCopyWith<$Res> {
  _CardanoTransactionCopyWithImpl(this._self, this._then);

  final CardanoTransaction _self;
  final $Res Function(CardanoTransaction) _then;

  @override
  $Res call({
    CardanoTransactionBody? body,
    WitnessSet? witnessSet,
    Object? isValidDi = freezed,
    Object? auxiliaryData = freezed,
    CborLengthType? lengthType,
  }) => _then(
    CardanoTransaction._hidden(
      body: body ?? _self.body,
      witnessSet: witnessSet ?? _self.witnessSet,
      isValidDi: freezed == isValidDi ? _self.isValidDi : (isValidDi is bool ? isValidDi : null),
      auxiliaryData: freezed == auxiliaryData ? _self.auxiliaryData : auxiliaryData as CBORMetadata?,
      lengthType: lengthType ?? _self.lengthType,
    ),
  );

  @override
  $CardanoTransactionBodyCopyWith<$Res> get body =>
      $CardanoTransactionBodyCopyWith(_self.body, (value) => call(body: value));

  @override
  $WitnessSetCopyWith<$Res> get witnessSet => $WitnessSetCopyWith(_self.witnessSet, (value) => call(witnessSet: value));

  @override
  $CBORMetadataCopyWith<$Res>? get auxiliaryData {
    final auxiliaryData = _self.auxiliaryData;
    return auxiliaryData == null ? null : $CBORMetadataCopyWith(auxiliaryData, (value) => call(auxiliaryData: value));
  }
}

extension _Uint8ListX on Uint8List {
  bool deepEquals(Uint8List? other) {
    if (other == null) return false;
    const ListEquality().equals(this, other);
    if (length != other.length) return false;
    for (var i = 0; i < length; i++) {
      if (this[i] != other[i]) return false;
    }
    return true;
  }
}
