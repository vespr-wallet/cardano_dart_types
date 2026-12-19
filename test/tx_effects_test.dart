import "dart:typed_data";

import "package:cardano_dart_types/cardano_dart_types.dart";
import "package:test/test.dart";

import "test_utils/fixtures.dart";
import "test_utils/tx_diff_cases.dart";
import "test_utils/tx_fixtures.dart";

void main() {
  TxEffectsWallet walletAt(String receiveAddressBech32) => TxEffectsWallet(
    receiveAddress: CardanoAddress.fromBech32(receiveAddressBech32),
    dRepKeyHash: walletDRepHex.hexDecode(),
    committeeColdKeyHash: walletCcColdHex.hexDecode(),
    committeeHotKeyHash: walletCcHotHex.hexDecode(),
  );
  final wallet = walletAt(walletAddressBech32);
  final actionA = GovActionId(transactionId: "e1" * 32, govActionIndex: 0);
  final actionB = GovActionId(transactionId: "e2" * 32, govActionIndex: 1);
  Voter voter(VoterType type, String hashHex) => Voter(voterType: type, vKeyHash: hashHex.hexDecode());
  final drepVoter = voter(VoterType.DREP_KEY_HASH, walletDRepHex);
  final poolVoter = voter(VoterType.STAKING_POOL_KEY_HASH, otherHashHex);

  group("TxEffects.of", () {
    test("decodes every body field", () {
      final certificates = [
        Certificate.stakeDelegation(stakeCredential: ownStake, stakePoolId: poolA),
        Certificate.stakeDelegation(stakeCredential: ownStake, stakePoolId: poolB),
        Certificate.unregisterDRep(dRepCredential: other, coin: deposit),
      ];
      final withdrawals = [Withdraw(walletRewardBech32, BigInt.one), Withdraw(otherRewardBech32, BigInt.two)];
      final proposal = ProposalProcedure(
        deposit: deposit,
        rewardAccount: walletRewardBech32.bech32Decode(),
        govAction: const GovAction.infoAction(),
        anchor: anchor("https://proposal"),
      );
      final tx = cardanoTx(
        body: txBody(
          inputs: inputs([spendUtxo.identifier, foreignInput]),
          outputs: [
            output(walletAddressBech32, 1000000, datum: OutputDatum.hash(Uint8List(32))),
            output(otherAddressBech32, 2000000, tokens: [token(3)], scriptRef: Uint8List.fromList([0x82, 0x01, 0x40])),
          ],
          fee: BigInt.from(170000),
          ttl: BigInt.from(1000),
          certs: certs(certificates),
          withdrawals: withdrawals,
          metadataHash: Uint8List(32),
          validityStartInterval: BigInt.from(900),
          mint: [token(-4)],
          scriptDataHash: Uint8List(32),
          collateral: inputs([collateralUtxo.identifier]),
          requiredSigners: RequiredSigners(signersBytes: [Uint8List(28)], cborTags: const []),
          networkId: NetworkId.mainnet,
          collateralReturn: output(walletAddressBech32, 4000000),
          totalCollateral: BigInt.from(1000000),
          referenceInputs: inputs([input("33", 1)]),
          votingProcedures: VotingProcedures(
            voting: {
              drepVoter: (
                {
                  actionA: const VotingProcedure(vote: Vote.yes, anchor: null),
                  actionB: const VotingProcedure(vote: Vote.no, anchor: null),
                },
                CborLengthType.definite,
              ),
              poolVoter: ({actionA: const VotingProcedure(vote: Vote.abstain, anchor: null)}, CborLengthType.definite),
            },
          ),
          proposalProcedures: [proposal],
          currentTreasuryValue: BigInt.from(7).toCborInt(),
          donation: BigInt.from(8).toCborInt(),
        ),
        auxiliaryData: CBORMetadata(value: CborMap({const CborSmallInt(674): CborString("hi")})),
      );

      final effects = TxEffects.of(tx);

      expect(effects.inputs, [spendUtxo.identifier, foreignInput]);
      expect(effects.outputs.map((e) => e.addressBech32), [walletAddressBech32, otherAddressBech32]);
      expect(effects.outputs.map((e) => e.value.lovelace.toBigInt()), [BigInt.from(1000000), BigInt.from(2000000)]);
      expect(effects.outputs[1].value.multiAssets, [token(3)]);
      expect(effects.outputs.map((e) => e.hasDatum), [true, false]);
      expect(effects.outputs.map((e) => e.hasScriptRef), [false, true]);
      expect(effects.fee, BigInt.from(170000));
      expect(effects.ttl, BigInt.from(1000));
      expect(effects.validityStart, BigInt.from(900));
      expect(effects.certificates, certificates);
      expect(effects.withdrawals, withdrawals);
      expect(effects.votes.map((e) => (e.voter, e.action, e.procedure.vote)), [
        (drepVoter, actionA, Vote.yes),
        (drepVoter, actionB, Vote.no),
        (poolVoter, actionA, Vote.abstain),
      ]);
      expect(effects.proposals, [proposal]);
      expect(effects.mint, [token(-4)]);
      expect(effects.collateralInputs, [collateralUtxo.identifier]);
      expect(effects.collateralReturn?.addressBech32, walletAddressBech32);
      expect(effects.totalCollateral, BigInt.from(1000000));
      expect(effects.requiredSigners, [Uint8List(28)]);
      expect(effects.referenceInputs, [input("33", 1)]);
      expect(effects.networkId, NetworkId.mainnet);
      expect(effects.currentTreasuryValue, BigInt.from(7));
      expect(effects.donation, BigInt.from(8));
      expect(effects.hasAuxiliaryData, isTrue);
      expect(effects.hasAuxiliaryDataHash, isTrue);
      expect(effects.hasScriptDataHash, isTrue);
    });

    test("an empty body has no effects but its fee", () {
      final effects = TxEffects.of(cardanoTx(body: txBody(fee: BigInt.from(170000))));

      expect(effects.inputs, isEmpty);
      expect(effects.outputs, isEmpty);
      expect(effects.fee, BigInt.from(170000));
      expect(effects.ttl, isNull);
      expect(effects.validityStart, isNull);
      expect(effects.certificates, isEmpty);
      expect(effects.withdrawals, isEmpty);
      expect(effects.votes, isEmpty);
      expect(effects.proposals, isEmpty);
      expect(effects.mint, isEmpty);
      expect(effects.collateralInputs, isEmpty);
      expect(effects.collateralReturn, isNull);
      expect(effects.totalCollateral, isNull);
      expect(effects.requiredSigners, isEmpty);
      expect(effects.referenceInputs, isEmpty);
      expect(effects.networkId, isNull);
      expect(effects.currentTreasuryValue, isNull);
      expect(effects.donation, isNull);
      expect(effects.hasAuxiliaryData, isFalse);
      expect(effects.hasAuxiliaryDataHash, isFalse);
      expect(effects.hasScriptDataHash, isFalse);
    });

    test("a parsed transaction with nil auxiliary data has none", () {
      final tx = CardanoTransaction.deserializeFromHex("84a300d9010280018002182aa0f5f6");

      expect(tx.auxiliaryData, isNotNull);
      expect(TxEffects.of(tx).hasAuxiliaryData, isFalse);
    });

    test("a legacy output with a datum hash has a datum", () {
      final effects = TxEffects.of(
        cardanoTx(
          body: txBody(
            outputs: [
              CardanoTransactionOutput.legacy(
                address: Address.fromBase58OrBech32(otherAddressBech32),
                value: Value.v0(lovelace: BigInt.one.toCborInt()),
                outDatumHash: OutputDatum_Hash(Uint8List(32)),
                lengthType: CborLengthType.definite,
              ),
            ],
          ),
        ),
      );

      expect(effects.outputs.single.hasDatum, isTrue);
      expect(effects.outputs.single.hasScriptRef, isFalse);
    });

    for (final fixture in TestCaseTx.values) {
      test("keeps every entry of ${fixture.name}", () {
        final tx = CardanoTransaction.deserializeFromHex(fixture.cborHex);
        final body = tx.body;
        final effects = TxEffects.of(tx);

        expect(effects.inputs, body.inputs.data);
        expect(effects.outputs.map((e) => e.address), body.outputs.map((e) => e.address));
        expect(effects.outputs.map((e) => e.value), body.outputs.map((e) => e.value));
        expect(effects.certificates, body.certs?.certificates ?? isEmpty);
        expect(effects.withdrawals, body.withdrawals ?? isEmpty);
        expect(
          effects.votes.length,
          (body.votingProcedures?.voting.values ?? []).fold(0, (sum, e) => sum + e.$1.length),
        );
        expect(effects.proposals, body.proposalProcedures ?? isEmpty);
        expect(effects.collateralInputs, body.collateral?.data ?? isEmpty);
      });
    }
  });

  group("TxEffectsWallet", () {
    final effects = TxEffects.of(
      cardanoTx(
        body: txBody(
          outputs: [
            output(walletAddressBech32, 1),
            output(walletPaymentOtherStakeBech32, 2),
            output(walletEnterpriseBech32, 3),
            output(otherAddressBech32, 4),
          ],
          withdrawals: [
            Withdraw(walletRewardBech32, BigInt.one),
            Withdraw(walletScriptRewardBech32, BigInt.two),
            Withdraw(otherRewardBech32, BigInt.from(3)),
          ],
        ),
      ),
    );

    test("only the receive address is the wallet's", () {
      expect(effects.ownOutputs(wallet).map((e) => e.addressBech32), [walletAddressBech32]);
      expect(effects.otherOutputs(wallet).map((e) => e.addressBech32), [
        walletPaymentOtherStakeBech32,
        walletEnterpriseBech32,
        otherAddressBech32,
      ]);
    });

    test("only the key reward address of the receive address's stake credential is the wallet's", () {
      expect(wallet.stakeCredential, ownStake);
      expect(wallet.rewardAddressBech32, walletRewardBech32);
      expect(effects.ownWithdrawals(wallet).map((e) => e.coin), [BigInt.one]);
      expect(effects.otherWithdrawals(wallet).map((e) => e.coin), [BigInt.two, BigInt.from(3)]);
    });

    test("a receive address with a script stake credential has the script reward address", () {
      final scriptStakeWallet = walletAt(walletPaymentScriptStakeBech32);

      expect(scriptStakeWallet.stakeCredential, ownStakeHashAsScript);
      expect(scriptStakeWallet.rewardAddressBech32, walletScriptRewardBech32);
      expect(effects.ownWithdrawals(scriptStakeWallet).map((e) => e.coin), [BigInt.two]);
    });

    test("a reward receive address is its own stake credential", () {
      expect(walletAt(walletRewardBech32).stakeCredential, ownStake);
      expect(walletAt(walletScriptRewardBech32).stakeCredential, ownStakeHashAsScript);
    });

    test("an enterprise receive address has no stake credential, so no withdrawal is the wallet's", () {
      final enterpriseWallet = walletAt(walletEnterpriseBech32);

      expect(enterpriseWallet.stakeCredential, isNull);
      expect(enterpriseWallet.rewardAddressBech32, isNull);
      expect(effects.ownWithdrawals(enterpriseWallet), isEmpty);
    });

    test("a testnet wallet has a testnet reward address", () {
      // the wallet's credentials on testnet (header 0x00)
      final testnetAddress = CardanoAddress([
        0x00,
        ...CardanoAddress.fromBech32(walletAddressBech32).credentialsBytes,
        ...walletStakeHex.hexDecode(),
      ]).bech32Encoded;
      final testnetWallet = walletAt(testnetAddress);

      expect(
        testnetWallet.rewardAddressBech32,
        CardanoAddress.fromBech32(testnetAddress).stakeBech32Encoded,
      );
      expect(testnetWallet.rewardAddressBech32, startsWith("stake_test1"));
    });

    group("certificates", () {
      final own = <Certificate>[
        Certificate.stakeRegistrationLegacy(stakeCredential: ownStake),
        Certificate.stakeDeRegistrationLegacy(stakeCredential: ownStake),
        Certificate.stakeDelegation(stakeCredential: ownStake, stakePoolId: poolA),
        Certificate.stakeRegistration(stakeCredential: ownStake, coin: deposit),
        Certificate.stakeDeRegistration(stakeCredential: ownStake, coin: deposit),
        Certificate.voteDelegation(stakeCredential: ownStake, dRep: drepKey),
        Certificate.stakeVoteDelegation(stakeCredential: ownStake, stakePoolId: poolA, dRep: drepKey),
        Certificate.stakeRegistrationDelegation(stakeCredential: ownStake, stakePoolId: poolA, coin: deposit),
        Certificate.voteRegistrationDelegation(stakeCredential: ownStake, dRep: drepKey, coin: deposit),
        Certificate.stakeVoteRegistrationDelegation(
          stakeCredential: ownStake,
          stakePoolId: poolA,
          dRep: drepKey,
          coin: deposit,
        ),
        Certificate.authorizeCommitteeHot(committeeColdCredential: ownCcCold, committeeHotCredential: other),
        Certificate.resignCommitteeCold(committeeColdCredential: ownCcCold, anchor: null),
        Certificate.registerDRep(dRepCredential: ownDRep, coin: deposit, anchor: null),
        Certificate.unregisterDRep(dRepCredential: ownDRep, coin: deposit),
        Certificate.updateDRep(dRepCredential: ownDRep, anchor: null),
      ];
      final others = <Certificate>[
        Certificate.stakeDelegation(stakeCredential: other, stakePoolId: poolA),
        Certificate.stakeDelegation(stakeCredential: ownStakeHashAsScript, stakePoolId: poolA),
        // the wallet's DRep key hash as a stake credential
        Certificate.stakeRegistration(stakeCredential: ownDRep, coin: deposit),
        // the wallet's committee hot credential is not the one that authorizes or resigns
        Certificate.authorizeCommitteeHot(committeeColdCredential: ownCcHot, committeeHotCredential: ownCcHot),
        Certificate.resignCommitteeCold(committeeColdCredential: other, anchor: null),
        Certificate.registerDRep(dRepCredential: ownDRepHashAsScript, coin: deposit, anchor: null),
        Certificate.updateDRep(dRepCredential: ownStake, anchor: null),
        Certificate.poolRegistration(
          operator: StakePoolId(walletStakeHex.hexDecode()),
          vrfKeyHash: Uint8List(32),
          pledge: deposit,
          cost: deposit,
          margin: RationalNumber(numerator: BigInt.one, denominator: BigInt.from(100)),
          rewardAccount: walletRewardBech32.bech32Decode(),
          poolOwners: [walletStakeHex.hexDecode()],
          relays: CborList(const []),
          poolMetadata: null,
        ),
        Certificate.poolRetirement(operator: StakePoolId(walletStakeHex.hexDecode()), epoch: deposit),
      ];

      test("are the wallet's when they act on its stake, DRep or committee cold key", () {
        final effects = TxEffects.of(cardanoTx(body: txBody(certs: certs([...others, ...own]))));

        expect(effects.ownCertificates(wallet), own);
        expect(effects.otherCertificates(wallet), others);
      });

      test("an own credential with an indefinite-length encoding is still the wallet's", () {
        final indefinite = Credential(
          CredType.ADDR_KEY_HASH,
          walletStakeHex.hexDecode(),
          lengthType: CborLengthType.indefinite,
        );

        expect(wallet.isOwnCertificate(Certificate.stakeRegistrationLegacy(stakeCredential: indefinite)), isTrue);
      });

      test("no stake certificate is the wallet's without a stake credential", () {
        final enterpriseWallet = walletAt(walletEnterpriseBech32);

        // the committee and DRep certificates are still the wallet's
        expect(own.where(enterpriseWallet.isOwnCertificate), own.skip(10));
      });
    });
  });
}
