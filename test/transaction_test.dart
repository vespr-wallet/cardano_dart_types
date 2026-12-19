import "dart:typed_data";

import "package:cardano_dart_types/cardano_dart_types.dart";
import "package:cardano_dart_types/src/hd/util/CborDeserializationException.dart";
import "package:test/test.dart";

import "test_utils/cbor_mutations.dart";
import "test_utils/fixtures.dart";
import "test_utils/tx_fixtures.dart";

void main() async {
  debugAssertEnabled = true;
  group("CardanoTransaction", () {
    group("without the isValid flag (Dijkstra mempool format)", () {
      // a3 00 d9010280 01 80 02 182a: inputs (tag 258, empty), outputs (empty), fee 42
      const body = "a300d9010280018002182a";
      // {674: {"msg": ["hi"]}}
      const metadata = "a11902a2a1636d736781626869";

      test("with auxiliary data parses and re-serializes byte-exact", () {
        const hex = "83${body}a0$metadata";
        final tx = CardanoTransaction.deserializeFromHex(hex);

        expect(tx.isValidDi, isNull);
        expect(tx.auxiliaryData?.serializeHexString(), metadata);
        expect(tx.serializeHexString(), hex);
        expect(tx.body.serializeHexString(), body);
      });

      test("with nil auxiliary data parses and re-serializes byte-exact", () {
        const hex = "83${body}a0f6";
        final tx = CardanoTransaction.deserializeFromHex(hex);

        expect(tx.isValidDi, isNull);
        expect(tx.serializeHexString(), hex);
      });

      test("the body hash is the same as with the flag", () {
        final withFlag = CardanoTransaction.deserializeFromHex("84${body}a0f5$metadata");
        final withoutFlag = CardanoTransaction.deserializeFromHex("83${body}a0$metadata");

        expect(withFlag.isValidDi, isTrue);
        expect(withoutFlag.body.blake2bHash256Hex(), withFlag.body.blake2bHash256Hex());
      });

      test("keeps the format through marshal and copyWith", () {
        const hex = "83${body}a0$metadata";
        final tx = CardanoTransaction.deserializeFromHex(hex);

        expect(CardanoTransaction.unmarshal(tx.marshal()).serializeHexString(), hex);
        expect(tx.copyWithAdditionalSignatures(const WitnessSet()).serializeHexString(), hex);
      });

      test("adding a signature keeps the body bytes and leaves the flag out", () {
        // {0: [[vkey, signature]]}
        final vkeyWitness = "a10081825820${"11" * 32}5840${"22" * 64}";
        final tx = CardanoTransaction.deserializeFromHex("83${body}a0$metadata");
        final signed = tx.copyWithAdditionalSignatures(WitnessSet.deserializeFromHex(hexCbor: vkeyWitness));

        expect(signed.serializeHexString(), "83$body$vkeyWitness$metadata");
        expect(signed.body.blake2bHash256Hex(), tx.body.blake2bHash256Hex());
        expect(CardanoTransaction.unmarshal(signed.marshal()).serializeHexString(), signed.serializeHexString());
      });

      test("a false flag is written even if the parsed transaction had none", () {
        final tx = CardanoTransaction.deserializeFromHex("83${body}a0f6").copyWith(isValidDi: false);

        expect(tx.serializeHexString(), "84${body}a0f4f6");
      });

      for (final (name, hex) in [
        ("2 items", "82${body}a0"),
        ("5 items", "85${body}a0f5f6f6"),
        ("4 items without a bool flag", "84${body}a0f6f6"),
        ("3 items ending with a flag", "83${body}a0f5"),
      ]) {
        test("$name is refused", () {
          expect(() => CardanoTransaction.deserializeFromHex(hex), throwsA(isA<CborDeserializationException>()));
        });
      }
    });

    group("no change on re-encoding and tx body hash matches original", () {
      for (final testData in TestCaseTx.values) {
        test(testData.name, () async {
          final reEncodedCbor = testData.cborHex.cborDecode().hexEncode();
          // mismatched cbor here means issue with cbor library
          expect(reEncodedCbor, testData.cborHex);

          final tx = CardanoTransaction.deserializeFromHex(testData.cborHex);
          final reEncoded = tx.serializeHexString();
          expect(tx.body.blake2bHash256.value, isNotNull);
          expect(tx.body.blake2bHash256, isA<Blake2bHash256Passed>());
          expect(tx.body.computeBlake2bHash256().hexEncode(), tx.body.blake2bHash256.value);
          expect(reEncoded, testData.cborHex);
        });
      }
    });

    group("round-trips non-canonical encodings byte-exact", () {
      for (final testData in TestCaseTx.values) {
        test(testData.name, () {
          for (final variant in encodingVariants(testData.cborHex.cborDecode())) {
            final hex = variant.hexEncode();
            final tx = CardanoTransaction.deserializeFromHex(hex);
            expect(tx.serializeHexString(), hex);
            expect(tx.body.computeBlake2bHash256().hexEncode(), tx.body.blake2bHash256Hex());
          }
        });
      }

      test("signed body hash matches the re-serialized body (indefinite-length inputs)", () {
        const txHex = "84a3009fff01800200a0f5f6";
        final tx = CardanoTransaction.deserializeFromHex(txHex);

        final submittedBody = CardanoTransactionBody.deserializeHex(tx.body.serializeHexString());
        expect(submittedBody.blake2bHash256Hex(), tx.body.blake2bHash256Hex());
        expect(tx.serializeHexString(), txHex);
      });

      test("modified fields fall back to typed encoding, untouched fields keep theirs", () {
        final tx = CardanoTransaction.deserializeFromHex("84a3009fff01800200a0f5f6");

        final modified = tx.copyWith.body(fee: 1.toCborInt());

        // inputs still indefinite (9f ff), fee re-encoded from the typed value
        expect(modified.body.serializeHexString(), "a3009fff01800201");
      });

      test("witness set merge keeps original encoding of untouched fields", () {
        final original = TestCaseTx.values
            .map((t) => t.cborHex.cborDecode() as CborList)
            .firstWhere((tx) => (tx[1] as CborMap).containsKey(const CborSmallInt(5)));
        final withIndefiniteRedeemers = rebuildCbor(original, (path) => path == "[1]{05}", indefinite: true);
        final redeemersHex = ((withIndefiniteRedeemers as CborList)[1] as CborMap)[const CborSmallInt(5)]!.hexEncode();

        final tx = CardanoTransaction.deserializeFromHex(withIndefiniteRedeemers.hexEncode());
        final signed = tx.copyWithAdditionalSignatures(
          WitnessSet(
            ivkeyWitnesses: ListWithCborType(
              [WitnessVKey(vkey: Uint8List(32), signature: Uint8List(64))],
              CborLengthType.definite,
              null,
            ),
          ),
        );

        final signedWitnesses = signed.witnessSet.serialize(forJson: false);
        expect(signedWitnesses[const CborSmallInt(5)]!.hexEncode(), redeemersHex);
        expect(signed.witnessSet.vkeyWitnesses.length, tx.witnessSet.vkeyWitnesses.length + 1);
      });
    });

    group("hasAscendingKeyOrder", () {
      test("true for ascending and manually created bodies", () {
        final tx = CardanoTransaction.deserializeFromHex(TestCaseTx.sentryF8.cborHex);
        expect(tx.hasAscendingBodyKeyOrder, isTrue);
        expect(
          CardanoTransactionBody.create(
            inputs: const CardanoTransactionInputs(data: [], cborTags: []),
            outputs: [],
            fee: 1.toCborInt(),
          ).hasAscendingKeyOrder,
          isTrue,
        );
      });

      test("true for ascending bodies with non-canonical nested encoding", () {
        final tx = CardanoTransaction.deserializeFromHex("84a3009fff01800200a0f5f6");
        expect(tx.hasAscendingBodyKeyOrder, isTrue);
      });

      test("false for non-ascending bodies, also after modifications", () {
        final tx = CardanoTransaction.deserializeFromHex(TestCaseTx.midnight.cborHex);
        expect(tx.hasAscendingBodyKeyOrder, isFalse);
        expect(tx.body.hasAscendingKeyOrder, isFalse);
        expect(tx.copyWith.body(fee: 1.toCborInt()).hasAscendingBodyKeyOrder, isFalse);
      });
    });

    group("preserves original CBOR key order", () {
      test("body with non-ascending key order preserves exact bytes", () {
        // This test uses a transaction where the body map keys are NOT in ascending order
        // The "midnight" tx has keys in order: 0, 13, 1, 2, 3, 7, 8, 11, 14, 16, 17, 18
        // (inputs, collateral, outputs, fee, ttl, auxDataHash, validityStart, scriptDataHash, requiredSigners, collateralReturn, totalCollateral, refInputs)
        final txHex = TestCaseTx.midnight.cborHex;

        final tx = CardanoTransaction.deserializeFromHex(txHex);

        // Verify nonStandardKeyOrder was captured
        expect(tx.body.nonStandardKeyOrder, isNotNull);
        expect(tx.body.nonStandardKeyOrder, isNotEmpty);

        // Re-serialize and verify exact byte match
        final reEncoded = tx.serializeHexString();
        expect(reEncoded, txHex, reason: "CBOR key order must be preserved during re-serialization");
      });

      test("nonStandardKeyOrder is preserved through copyWith", () {
        final txHex = TestCaseTx.midnight.cborHex;
        final tx = CardanoTransaction.deserializeFromHex(txHex);

        final nonStandardKeyOrder = tx.body.nonStandardKeyOrder;

        // Use copyWith to modify the body
        final modifiedTx = tx.copyWith.body(
          fee: (tx.body.fee.toBigInt() + BigInt.one).toCborInt(),
        );

        // copyWith should preserve nonStandardKeyOrder
        expect(modifiedTx.body.nonStandardKeyOrder, equals(nonStandardKeyOrder));
      });

      test("copyWith keeps omitted fields and clears nullable fields passed as null", () {
        final tx = CardanoTransaction.deserializeFromHex(TestCaseTx.midnight.cborHex);
        expect(tx.copyWith(), tx);
        expect(tx.body.totalCollateral, isNotNull);

        final modified = tx.copyWith(lengthType: CborLengthType.indefinite).copyWith.body(totalCollateral: null);
        expect(modified.lengthType, CborLengthType.indefinite);
        expect(modified.body.totalCollateral, isNull);
        final restored = modified.body.copyWith(totalCollateral: tx.body.totalCollateral);
        // The edits dropped the cached hash, the recomputed one matches
        expect(restored.copyWith(blake2bHash256: tx.body.blake2bHash256), tx.body);
        expect(restored.blake2bHash256Hex(), tx.body.blake2bHash256Hex());
        expect(modified.copyWith(auxiliaryData: null).auxiliaryData, isNull);
      });

      test("manually created body has null nonStandardKeyOrder and uses ascending order", () {
        final body = CardanoTransactionBody.create(
          inputs: const CardanoTransactionInputs(data: [], cborTags: []),
          outputs: [],
          fee: BigInt.from(200000).toCborInt(),
          ttl: BigInt.from(50000000).toCborInt(),
          validityStartInterval: BigInt.from(40000000).toCborInt(),
        );

        // Manually created body has no original key order
        expect(body.nonStandardKeyOrder, isNull);

        // Serialized output should have keys in ascending order: 0, 1, 2, 3, 8
        final serialized = body.serialize(forJson: false);
        final keys = serialized.keys.map((k) => (k as CborSmallInt).toInt()).toList();
        expect(
          keys,
          equals([0, 1, 2, 3, 8]),
          reason: "Manually created body should serialize with ascending key order",
        );
      });
    });

    test(
      "hash is constant",
      () {
        final tx = CardanoTransaction(
          overrideBodyMetadataHash: false,
          body: CardanoTransactionBody.create(
            networkId: null,
            referenceInputs: null,
            collateralReturn: null,
            requiredSigners: null,
            totalCollateral: null,
            scriptDataHash: null,
            collateral: null,
            inputs: const CardanoTransactionInputs(data: [], cborTags: []),
            outputs: [],
            fee: BigInt.one.toCborInt(),
            ttl: null,
            validityStartInterval: null,
            metadataHash: null,
            mint: null,
            certs: null,
            withdrawals: null,
            votingProcedures: null,
            proposalProcedures: null,
            currentTreasuryValue: null,
            donation: null,
          ),
          witnessSet: emptyWitnessSet,
          isValidDi: true,
          auxiliaryData: CBORMetadata(value: const CborNull(tags: [22])),
        );

        expect(tx.hashCode, tx.hashCode);
      },
    );

    group("diff", () {
      test("correctly matches UTXOs by transaction hash", () {
        // This test verifies that the diff() method correctly matches
        // transaction inputs with wallet UTXOs using the hex value of
        // the transaction hash (not the TransactionHash.toString() representation)

        const txHash = "71762f767d96f92a73151ed44c7895b5c7e1253da68469b3dc9f3505398a8112";
        const addressBech32 =
            "addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk";

        // Create a transaction with one input (with cborTags to simulate parsed tx)
        final tx = CardanoTransaction(
          overrideBodyMetadataHash: false,
          body: CardanoTransactionBody.create(
            inputs: CardanoTransactionInputs(
              data: [
                CardanoTransactionInput(
                  transactionHash: TransactionHash(
                    value: txHash.hexDecode(),
                    cborTags: const [64], // different tags than UTXO
                  ),
                  index: 2,
                ),
              ],
              cborTags: const [],
            ),
            outputs: [],
            fee: BigInt.from(200000).toCborInt(),
          ),
          witnessSet: emptyWitnessSet,
          isValidDi: true,
          auxiliaryData: null,
        );

        // Create a matching UTXO with the same transaction hash but different CBOR metadata
        // This simulates real-world scenario where tx and utxo are parsed from different sources
        final matchingUtxo = Utxo(
          identifier: CardanoTransactionInput(
            transactionHash: TransactionHash.fromHex(txHash), // no cborTags
            index: 2,
          ),
          content: CardanoTransactionOutput.postAlonzo(
            address: Address.fromBase58OrBech32(addressBech32),
            value: Value.v0(lovelace: BigInt.from(5000000).toCborInt()),
            outDatum: null,
            scriptRef: null,
            lengthType: CborLengthType.definite,
          ),
        );

        // Call diff with the matching UTXO
        final txDiff = tx.diff(
          receiveAddressBech32: addressBech32,
          drepCredential: "0" * 56, // dummy credential
          constitutionalCommitteeColdCredential: "0" * 56,
          constitutionalCommitteeHotCredential: "0" * 56,
          walletUtxos: [matchingUtxo],
        );

        // The UTXO should be found and included in usedUtxos
        // Before the fix, this would be empty because the hash lookup would fail
        expect(
          txDiff.usedUtxos.length,
          1,
          reason: "UTXO should be matched by transaction hash hex value",
        );
        expect(
          txDiff.usedUtxos.first.identifier.transactionHash.hexValue,
          txHash,
        );
        expect(txDiff.usedUtxos.first.identifier.index, 2);
      });

      test("does not match UTXOs with different transaction hash", () {
        const txHashInTx = "71762f767d96f92a73151ed44c7895b5c7e1253da68469b3dc9f3505398a8112";
        const txHashInUtxo = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
        const addressBech32 =
            "addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk";

        final tx = CardanoTransaction(
          overrideBodyMetadataHash: false,
          body: CardanoTransactionBody.create(
            inputs: CardanoTransactionInputs(
              data: [
                CardanoTransactionInput(
                  transactionHash: TransactionHash.fromHex(txHashInTx),
                  index: 0,
                ),
              ],
              cborTags: const [],
            ),
            outputs: [],
            fee: BigInt.from(200000).toCborInt(),
          ),
          witnessSet: emptyWitnessSet,
          isValidDi: true,
          auxiliaryData: null,
        );

        // UTXO with different transaction hash should not match
        final nonMatchingUtxo = Utxo(
          identifier: CardanoTransactionInput(
            transactionHash: TransactionHash.fromHex(txHashInUtxo),
            index: 0,
          ),
          content: CardanoTransactionOutput.postAlonzo(
            address: Address.fromBase58OrBech32(addressBech32),
            value: Value.v0(lovelace: BigInt.from(5000000).toCborInt()),
            outDatum: null,
            scriptRef: null,
            lengthType: CborLengthType.definite,
          ),
        );

        final txDiff = tx.diff(
          receiveAddressBech32: addressBech32,
          drepCredential: "0" * 56,
          constitutionalCommitteeColdCredential: "0" * 56,
          constitutionalCommitteeHotCredential: "0" * 56,
          walletUtxos: [nonMatchingUtxo],
        );

        expect(txDiff.usedUtxos, isEmpty);
      });

      group("deregistration flags", () {
        const addressBech32 =
            "addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk";
        // stake key hash of addressBech32
        const walletStakeKeyHashHex = "9086fc9117b2dadb43da1f922c46039a47d51bff09433dcdd18f1cce";
        final walletDRepKeyHashHex = "ab" * 28;
        final walletStakeCredential = Credential(CredType.ADDR_KEY_HASH, walletStakeKeyHashHex.hexDecode());
        final walletDRepCredential = Credential(CredType.ADDR_KEY_HASH, walletDRepKeyHashHex.hexDecode());
        final otherCredential = Credential(CredType.ADDR_KEY_HASH, Uint8List.fromList(List.filled(28, 0xff)));
        final deposit = BigInt.from(2000000).toCborInt();
        final unrelatedCert = Certificate.stakeRegistration(stakeCredential: otherCredential, coin: deposit);

        TxDiff diffWithCerts(List<Certificate> certs) =>
            cardanoTx(
              body: txBody(
                certs: Certificates(certificates: certs, cborTags: const [], lengthType: CborLengthType.definite),
              ),
            ).diff(
              receiveAddressBech32: addressBech32,
              drepCredential: walletDRepKeyHashHex,
              constitutionalCommitteeColdCredential: "0" * 56,
              constitutionalCommitteeHotCredential: "0" * 56,
              walletUtxos: const [],
            );

        test("stake deregistration followed by another certificate", () {
          final txDiff = diffWithCerts([
            Certificate.stakeDeRegistration(stakeCredential: walletStakeCredential, coin: deposit),
            unrelatedCert,
          ]);
          expect(txDiff.stakeDeregistration, isTrue);
          expect(txDiff.dRepDeregistration, isFalse);
        });

        test("legacy stake deregistration followed by another certificate", () {
          final txDiff = diffWithCerts([
            Certificate.stakeDeRegistrationLegacy(stakeCredential: walletStakeCredential),
            unrelatedCert,
          ]);
          expect(txDiff.stakeDeregistration, isTrue);
        });

        test("DRep deregistration followed by another certificate", () {
          final txDiff = diffWithCerts([
            Certificate.unregisterDRep(dRepCredential: walletDRepCredential, coin: deposit),
            unrelatedCert,
          ]);
          expect(txDiff.dRepDeregistration, isTrue);
          expect(txDiff.stakeDeregistration, isFalse);
        });

        test("no deregistration certificate", () {
          final txDiff = diffWithCerts([unrelatedCert]);
          expect(txDiff.stakeDeregistration, isFalse);
          expect(txDiff.dRepDeregistration, isFalse);
        });

        test("deregistration of another wallet's credentials", () {
          final txDiff = diffWithCerts([
            Certificate.stakeDeRegistration(stakeCredential: otherCredential, coin: deposit),
            Certificate.unregisterDRep(dRepCredential: otherCredential, coin: deposit),
          ]);
          expect(txDiff.stakeDeregistration, isFalse);
          expect(txDiff.dRepDeregistration, isFalse);
        });

        test("last stake registration change wins", () {
          final deregistration = Certificate.stakeDeRegistration(stakeCredential: walletStakeCredential, coin: deposit);
          final registration = Certificate.stakeRegistration(stakeCredential: walletStakeCredential, coin: deposit);
          expect(diffWithCerts([deregistration, registration, unrelatedCert]).stakeDeregistration, isFalse);
          expect(diffWithCerts([registration, deregistration, unrelatedCert]).stakeDeregistration, isTrue);
        });

        test("last DRep registration change wins", () {
          final deregistration = Certificate.unregisterDRep(dRepCredential: walletDRepCredential, coin: deposit);
          final registration = Certificate.registerDRep(
            dRepCredential: walletDRepCredential,
            coin: deposit,
            anchor: null,
          );
          expect(diffWithCerts([deregistration, registration, unrelatedCert]).dRepDeregistration, isFalse);
          expect(diffWithCerts([registration, deregistration, unrelatedCert]).dRepDeregistration, isTrue);
        });
      });

      group("isValidDi false (phase-2 validation failure)", () {
        const walletAddressBech32 =
            "addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk";
        const otherAddressBech32 =
            "addr1qxprs4zhu84ejtxgvf8ux34z8v973ghzv0m82hjcvf329eegh2vkhtv4pcy82r78swe77ynkwdqx0pprf5uyy6espyws8u5nph";
        // stake key hash of walletAddressBech32
        const walletStakeKeyHashHex = "9086fc9117b2dadb43da1f922c46039a47d51bff09433dcdd18f1cce";

        CardanoTransactionOutput output({required String addressBech32, required int lovelace}) =>
            CardanoTransactionOutput.postAlonzo(
              address: Address.fromBase58OrBech32(addressBech32),
              value: Value.v0(lovelace: BigInt.from(lovelace).toCborInt()),
              outDatum: null,
              scriptRef: null,
              lengthType: CborLengthType.definite,
            );
        Utxo walletUtxo({required int index, required int lovelace}) => Utxo(
          identifier: CardanoTransactionInput(transactionHash: TransactionHash.fromHex("11" * 32), index: index),
          content: output(addressBech32: walletAddressBech32, lovelace: lovelace),
        );
        final spendUtxo = walletUtxo(index: 0, lovelace: 10000000);
        final collateralUtxo = walletUtxo(index: 1, lovelace: 5000000);

        TxDiff diffOf(CardanoTransaction tx, [TxDiManagement txDiManagement = TxDiManagement.safeAlwaysReject]) =>
            tx.diff(
              receiveAddressBech32: walletAddressBech32,
              drepCredential: "0" * 56,
              constitutionalCommitteeColdCredential: "0" * 56,
              constitutionalCommitteeHotCredential: "0" * 56,
              walletUtxos: [spendUtxo, collateralUtxo],
              txDiManagement: txDiManagement,
            );
        TxDiff collateralOnlyDiffOf(CardanoTransaction tx) =>
            diffOf(tx, TxDiManagement.dangerouslyAssumeOnlyCollateralBurnOnInvalidDi);

        test("is refused by default: the flag is not signed and can be switched after signing", () {
          final body = txBody(
            inputs: CardanoTransactionInputs(data: [spendUtxo.identifier], cborTags: const []),
            outputs: [output(addressBech32: otherAddressBech32, lovelace: 9000000)],
            collateral: CardanoTransactionInputs(data: [collateralUtxo.identifier], cborTags: const []),
          );
          final tx = cardanoTx(body: body, isValidDi: false);
          expect(
            () => diffOf(tx),
            throwsA(
              isA<TransactionMarkedInvalidException>().having((e) => e.txHash, "txHash", body.blake2bHash256Hex()),
            ),
          );
          expect(() => diffOf(tx, TxDiManagement.safeAlwaysReject), throwsA(isA<TransactionMarkedInvalidException>()));
          // a valid transaction is summarised the same way whatever the option
          for (final option in TxDiManagement.values) {
            expect(
              diffOf(cardanoTx(body: body), option),
              diffOf(cardanoTx(body: body)),
              reason: "$option",
            );
          }
        });

        test("dangerouslyAssumeTrue summarises the body as if the flag were true", () {
          final body = txBody(
            inputs: CardanoTransactionInputs(data: [spendUtxo.identifier], cborTags: const []),
            outputs: [output(addressBech32: otherAddressBech32, lovelace: 9000000)],
            collateral: CardanoTransactionInputs(data: [collateralUtxo.identifier], cborTags: const []),
            collateralReturn: output(addressBech32: walletAddressBech32, lovelace: 3000000),
            totalCollateral: BigInt.from(2000000),
          );
          final assumedTrue = diffOf(cardanoTx(body: body, isValidDi: false), TxDiManagement.dangerouslyAssumeTrue);
          expect(assumedTrue, diffOf(cardanoTx(body: body)));
          expect(assumedTrue.usedUtxos, [spendUtxo]);
          expect(assumedTrue.diff.lovelace.toBigInt(), BigInt.from(-10000000));
        });

        test("only the collateral is consumed and only the collateral return is received", () {
          final body = txBody(
            inputs: CardanoTransactionInputs(data: [spendUtxo.identifier], cborTags: const []),
            outputs: [output(addressBech32: walletAddressBech32, lovelace: 9000000)],
            certs: Certificates(
              certificates: [
                Certificate.stakeDeRegistrationLegacy(
                  stakeCredential: Credential(CredType.ADDR_KEY_HASH, walletStakeKeyHashHex.hexDecode()),
                ),
              ],
              cborTags: const [],
              lengthType: CborLengthType.definite,
            ),
            collateral: CardanoTransactionInputs(data: [collateralUtxo.identifier], cborTags: const []),
            collateralReturn: output(addressBech32: walletAddressBech32, lovelace: 3000000),
            totalCollateral: BigInt.from(2000000),
          );

          final valid = diffOf(cardanoTx(body: body));
          expect(valid.usedUtxos, [spendUtxo]);
          expect(valid.diff.lovelace.toBigInt(), BigInt.from(9000000 - 10000000));
          expect(valid.stakeDeregistration, isTrue);

          final invalid = collateralOnlyDiffOf(cardanoTx(body: body, isValidDi: false));
          expect(invalid.usedUtxos, [collateralUtxo]);
          expect(invalid.diff.lovelace.toBigInt(), BigInt.from(3000000 - 5000000));
          expect(invalid.diff.multiAssets, isEmpty);
          expect(invalid.stakeDeregistration, isFalse);
        });

        test("collateral return to another address is not received", () {
          final txDiff = collateralOnlyDiffOf(
            cardanoTx(
              isValidDi: false,
              body: txBody(
                inputs: CardanoTransactionInputs(data: [spendUtxo.identifier], cborTags: const []),
                collateral: CardanoTransactionInputs(data: [collateralUtxo.identifier], cborTags: const []),
                collateralReturn: output(addressBech32: otherAddressBech32, lovelace: 3000000),
                totalCollateral: BigInt.from(2000000),
              ),
            ),
          );
          expect(txDiff.usedUtxos, [collateralUtxo]);
          expect(txDiff.diff.lovelace.toBigInt(), BigInt.from(-5000000));
        });

        test("nothing changes for the wallet when the collateral belongs to someone else", () {
          final otherCollateral = CardanoTransactionInput(
            transactionHash: TransactionHash.fromHex("22" * 32),
            index: 0,
          );
          final txDiff = collateralOnlyDiffOf(
            cardanoTx(
              isValidDi: false,
              body: txBody(
                inputs: CardanoTransactionInputs(data: [spendUtxo.identifier], cborTags: const []),
                outputs: [output(addressBech32: walletAddressBech32, lovelace: 9000000)],
                collateral: CardanoTransactionInputs(data: [otherCollateral], cborTags: const []),
              ),
            ),
          );
          expect(txDiff.usedUtxos, isEmpty);
          expect(txDiff.diff.lovelace.toBigInt(), BigInt.zero);
        });
      });

      group("collateral exposure", () {
        const walletAddressBech32 =
            "addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk";
        const otherAddressBech32 =
            "addr1qxprs4zhu84ejtxgvf8ux34z8v973ghzv0m82hjcvf329eegh2vkhtv4pcy82r78swe77ynkwdqx0pprf5uyy6espyws8u5nph";
        final token = MultiAsset(
          policyId: PolicyId.fromHex("33" * 28),
          assets: [Asset(assetName: AssetName.fromHex("74"), value: CborInt(BigInt.one))],
        );

        CardanoTransactionOutput output({
          required String addressBech32,
          required int lovelace,
          required bool withToken,
        }) => CardanoTransactionOutput.postAlonzo(
          address: Address.fromBase58OrBech32(addressBech32),
          value: withToken
              ? Value.v1(lovelace: BigInt.from(lovelace).toCborInt(), mA: [token])
              : Value.v0(lovelace: BigInt.from(lovelace).toCborInt()),
          outDatum: null,
          scriptRef: null,
          lengthType: CborLengthType.definite,
        );
        // 100 ADA and a token
        final collateralUtxo = Utxo(
          identifier: CardanoTransactionInput(transactionHash: TransactionHash.fromHex("11" * 32), index: 0),
          content: output(addressBech32: walletAddressBech32, lovelace: 100000000, withToken: true),
        );

        TxDiff diffOf({
          required List<CardanoTransactionInput> collateral,
          required CardanoTransactionOutput? collateralReturn,
        }) =>
            cardanoTx(
              body: txBody(
                collateral: CardanoTransactionInputs(data: collateral, cborTags: const []),
                collateralReturn: collateralReturn,
              ),
            ).diff(
              receiveAddressBech32: walletAddressBech32,
              drepCredential: "0" * 56,
              constitutionalCommitteeColdCredential: "0" * 56,
              constitutionalCommitteeHotCredential: "0" * 56,
              walletUtxos: [collateralUtxo],
            );
        TxDiff diffReturning({required String addressBech32, required int lovelace, required bool withToken}) => diffOf(
          collateral: [collateralUtxo.identifier],
          collateralReturn: output(addressBech32: addressBech32, lovelace: lovelace, withToken: withToken),
        );
        final throwsExposure = throwsA(isA<CollateralExposureTooHighException>());

        test("up to 15 ADA is allowed", () {
          expect(
            diffReturning(addressBech32: walletAddressBech32, lovelace: 85000000, withToken: true).usedUtxos,
            isEmpty,
          );
        });

        test("above 15 ADA is refused", () {
          expect(
            () => diffReturning(addressBech32: walletAddressBech32, lovelace: 84999999, withToken: true),
            throwsA(
              isA<CollateralExposureTooHighException>()
                  .having((e) => e.exposure.lovelace.toBigInt(), "exposure", BigInt.from(15000001))
                  .having((e) => e.toString(), "message", contains("puts 15.000001 ADA of the wallet at risk"))
                  .having((e) => e.toString(), "limit", contains("At most 15 ADA and no tokens are allowed")),
            ),
          );
        });

        test("a token not returned is refused", () {
          expect(
            () => diffReturning(addressBech32: walletAddressBech32, lovelace: 99000000, withToken: false),
            throwsA(
              isA<CollateralExposureTooHighException>().having(
                (e) => e.toString(),
                "message",
                contains("puts 1 ADA and native tokens of the wallet at risk"),
              ),
            ),
          );
        });

        test("a collateral return to another address is not returned to the wallet", () {
          expect(
            () => diffReturning(addressBech32: otherAddressBech32, lovelace: 99000000, withToken: true),
            throwsExposure,
          );
        });

        test("no collateral return", () {
          expect(() => diffOf(collateral: [collateralUtxo.identifier], collateralReturn: null), throwsExposure);
        });

        test("collateral of someone else exposes nothing", () {
          final otherCollateral = CardanoTransactionInput(
            transactionHash: TransactionHash.fromHex("22" * 32),
            index: 0,
          );
          expect(diffOf(collateral: [otherCollateral], collateralReturn: null).usedUtxos, isEmpty);
        });
      });
    });
  });
}
