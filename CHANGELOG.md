## 4.1.1

Other Changes:

- `hexDecode()` and `bech32Decode()` throw a `FormatException` with a short, fixed message for invalid input. `bech32Decode()` used to throw a different exception per kind of error; that kind is now named in the message
- Tooling: Flutter 3.50.4 / Dart 3.14.4 (`.tool-versions`, which CI reads); the minimum Dart SDK constraint is unchanged

## 4.1.0

New:

- `TxEffects.of(transaction)` decodes what a transaction does from its body alone, without UTxOs or wallet state: its inputs, every output (`TxOutputEffect`: address, value, datum and script ref presence), fee, TTL and validity start, every certificate in body order, every withdrawal, every vote (`TxVoteEffect`, one per voter and governance action) and proposal, mint, collateral inputs, collateral return and total collateral, required signers, reference inputs, network id, treasury value and donation, and whether it has auxiliary data, an auxiliary data hash and a script data hash. Unlike `TxDiff`, it keeps several certificates of one kind and those for other credentials
- `TxEffectsWallet` tells the wallet's own effects from others': `TxEffects.ownOutputs`/`otherOutputs` (the receive address only), `ownCertificates`/`otherCertificates` (certificates acting on the wallet's stake, DRep or committee cold key; pool certificates are never the wallet's) and `ownWithdrawals`/`otherWithdrawals` (the reward address of the receive address's stake credential). Credentials match by type and hash, so a script credential with the hash of one of the wallet's keys is someone else's

Other Changes:

- `CardanoTransaction.diff` is built on `TxEffects`. Its result is unchanged for every input: tests pin the `TxDiff` (or the exception) of 189 transactions and wallet views, recorded before the change
- Tooling: Flutter 3.50.3 / Dart 3.14.3 (`.tool-versions`, which CI reads); the minimum Dart SDK constraint is unchanged

## 4.0.2

Security:

- Requires cbor 6.5.4 (`^6.5.4`, from `^6.5.3`). cbor 6.5.3 and older compare an indefinite-length (chunked) byte string by its chunks, not by its bytes, so the same map key written once as a plain byte string and once in chunks, or in two different chunkings, decoded as two keys. The duplicate-key check (`TransactionBodyDuplicateKeyException`, from 3.3.0) compares the decoded map entries with those in the bytes, so it missed such a duplicate (for example a reward address in withdrawals or an asset name in mint), while the ledger reads both as one key. cbor 6.5.4 ([shamblett/cbor#95](https://github.com/shamblett/cbor/pull/95)) compares byte strings by their bytes

## 4.0.1

Bug Fix:

- Requires cbor 6.5.3 (`^6.5.3`, from `^6.5.0`). cbor 6.5.2 and older drop the tags of a decoded integer, so a tagged body key such as `1(5)`, or a tagged output key such as `1(2)`, parsed as the plain key. 4.0.0's refusal of tagged keys (`TransactionBodyUnknownKeyException`, `TransactionOutputUnknownKeyException`) therefore only worked with cbor 6.5.3, which also keeps the tags of indefinite-length byte and text strings when encoding

## 4.0.0

Security:

- `CardanoTransactionBody.deserialize` (and so `deserializeBytes`, `deserializeHex` and `CardanoTransaction.deserializeBytes`) throws `TransactionBodyUnknownKeyException`, a `TransactionBodyParseException`, for a body key it does not parse, a tagged key included. Before, such a key was silently left out of the parsed body and of `diff`, while the witnesses still signed the original bytes with it. The Dijkstra era adds body keys 23 to 27 (sub-transactions, required top-level guards, direct deposits, account balance intervals), so a Dijkstra transaction moving funds to someone else's reward account would have been summarised without it. They are refused until they are parsed and summarised
- `CardanoTransactionOutput.deserialize` (and so `deserializeHex`, and the outputs and collateral return of a parsed transaction body) throws `TransactionOutputUnknownKeyException`, a `TransactionOutputParseException`, for a post-Alonzo output key other than 0 (address), 1 (value), 2 (datum) and 3 (script ref), a tagged key such as `1(2)` included. Before, such a key was silently left out of the parsed output, so a tagged datum key showed the output without its datum, while the witnesses still signed the original bytes with it. The ledger rejects such outputs, so no funds were at risk

Bug Fix:

- `CardanoTransaction.deserializeBytes` parses transactions without the isValid flag, `[body, witnessSet, auxiliaryData]`, the format the Dijkstra era recommends for submitted transactions. Before, one with auxiliary data failed with a type error, as did pre-Alonzo ones. `CardanoTransaction.isValidDi` is now a `bool?`, null for a transaction without the flag (the ledger treats it as valid), so such a transaction re-serializes to its bytes. Code reading `isValidDi` as a `bool` has to handle null. A transaction array with other than 3 or 4 items, or with 4 items and no bool as the 3rd, throws `CborDeserializationException`

Other Changes:

- Toolchain: Flutter 3.50.0 / Dart 3.14.0 (`.tool-versions`, CI `actions/checkout` v7). Dependencies: no constraint changes; every dependency already resolves to its latest version on Dart 3.14 (cbor 6.5.2, bip32_ed25519 0.6.2, freezed_annotation 3.1.0, json_annotation 4.12.0; dev: freezed 4.0.3, json_serializable 6.15.2, build_runner 2.17.1, test 1.33.0). Generated code unchanged
- Tooling: Flutter 3.50.1 (`.tool-versions`; still Dart 3.14.0)
- CI: the PR workflow fails on unformatted Dart code (`dart format --set-exit-if-changed`). Formatted the files that failed, and the generated `*.g.dart` files now start with `// dart format width=80` (a `source_gen:combining_builder` preamble in `build.yaml`), so freshly generated code passes the check. No code changes

## 3.3.0

Security:

- `CardanoTransaction.deserializeBytes` / `deserializeFromHex` and `CardanoTransactionBody.deserializeHex` keep the hash of the body bytes as they are in the input, which is the transaction id. Before, the hash was of the body as package:cbor re-encodes it, which normalizes non-minimal integer or length heads, so witnesses of such a body did not fit the submitted transaction.
  - A body that does not re-serialize to its bytes (non-minimal heads, chunked strings) still parses, so `blake2bHash256` and `computeBlake2bHash256()` differ for it. `serializeAsBytes()` re-encodes such a body, so a signed one has to be submitted as its original bytes with the witness set, as CIP-30 dApps do.
  - A duplicate map key anywhere in the body throws `TransactionBodyDuplicateKeyException` (a `TransactionBodyParseException`). Decoding keeps only the last value, which need not be the one the ledger reads, so a summary of the parsed body could differ from the signed one.
  - New `CardanoTransactionBody.deserializeBytes`. `CardanoTransaction.deserialize` and `CardanoTransactionBody.deserialize`, which take already decoded CBOR values, have no bytes to hash or to find duplicate keys in.

Other Changes:

- New `CardanoTransaction.marshal` / `unmarshal` for passing a transaction to a worker. Unlike `serializeAsBytes`, they keep the body hash. `TxPreparedForSigning` already kept the hash and now uses them. `TxAndSignature` uses them too: it used to drop the hash, so a signed transaction coming back from a worker reported the hash of its re-serialization
- `RationalNumber` is exported. `Certificate.poolRegistration` requires one

## 3.2.1

Bug Fix:

- `CardanoTransactionBody.copyWith` kept the body hash cached at parse time, so a copy with changed fields still reported the original body's hash from `blake2bHash256Hex()`. A copy that changes any field now hashes its own serialization. A copy with no changes keeps the hash of the original bytes, and an explicit `blake2bHash256` argument is still used as given

## 3.2.0

Security:

- `CardanoTransaction.diff` refuses a transaction whose collateral exposure, the wallet's collateral inputs minus the collateral return to `receiveAddressBech32`, is above `maxCollateralAdaExposure` (new parameter, default 15 ADA) or includes native tokens. It throws `CollateralExposureTooHighException`, whose message tells the requester what to change.
  - Why: the summary does not include the collateral. The ledger takes the collateral and creates only the collateral return when a script fails, and the requester can arrange that failure. Script evaluation is fixed by the body, and `isValid` can be switched after signing.
  - Allowed: a legitimate transaction returns everything above its required collateral (about 150% of the fee) through the collateral return, including every token. Collateral supplied by someone else exposes nothing.

Other Changes:

- Re-generated code with freezed 4 (from 3.2.5), json_serializable 6.15 and build_runner 2.17
- `json_annotation` minimum raised to 4.12.0, required by the generated JSON code
- `copyWith` of `CardanoTransaction`, `CardanoTransactionBody` and `CardanoPubAccount` is now hand-written, because freezed 4 builds it on the wrong constructor ([freezed#1376](https://github.com/rrousselGit/freezed/issues/1376)). The API is unchanged, except that `CardanoTransactionBody.copyWith.blake2bHash256` is gone (it returned an object with no methods)

## 3.1.2

Security:

- `CardanoTransaction.diff` refuses a transaction with `isValidDi == false` by default and throws `TransactionMarkedInvalidException`. The `isValid` flag is not part of the transaction body, so it is not covered by the signatures and can be switched after signing: a requester could present a transaction as failing phase-2 validation, obtain the signatures on a collateral-only summary, and submit it as valid. New `txDiManagement` parameter (`TxDiManagement`): `safeAlwaysReject` (default), `dangerouslyAssumeTrue` (summarise the body as if the flag were true, the behaviour up to 3.1.0) and `dangerouslyAssumeOnlyCollateralBurnOnInvalidDi` (collateral-only summary, the behaviour of 3.1.1). The `dangerously*` options are only appropriate for transactions already on chain, where the flag is authoritative
- 3.1.1 is retracted from pub.dev: its collateral-only summary of transactions marked invalid under-reports, before signing, what a flipped flag would make the body do. Its deregistration flag fix is included in this release

## 3.1.1 (retracted)

Bug Fix:

- `CardanoTransaction.diff` computed `stakeDeregistration` and `dRepDeregistration` from the last certificate of the transaction, whatever it was, so a deregistration followed by a certificate of another credential reported `false`. The flags now follow the last certificate that registers or deregisters the wallet's own credential
- `CardanoTransaction.diff` honours `isValidDi == false`. A transaction marked as failing phase-2 script validation only consumes its collateral inputs and creates the collateral return output, so `diff` and `usedUtxos` now reflect that. Its regular inputs, outputs, withdrawals, certificates, votes and proposals are reported as having no effect; previously the transaction was summarised as if it had succeeded

## 3.1.0

Breaking Changes:

- **[VotingProcedures]** `voting` is now `Map<Voter, (Map<GovActionId, VotingProcedure>, CborLengthType)>` (each voter's votes paired with the length type of their map)

Bug Fix:

- Parsed transactions now re-serialize byte-exact for any valid encoding of lists/maps: every model records the length type (definite/indefinite) of the arrays/maps it was parsed from, set tags (258) and the key order of int-keyed maps (body, post-Alonzo outputs, witness set, protocol param updates). Previously the body was hashed (and signed) as parsed but re-serialized differently, so the signature would not match the submitted body.
- Merging witness sets (`+`, `copyWithAdditionalSignatures`) keeps the encoding of untouched fields (e.g. redeemers, which are covered by the script data hash)
- `ProtocolParamUpdate` no longer drops the Conway keys (25-33)

New:

- Added `lengthType` (default `CborLengthType.definite`) to `CardanoTransaction`, `CardanoTransactionInputs`, `RequiredSigners`, `Value`, `MultiAsset`, `WitnessSet`, `WitnessVKey`, `WitnessBootstrap`, `ExUnits`, `NativeScript`, `Certificate`, `Credential`, `RationalNumber`, governance types and others; plus per-collection length types where a model owns nested lists/maps (e.g. `CardanoTransactionBody.outputsLengthType`, `Redeemer.conway(keyLengthType, valueLengthType)`)
- Added `nonStandardKeyOrder` to `WitnessSet`, post-Alonzo `CardanoTransactionOutput` and `ProtocolParamUpdate` (null = ascending; keys added later are appended in ascending order)
- Added `CardanoTransactionBody.hasAscendingKeyOrder` and `CardanoTransaction.hasAscendingBodyKeyOrder` (hardware wallets such as Ledger can't sign bodies with non-ascending key order)

Notes:

- Encoding details are part of model equality, e.g. a `Credential` parsed from an indefinite-length array is not `==` to one built with the default encoding.
- Out of scope: chunked (indefinite-length) byte/text strings and non-minimal integer encodings are not preserved.

## 3.0.0

Breaking Changes:

This release introduces wrapper types that preserve CBOR metadata (lengthType, tags) for accurate re-encoding of parsed transactions.

- **[CardanoTransactionInput]** `transactionHash` changed from `String` to `TransactionHash`
- **[CardanoTransactionInput]** Added `lengthType` and `cborTags` fields
- **[CardanoTransactionOutput]** `addressBytes` renamed to `address` and type changed from `Uint8List` to `Address`
- **[CardanoTransactionBody]** `fee`, `ttl`, `validityStartInterval`, `totalCollateral` changed from `BigInt`/`BigInt?` to `CborInt`/`CborInt?`
- **[Value]** `lovelace` changed from `BigInt` to `CborInt`
- **[MultiAsset]** `policyId` changed from `String` to `PolicyId`
- **[Asset]** `hexName` renamed to `assetName` and type changed from `String` to `AssetName`
- **[Asset]** `value` changed from `BigInt` to `CborInt`
- Removed `CborBigIntExtensions.serialize()` from `util.dart`

New:

- Added `Address` wrapper class with `fromHex()`, `fromBase58OrBech32()` factories and `hexValue`, `base58OrBech32Value` getters
- Added `TransactionHash` wrapper class with `fromHex()` factory and `hexValue` getter
- Added `PolicyId` wrapper class with `fromHex()` factory and `hexValue` getter
- Added `AssetName` wrapper class with `fromHex()` factory and `hexValue` getter
- Added `cbor_x.dart` with `BigIntX.toCborInt()`, `BigIntX.toCborBigInt()`, and `IntX.toCborInt()` extensions
- Added `PolicyIdParseException`, `AssetNameParseException`, `AddressParseException`, `TransactionHashParseException`

## 2.12.1

Bug Fix:

- Fixed `writeIntList`/`readIntList` crashing on dart2js (Int64 accessor not supported)

Other Changes:

- Added platform detection for web to use Float64 encoding as fallback
- Added `dart_test.yaml` presets for JS (`-P js`) and WASM (`-P wasm`) testing

## 2.12.0

Breaking Change for some mostly internally used classes:

- Renamed `BinaryReaderImpl` to `BinaryReader` (file: `binary_reader_impl.dart` -> `binary_reader.dart`)
- Renamed `BinaryWriterImpl` to `BinaryWriter` (file: `binary_writer_impl.dart` -> `binary_writer.dart`)

New:

- Created specific binary exceptions sealed class (`binary_exceptions.dart`)

Other Changes:

- Added exhaustive round-trip tests for BinaryReader/BinaryWriter (122 test cases)

## 2.11.2

Bug Fixes:

- [CardanoTransactionBody] Fixed empty `metadataHash` being dropped during re-serialization
- [CardanoTransactionBody] Fixed `copyWith` breaking ascending key order when adding new fields to a parsed transaction

## 2.11.1

Bug Fix:

- [CardanoTransactionBody] now retains original order of the map entries so that it generates identical CBOR when re-serialized (which is important to generate the correct tx hash required for signing)

## 2.11.0

Breaking Change:

- [CardanoTransactionBody] Field "originalBlake2bHash256" can now be accessed as "blake2bHash256.value"

Bug Fix:

- [TxPreparedForSigning] now retains `tx.body.originalBlake2bHash256` after marshal/unmarshal to ensure consistency between native and web platforms

**Note:** The `originalBlake2bHash256` is computed from the raw CBOR bytes before parsing into [CardanoTransaction]. This prevents issues where re-serializing the parsed body produces a slightly different hash, leading to invalid signatures. On native (VM), this hash was already used for signing. However, on web (due to marshaling/unmarshaling required for web workers), this hash was lost in transit—causing mobile to generate valid signatures while web signatures (sometimes) failed.

## 2.10.0

Breaking Change:

- [CardanoSigningPath] no longer tracks account index

Other Changes:

- Fixed ser/deser for Certificates containing 258 tag
- Fixed CoseSig parsing

## 2.9.5

- Added new [CardanoSigningPath] to easily specify required signers for both cold and hot wallets

## 2.9.4

- [CoseKey] - added deserialize and deserializeHex factories
- [CoseSign] - added deserializeHex factory
- [CoseSign1] - added deserializeHex factory

## 2.9.3

- FIX: [CoseSign1] was throwing for serialized with forJson: true when payload has not utf8
- Re-generated code with latest freezed version

## 2.9.2

- Updated freezed major version and re-generated classes

## [2.9.1+1]

- Improved and expanded the README documentation for open-source/public use. No code changes.

## [2.9.1] - April 20, 2025

# Breaking Changes

- renamed argument for signData to be more generic

## [2.9.0] - April 20, 2025

# Breaking Changes

- drep id and cc id now compute based on CIP 129
- old CIP 105 derivations are available with `legacy` in the name

## [2.8.3] - January 3, 2025

# Tech Changes

- Applied new linter and corrected many lints

## [2.8.0] - 17th of November, 2024

# Changes

- Storing some additional cbor tags for TXs to make sure re-encoding yields same result

## [2.7.2] - 17th of November, 2024

# New

- [CardanoWallet] exposes xPub Bech32

## [2.7.1] - 5th of November, 2024

# New

- Minor improvements to address validator

## [2.7.0] - 29th of October, 2024

# New

- Added some `CardanoUtils` class that can validate and give info on address and stake address

## [2.6.4] - 7th of October, 2024

# Fixes

- Added support for redeemers as CborMap (introduced in Conway)

## [2.6.3] - 26th of September, 2024

# Fixes

- Simplified CardanoPubAccount factory

## [2.6.2] - 26th of September, 2024

# Fixes

- Fixed post alonzo output script cbor encoding

## [2.6.1] - 26th of September, 2024

# Changes

- Fixed dRep type serialization

## [2.6.0] - 26th of September, 2024

# Changes

- Updated parsing/re-encoding of Cardano TXs (fixing `Coin` changing from int to BigInt when re-serialized)

# Potential Breaking Changes

- Certs and a few places changed from using `BigInt` to just storing the original `CborInt`

## [2.5.1] - 4th of September, 2024

# Changes

- Exposed [ProposalDiffInfo] publicly

## [2.5.0] - 4th of September, 2024

# Breaking Changes

- [TxSigningBundle] and [TxDiff] Changed proposals info type (now inclodes both gov action and gov action id)

## [2.4.5] - 4th of September, 2024

# Changes

- [TxSigningBundle] Add drep deregistration info

## [2.4.4] - 4th of September, 2024

# Changes

- [TxDiff] Add drep deregistration info

## [2.4.2] - 30th of August, 2024

# Changes

- Exported Voter Type

## [2.4.1] - 30th of August, 2024

# Changes

- Exported Voting and Proposal models

## [2.4.0] - 30th of August, 2024

# Changes

- [GovAction] now exposes bech32 value
- [TxDiff] now exposes additional info on actions related to staking and governance
- [TxSigningBundle] now exposes additional info on actions related to staking and governance

## [2.3.1] - 27th of August, 2024

# Changes

- Exposed again Cardano Derivations

## [2.3.0] - 27th of August, 2024

Flutter 3.24.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 5874a72aa4 (5 days ago) • 2024-08-20 16:46:00 -0500
Engine • revision c9b9d5780d
Tools • Dart 3.5.1 • DevTools 2.37.2

# (Kinda Breaking) Changes

- Cardano Derived Address not takeing a CardanoAddress anymore ; instead it takes address type and raw key bytes

Note: This is not exactly breaking because this was not actually used anywhere until now

# Changes

- [CardanoPubAccount] now exposes derivations to get hex key / hashes / etc from there

## [2.2.0] - 27th of August, 2024

Flutter 3.24.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 5874a72aa4 (5 days ago) • 2024-08-20 16:46:00 -0500
Engine • revision c9b9d5780d
Tools • Dart 3.5.1 • DevTools 2.37.2

# Changes

- Added Plutus V3 Witness Script

## [2.1.0] - 26th of August, 2024

Flutter 3.24.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 5874a72aa4 (5 days ago) • 2024-08-20 16:46:00 -0500
Engine • revision c9b9d5780d
Tools • Dart 3.5.1 • DevTools 2.37.2

# Breaking Changes (Fixes)

- [CardanoPubAccount] -> Some exposed fields were mistakenly claiming to be `hash` when in fact they were just the `hex` encoding. Renamed them to correctly match what they are.

# Changes

- [CardanoPubAccountFactory] added method do create from hex encoded xPub

## [2.0.1] - 25th of August, 2024

Flutter 3.24.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 5874a72aa4 (5 days ago) • 2024-08-20 16:46:00 -0500
Engine • revision c9b9d5780d
Tools • Dart 3.5.1 • DevTools 2.37.2

# Changes

- Added `instanceSync` static to [CardanoPubAccountFactory]

## [2.0.0] - 13th of August, 2024

Flutter 3.24.0 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 80c2e84975 (10 days ago) • 2024-07-30 23:06:49 +0700
Engine • revision b8800d88be
Tools • Dart 3.5.0 • DevTools 2.37.2

# Breaking Changes

- Added new CardanoTransactionInputs class to expose cbor tags (needed for ledger)

## [1.9.1] - 9th of August, 2024

Flutter 3.24.0 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 80c2e84975 (10 days ago) • 2024-07-30 23:06:49 +0700
Engine • revision b8800d88be
Tools • Dart 3.5.0 • DevTools 2.37.2

# Changes

- Lowered min accepted `collection` version

## [1.9.0] - 9th of August, 2024

Flutter 3.24.0 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 80c2e84975 (10 days ago) • 2024-07-30 23:06:49 +0700
Engine • revision b8800d88be
Tools • Dart 3.5.0 • DevTools 2.37.2

# Changes

- Added CardanoAddress factory that takes either bech32 or base58 to support byron addresses

## [1.8.8] - 24th of July, 2024

Flutter 3.23.0-0.1.pre • channel beta • https://github.com/flutter/flutter.git
Framework • revision 2feea7a407 (7 weeks ago) • 2024-06-06 10:19:10 +0700
Engine • revision bb10c54666
Tools • Dart 3.5.0 (build 3.5.0-180.3.beta) • DevTools 2.36.0

# Changes

- Exposed some extra classes
- Loosened RationalNumber CBOR parsing to accept CborList too
- CardanoPubAccount: Exposed some additional info as Lazy for easy access

## [1.8.7] - 23rd of July, 2024

Flutter 3.23.0-0.1.pre • channel beta • https://github.com/flutter/flutter.git
Framework • revision 2feea7a407 (7 weeks ago) • 2024-06-06 10:19:10 +0700
Engine • revision bb10c54666
Tools • Dart 3.5.0 (build 3.5.0-180.3.beta) • DevTools 2.36.0

# Changes

- Added Cardano Pub Account from xpub bech32

## [1.8.6] - 23rd of July, 2024

Flutter 3.23.0-0.1.pre • channel beta • https://github.com/flutter/flutter.git
Framework • revision 2feea7a407 (7 weeks ago) • 2024-06-06 10:19:10 +0700
Engine • revision bb10c54666
Tools • Dart 3.5.0 (build 3.5.0-180.3.beta) • DevTools 2.36.0

# Changes

- Pointing again to latest CBOR library version

## [1.8.5] - 18th of July, 2024

# Internal Changes

- Updated deps and re-ran code gen

# BugFix

- Updated cbor library to fork with WEB bugfix

## [1.8.4] - 10 / 07 / 2024

# BugFix

- Updated min cbor version to the one without Int parsing bug

## [1.8.2] - 27 / 06 / 2024

# BugFix

- Fixed certs not parsing Anchor as optional

## [1.8.1] - 27 / 06 / 2024

# Changes

- Added support and types for CONWAY era transaction body and certificates
- Now the original tx blake hash is stored on deserialization to avoid issues where re-encoding the cbor yields an equivalent but not identical result (leading to invalid signature)

## [1.8.0] - 14 / 06 / 2024

# Changes

- Initial Release of the re-modularized package
- Changed `Certificate` to be a freezed union class
- Renamed many classes and files
