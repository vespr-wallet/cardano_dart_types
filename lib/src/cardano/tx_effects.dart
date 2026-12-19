import "dart:typed_data";

import "package:cbor/cbor.dart";
import "package:collection/collection.dart";

import "../hd/ada_types.dart";
import "../hd/address/cardano_address.dart";
import "../utils/sugar.dart";
import "../utils/transformations.dart";
import "0_body/0_inputs/transaction_input.dart";
import "0_body/19_voting/gov_action_id.dart";
import "0_body/19_voting/voter.dart";
import "0_body/19_voting/voting_procedure.dart";
import "0_body/1_outputs/transaction_output.dart";
import "0_body/20_proposal/proposal_procedure.dart";
import "0_body/4_cert/certificate.dart";
import "0_body/4_cert/credential.dart";
import "0_body/5_withdraw/withdraw.dart";
import "shared/address.dart";
import "shared/asset.dart";
import "transaction.dart";

/// What a transaction does, decoded from its body alone: no UTxOs and no wallet state.
///
/// Every list holds every entry of the body, in body order (an absent field is an empty list), so nothing is summarised
/// away: several certificates of one kind, or ones for someone else's credentials, are all here. [TxEffectsWallet]
/// tells the wallet's own outputs, certificates and withdrawals from the others.
///
/// The `isValid` flag is not an effect of the body, see `TxDiManagement`: [CardanoTransaction.diff] handles it.
final class TxEffects {
  const TxEffects._({
    required this.inputs,
    required this.outputs,
    required this.fee,
    required this.ttl,
    required this.validityStart,
    required this.certificates,
    required this.withdrawals,
    required this.votes,
    required this.proposals,
    required this.mint,
    required this.collateralInputs,
    required this.collateralReturn,
    required this.totalCollateral,
    required this.requiredSigners,
    required this.referenceInputs,
    required this.networkId,
    required this.currentTreasuryValue,
    required this.donation,
    required this.hasAuxiliaryData,
    required this.hasAuxiliaryDataHash,
    required this.hasScriptDataHash,
  });

  factory TxEffects.of(CardanoTransaction tx) {
    final body = tx.body;
    final auxiliaryData = tx.auxiliaryData;
    return TxEffects._(
      inputs: body.inputs.data,
      outputs: body.outputs.map(TxOutputEffect._of).toList(),
      fee: body.fee.toBigInt(),
      ttl: body.ttl?.toBigInt(),
      validityStart: body.validityStartInterval?.toBigInt(),
      certificates: body.certs?.certificates ?? const [],
      withdrawals: body.withdrawals ?? const [],
      votes: [
        for (final MapEntry(key: voter, value: (procedures, _)) in (body.votingProcedures?.voting ?? const {}).entries)
          for (final MapEntry(key: action, value: procedure) in procedures.entries)
            TxVoteEffect._(voter: voter, action: action, procedure: procedure),
      ],
      proposals: body.proposalProcedures ?? const [],
      mint: body.mint ?? const [],
      collateralInputs: body.collateral?.data ?? const [],
      collateralReturn: body.collateralReturn?.let(TxOutputEffect._of),
      totalCollateral: body.totalCollateral?.toBigInt(),
      requiredSigners: body.requiredSigners?.signersBytes ?? const [],
      referenceInputs: body.referenceInputs?.data ?? const [],
      networkId: body.networkId,
      currentTreasuryValue: body.currentTreasuryValue?.toBigInt(),
      donation: body.donation?.toBigInt(),
      // a parsed transaction without auxiliary data has a null one
      hasAuxiliaryData: auxiliaryData != null && auxiliaryData.value is! CborNull,
      hasAuxiliaryDataHash: body.metadataHash != null,
      hasScriptDataHash: body.scriptDataHash != null,
    );
  }

  /// The inputs it spends, whoever owns them.
  final List<CardanoTransactionInput> inputs;
  final List<TxOutputEffect> outputs;
  final BigInt fee;

  /// The slot from which it is no longer valid.
  final BigInt? ttl;

  /// The slot from which it is valid.
  final BigInt? validityStart;
  final List<Certificate> certificates;
  final List<Withdraw> withdrawals;

  /// One per voter and governance action.
  final List<TxVoteEffect> votes;
  final List<ProposalProcedure> proposals;

  /// Negative quantities burn.
  final List<MultiAsset> mint;

  /// Taken, and only [collateralReturn] created, if a script fails.
  final List<CardanoTransactionInput> collateralInputs;
  final TxOutputEffect? collateralReturn;
  final BigInt? totalCollateral;

  /// Key hashes that have to sign it.
  final List<Uint8List> requiredSigners;
  final List<CardanoTransactionInput> referenceInputs;
  final NetworkId? networkId;
  final BigInt? currentTreasuryValue;

  /// Lovelace given to the treasury.
  final BigInt? donation;

  /// Whether it carries auxiliary data (metadata or scripts).
  final bool hasAuxiliaryData;

  /// Whether the body commits to auxiliary data. Nothing here checks that the hash matches [hasAuxiliaryData]'s data.
  final bool hasAuxiliaryDataHash;

  /// Whether the body commits to redeemers, datums and cost models, so it runs scripts.
  final bool hasScriptDataHash;

  /// The outputs to the wallet's receive address.
  Iterable<TxOutputEffect> ownOutputs(TxEffectsWallet wallet) => outputs.where(wallet.isOwnOutput);

  /// The outputs to any other address, the wallet's other addresses included.
  Iterable<TxOutputEffect> otherOutputs(TxEffectsWallet wallet) => outputs.whereNot(wallet.isOwnOutput);

  /// The certificates for one of the wallet's credentials, see [TxEffectsWallet.isOwnCertificate].
  Iterable<Certificate> ownCertificates(TxEffectsWallet wallet) => certificates.where(wallet.isOwnCertificate);

  /// The certificates for anyone else's credentials and all pool certificates.
  Iterable<Certificate> otherCertificates(TxEffectsWallet wallet) => certificates.whereNot(wallet.isOwnCertificate);

  /// The withdrawals from the wallet's reward account.
  Iterable<Withdraw> ownWithdrawals(TxEffectsWallet wallet) => withdrawals.where(wallet.isOwnWithdrawal);

  /// The withdrawals from any other reward account.
  Iterable<Withdraw> otherWithdrawals(TxEffectsWallet wallet) => withdrawals.whereNot(wallet.isOwnWithdrawal);
}

/// An output of a transaction, or its collateral return.
final class TxOutputEffect {
  const TxOutputEffect._({
    required this.address,
    required this.value,
    required this.hasDatum,
    required this.hasScriptRef,
  });

  factory TxOutputEffect._of(CardanoTransactionOutput output) => switch (output) {
    CardanoTransactionOutput_Legacy(:final address, :final value, :final outDatumHash) => TxOutputEffect._(
      address: address,
      value: value,
      hasDatum: outDatumHash != null,
      hasScriptRef: false,
    ),
    CardanoTransactionOutput_PostAlonzo(:final address, :final value, :final outDatum, :final scriptRef) =>
      TxOutputEffect._(address: address, value: value, hasDatum: outDatum != null, hasScriptRef: scriptRef != null),
  };

  final Address address;
  final Value value;

  /// Whether it carries a datum or a datum hash.
  final bool hasDatum;
  final bool hasScriptRef;

  /// Bech32, or base58 for a Byron address.
  String get addressBech32 => address.base58OrBech32Value;
}

/// A vote of one voter on one governance action.
final class TxVoteEffect {
  const TxVoteEffect._({required this.voter, required this.action, required this.procedure});

  final Voter voter;
  final GovActionId action;
  final VotingProcedure procedure;
}

/// The wallet's own credentials, to tell its effects from others'. They are all key hashes: a wallet has no scripts,
/// so a script credential with the same hash is someone else's.
final class TxEffectsWallet {
  TxEffectsWallet({
    required this.receiveAddress,
    required Uint8List dRepKeyHash,
    required Uint8List committeeColdKeyHash,
    required Uint8List committeeHotKeyHash,
  }) : dRepCredential = Credential(CredType.ADDR_KEY_HASH, dRepKeyHash),
       committeeColdCredential = Credential(CredType.ADDR_KEY_HASH, committeeColdKeyHash),
       committeeHotCredential = Credential(CredType.ADDR_KEY_HASH, committeeHotKeyHash),
       stakeCredential = _stakeCredentialOf(receiveAddress);

  /// The only address whose outputs are the wallet's.
  final CardanoAddress receiveAddress;

  /// The stake credential of [receiveAddress], null if it has none (an enterprise, pointer or Byron address).
  final Credential? stakeCredential;
  final Credential dRepCredential;
  final Credential committeeColdCredential;
  final Credential committeeHotCredential;

  /// The reward address of [stakeCredential], on [receiveAddress]'s network.
  late final String? rewardAddressBech32 = stakeCredential?.let(
    (credential) => [
      switch (credential.type) {
            CredType.ADDR_KEY_HASH => 0xe0,
            CredType.SCRIPT_HASH => 0xf0,
          } |
          (receiveAddress.bytes.first & 0x0f),
      ...credential.vKeyHash,
    ].addressBech32Encode(),
  );

  static Credential? _stakeCredentialOf(CardanoAddress address) {
    final header = address.bytes.first;
    final hash = address.stakeCredentialsBytes;
    final CredType? type = switch (address.addressType) {
      // header 0b00x0 (key) or 0b00x1 (script) for the stake part, see CIP-19
      AddressType.base => header & 0x20 == 0 ? CredType.ADDR_KEY_HASH : CredType.SCRIPT_HASH,
      // header 0b1110 (key) or 0b1111 (script)
      AddressType.reward => header & 0x10 == 0 ? CredType.ADDR_KEY_HASH : CredType.SCRIPT_HASH,
      AddressType.pointer || AddressType.enterprise || AddressType.byron => null,
    };
    return type == null || hash == null ? null : Credential(type, hash);
  }

  bool isOwnOutput(TxOutputEffect output) =>
      const ListEquality<int>().equals(output.address.value, receiveAddress.bytes);

  bool isOwnWithdrawal(Withdraw withdrawal) => withdrawal.stakeAddressBech32 == rewardAddressBech32;

  /// Whether [certificate] acts on one of the wallet's credentials: [stakeCredential] for stake registrations and
  /// delegations, [dRepCredential] for DRep certificates, [committeeColdCredential] for committee ones. Pool
  /// certificates never do: a wallet runs no pool, even if it is a pool's owner or reward account.
  bool isOwnCertificate(Certificate certificate) => switch (certificate) {
    Certificate_StakeRegistrationLegacy(:final stakeCredential) ||
    Certificate_StakeDeRegistrationLegacy(:final stakeCredential) ||
    Certificate_StakeDelegation(:final stakeCredential) ||
    Certificate_StakeRegistration(:final stakeCredential) ||
    Certificate_StakeDeRegistration(:final stakeCredential) ||
    Certificate_VoteDelegation(:final stakeCredential) ||
    Certificate_StakeVoteDelegation(:final stakeCredential) ||
    Certificate_StakeRegistrationDelegation(:final stakeCredential) ||
    Certificate_VoteRegistrationDelegation(:final stakeCredential) ||
    Certificate_StakeVoteRegistrationDelegation(:final stakeCredential) => _same(stakeCredential, this.stakeCredential),
    Certificate_PoolRegistration() || Certificate_PoolRetirement() => false,
    Certificate_AuthorizeCommitteeHot(:final committeeColdCredential) ||
    Certificate_ResignCommitteeCold(:final committeeColdCredential) => _same(
      committeeColdCredential,
      this.committeeColdCredential,
    ),
    Certificate_RegisterDRep(:final dRepCredential) ||
    Certificate_UnregisterDRep(:final dRepCredential) ||
    Certificate_UpdateDRep(:final dRepCredential) => _same(dRepCredential, this.dRepCredential),
  };

  // not Credential's ==, which also compares the CBOR length type
  static bool _same(Credential credential, Credential? own) =>
      own != null && credential.type == own.type && const ListEquality<int>().equals(credential.vKeyHash, own.vKeyHash);
}
