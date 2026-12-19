import "dart:convert";
import "dart:typed_data";

import "package:cardano_dart_types/cardano_dart_types.dart";
import "package:cardano_dart_types/src/hd/util/blake2bhash.dart";
import "package:cardano_dart_types/src/utils/sugar.dart";

import "fixtures.dart";
import "tx_fixtures.dart";

/// Transactions and wallet views whose [TxDiff] is pinned by `tx_diff_characterization_test.dart`.
///
/// Each case runs [CardanoTransaction.diff] and describes the result, or the exception it throws, as JSON. The
/// description has the readable fields plus the blake2b-256 hash of [TxDiff.marshal], which covers every field exactly.
List<({String name, String Function() describe})> txDiffCases() => [
  ..._outputCases(),
  ..._withdrawalCases(),
  ..._certificateCases(),
  ..._voteAndProposalCases(),
  ..._collateralCases(),
  ..._isValidCases(),
  ..._receiveAddressCases(),
  ..._fixtureCases(),
];

const walletAddressBech32 =
    "addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk";
const otherAddressBech32 =
    "addr1qxprs4zhu84ejtxgvf8ux34z8v973ghzv0m82hjcvf329eegh2vkhtv4pcy82r78swe77ynkwdqx0pprf5uyy6espyws8u5nph";
// stake key hash of walletAddressBech32
const walletStakeHex = "9086fc9117b2dadb43da1f922c46039a47d51bff09433dcdd18f1cce";
final walletDRepHex = "ab" * 28;
final walletCcColdHex = "cc" * 28;
final walletCcHotHex = "dd" * 28;
final otherHashHex = "ff" * 28;

final _walletPaymentBytes = CardanoAddress.fromBech32(walletAddressBech32).credentialsBytes;

String _address(int header, String paymentOrStakeHex, [String? stakeHex]) => CardanoAddress([
  header,
  ...paymentOrStakeHex.hexDecode(),
  ...?stakeHex?.hexDecode(),
]).bech32Encoded;

final _walletPaymentHex = _walletPaymentBytes.hexEncode();
// mainnet headers: 0x01 base key/key, 0x21 base key/script, 0x61 enterprise key, 0xe1 reward key, 0xf1 reward script
final walletPaymentOtherStakeBech32 = _address(0x01, _walletPaymentHex, otherHashHex);
final walletPaymentScriptStakeBech32 = _address(0x21, _walletPaymentHex, walletStakeHex);
final walletEnterpriseBech32 = _address(0x61, _walletPaymentHex);
final walletRewardBech32 = _address(0xe1, walletStakeHex);
final walletScriptRewardBech32 = _address(0xf1, walletStakeHex);
final otherRewardBech32 = _address(0xe1, otherHashHex);

final ownStake = Credential(CredType.ADDR_KEY_HASH, walletStakeHex.hexDecode());
final ownStakeHashAsScript = Credential(CredType.SCRIPT_HASH, walletStakeHex.hexDecode());
final ownDRep = Credential(CredType.ADDR_KEY_HASH, walletDRepHex.hexDecode());
final ownDRepHashAsScript = Credential(CredType.SCRIPT_HASH, walletDRepHex.hexDecode());
final ownCcCold = Credential(CredType.ADDR_KEY_HASH, walletCcColdHex.hexDecode());
final ownCcColdHashAsScript = Credential(CredType.SCRIPT_HASH, walletCcColdHex.hexDecode());
final ownCcHot = Credential(CredType.ADDR_KEY_HASH, walletCcHotHex.hexDecode());
final other = Credential(CredType.ADDR_KEY_HASH, otherHashHex.hexDecode());

final poolA = StakePoolId(("a1" * 28).hexDecode());
final poolB = StakePoolId(("b1" * 28).hexDecode());
final drepKey = Drep.addrKeyHash(hash: "d1" * 28);
final drepScript = Drep.scriptHash(hash: "d2" * 28);
final deposit = BigInt.from(2000000).toCborInt();
Anchor anchor(String url) => Anchor(anchorUrl: url, anchorDataHash: Uint8List(32));

final tokenPolicy = PolicyId.fromHex("33" * 28);
MultiAsset token(int quantity, {String nameHex = "74"}) => MultiAsset(
  policyId: tokenPolicy,
  assets: [Asset(assetName: AssetName.fromHex(nameHex), value: CborInt(BigInt.from(quantity)))],
);

CardanoTransactionOutput output(
  String addressBech32,
  int lovelace, {
  List<MultiAsset>? tokens,
  OutputDatum? datum,
  Uint8List? scriptRef,
}) => CardanoTransactionOutput.postAlonzo(
  address: Address.fromBase58OrBech32(addressBech32),
  value: tokens == null
      ? Value.v0(lovelace: BigInt.from(lovelace).toCborInt())
      : Value.v1(lovelace: BigInt.from(lovelace).toCborInt(), mA: tokens),
  outDatum: datum,
  scriptRef: scriptRef,
  lengthType: CborLengthType.definite,
);

CardanoTransactionInput input(String hashByte, int index) =>
    CardanoTransactionInput(transactionHash: TransactionHash.fromHex(hashByte * 32), index: index);

CardanoTransactionInputs inputs(List<CardanoTransactionInput> data) =>
    CardanoTransactionInputs(data: data, cborTags: const []);

Certificates certs(List<Certificate> certificates) =>
    Certificates(certificates: certificates, cborTags: const [], lengthType: CborLengthType.definite);

// the wallet's UTxOs
final spendUtxo = Utxo(identifier: input("11", 0), content: output(walletAddressBech32, 10000000));
final collateralUtxo = Utxo(identifier: input("11", 1), content: output(walletAddressBech32, 5000000));
final tokenUtxo = Utxo(
  identifier: input("11", 2),
  content: output(walletAddressBech32, 3000000, tokens: [token(100)]),
);
final otherStakeUtxo = Utxo(identifier: input("11", 3), content: output(walletPaymentOtherStakeBech32, 2000000));
final walletUtxos = [spendUtxo, collateralUtxo, tokenUtxo, otherStakeUtxo];
final foreignInput = input("22", 0);

String describe(TxDiff Function() run) => const JsonEncoder.withIndent("  ").convert(_describe(run));

Map<String, Object?> _describe(TxDiff Function() run) {
  try {
    return describeTxDiff(run());
  } catch (e) {
    // the exceptions diff() throws are part of what it does: diff() refuses a transaction by throwing
    final type = switch (e) {
      CollateralExposureTooHighException() => "CollateralExposureTooHighException",
      TransactionMarkedInvalidException() => "TransactionMarkedInvalidException",
      Exception() => "Exception",
      _ => null,
    };
    if (type == null) rethrow;
    return {"throws": type, "message": e.toString()};
  }
}

Map<String, Object?> describeTxDiff(TxDiff txDiff) => {
  "lovelace": txDiff.diff.lovelace.toBigInt().toString(),
  "assets": [
    for (final multiAsset in txDiff.diff.multiAssets)
      for (final asset in multiAsset.assets)
        "${multiAsset.policyId.hexValue}.${asset.assetName.hexValue}=${asset.value.toBigInt()}",
  ],
  "usedUtxos": [for (final utxo in txDiff.usedUtxos) _id(utxo.identifier)],
  "stakeDelegationPoolId": txDiff.stakeDelegationPoolId,
  "dRepDelegation": txDiff.dRepDelegation?.serializeHexString(),
  "dRepRegistration": txDiff.dRepRegistration?.let((e) => "${e.dRepId} ${e.metadataUrl}"),
  "dRepUpdate": txDiff.dRepUpdate?.let((e) => "${e.dRepId} ${e.metadataUrl}"),
  "authorizeConstitutionalCommitteeHot": txDiff.authorizeConstitutionalCommitteeHot?.serializeHexString(),
  "resignConstitutionalCommitteeCold": txDiff.resignConstitutionalCommitteeCold?.serializeHexString(),
  "votes": [for (final vote in txDiff.votes) "${_actionId(vote.action)}=${vote.vote.name}"],
  "proposals": [
    for (final proposal in txDiff.proposals)
      "${_actionId(proposal.proposalId)} ${proposal.proposal.serializeHexString()}",
  ],
  "dRepDeregistration": txDiff.dRepDeregistration,
  "stakeDeregistration": txDiff.stakeDeregistration,
  "marshalBlake2b256": blake2bHash256(txDiff.marshal()).hexEncode(),
};

String _id(CardanoTransactionInput input) => "${input.transactionHash.hexValue}#${input.index}";
String _actionId(GovActionId id) => "${id.transactionId}#${id.govActionIndex}";

({String name, String Function() describe}) _case(
  String name,
  CardanoTransaction tx, {
  String receiveAddressBech32 = walletAddressBech32,
  String? drepCredential,
  String? ccCold,
  String? ccHot,
  List<Utxo>? utxos,
  TxDiManagement txDiManagement = TxDiManagement.safeAlwaysReject,
  double? maxCollateralAdaExposure,
}) => (
  name: name,
  describe: () => describe(
    () => maxCollateralAdaExposure == null
        ? tx.diff(
            receiveAddressBech32: receiveAddressBech32,
            drepCredential: drepCredential ?? walletDRepHex,
            constitutionalCommitteeColdCredential: ccCold ?? walletCcColdHex,
            constitutionalCommitteeHotCredential: ccHot ?? walletCcHotHex,
            walletUtxos: utxos ?? walletUtxos,
            txDiManagement: txDiManagement,
          )
        : tx.diff(
            receiveAddressBech32: receiveAddressBech32,
            drepCredential: drepCredential ?? walletDRepHex,
            constitutionalCommitteeColdCredential: ccCold ?? walletCcColdHex,
            constitutionalCommitteeHotCredential: ccHot ?? walletCcHotHex,
            walletUtxos: utxos ?? walletUtxos,
            txDiManagement: txDiManagement,
            maxCollateralAdaExposure: maxCollateralAdaExposure,
          ),
  ),
);

CardanoTransaction _tx({
  List<CardanoTransactionInput> spent = const [],
  List<CardanoTransactionOutput> outputs = const [],
  List<Certificate>? certificates,
  List<Withdraw>? withdrawals,
  List<MultiAsset>? mint,
  List<CardanoTransactionInput>? collateral,
  CardanoTransactionOutput? collateralReturn,
  VotingProcedures? votes,
  List<ProposalProcedure>? proposals,
  bool isValidDi = true,
}) => cardanoTx(
  isValidDi: isValidDi,
  body: txBody(
    inputs: inputs(spent),
    outputs: outputs,
    fee: BigInt.from(170000),
    certs: certificates?.let(certs),
    withdrawals: withdrawals,
    mint: mint,
    collateral: collateral?.let(inputs),
    collateralReturn: collateralReturn,
    votingProcedures: votes,
    proposalProcedures: proposals,
  ),
);

List<({String name, String Function() describe})> _outputCases() => [
  _case("empty transaction", _tx()),
  _case(
    "outputs: send to another address with change",
    _tx(
      spent: [spendUtxo.identifier, foreignInput],
      outputs: [output(walletAddressBech32, 4000000), output(otherAddressBech32, 5000000)],
    ),
  ),
  _case(
    "outputs: tokens in and out",
    _tx(
      spent: [spendUtxo.identifier, tokenUtxo.identifier],
      outputs: [
        output(walletAddressBech32, 3000000, tokens: [token(60)]),
        output(
          otherAddressBech32,
          9000000,
          tokens: [
            token(40),
            token(5, nameHex: "75"),
          ],
        ),
      ],
    ),
  ),
  _case(
    "outputs: the wallet's payment credential with another stake credential is not the wallet",
    _tx(spent: [spendUtxo.identifier], outputs: [output(walletPaymentOtherStakeBech32, 9000000)]),
  ),
  _case(
    "outputs: the wallet's enterprise address is not the wallet",
    _tx(spent: [spendUtxo.identifier], outputs: [output(walletEnterpriseBech32, 9000000)]),
  ),
  _case(
    "outputs: spending a wallet UTxO at another address of the wallet",
    _tx(spent: [otherStakeUtxo.identifier], outputs: [output(walletAddressBech32, 1800000)]),
  ),
  _case(
    "outputs: received only, no wallet input",
    _tx(
      spent: [foreignInput],
      outputs: [
        output(walletAddressBech32, 7000000, tokens: [token(1)]),
      ],
    ),
  ),
  _case(
    "outputs: datum and script ref to the wallet",
    _tx(
      spent: [spendUtxo.identifier],
      outputs: [
        output(
          walletAddressBech32,
          9000000,
          datum: OutputDatum.hash(Uint8List(32)),
          scriptRef: Uint8List.fromList([0x82, 0x01, 0x40]),
        ),
      ],
    ),
  ),
  _case(
    "outputs: two outputs to the wallet",
    _tx(
      spent: [spendUtxo.identifier],
      outputs: [
        output(walletAddressBech32, 4000000),
        output(walletAddressBech32, 5000000, tokens: [token(2)]),
      ],
    ),
  ),
  _case(
    "outputs: the last of duplicate wallet UTxOs wins",
    _tx(spent: [spendUtxo.identifier], outputs: [output(otherAddressBech32, 9000000)]),
    utxos: [
      spendUtxo,
      Utxo(identifier: spendUtxo.identifier, content: output(walletAddressBech32, 20000000)),
    ],
  ),
  _case(
    "outputs: a mint is not summarised",
    _tx(
      spent: [spendUtxo.identifier],
      outputs: [
        output(walletAddressBech32, 9000000, tokens: [token(7)]),
      ],
      mint: [token(7)],
    ),
  ),
];

List<({String name, String Function() describe})> _withdrawalCases() => [
  for (final (name, withdrawals) in [
    ("own", [Withdraw(walletRewardBech32, BigInt.from(1500000))]),
    ("foreign", [Withdraw(otherRewardBech32, BigInt.from(1500000))]),
    (
      "own and foreign",
      [Withdraw(otherRewardBech32, BigInt.from(7000000)), Withdraw(walletRewardBech32, BigInt.from(1500000))],
    ),
    (
      "own twice",
      [Withdraw(walletRewardBech32, BigInt.from(1500000)), Withdraw(walletRewardBech32, BigInt.from(500000))],
    ),
    ("own hash as a script reward address", [Withdraw(walletScriptRewardBech32, BigInt.from(1500000))]),
    ("own zero", [Withdraw(walletRewardBech32, BigInt.zero)]),
    ("empty", <Withdraw>[]),
  ])
    _case(
      "withdrawals: $name",
      _tx(spent: [spendUtxo.identifier], outputs: [output(walletAddressBech32, 11000000)], withdrawals: withdrawals),
    ),
];

/// Every certificate kind, built for a subject credential.
enum _Role { stake, pool, committee, drep }

final _certificateKinds = <(_Role, String, Certificate Function(Credential))>[
  (_Role.stake, "stakeRegistrationLegacy", (c) => Certificate.stakeRegistrationLegacy(stakeCredential: c)),
  (_Role.stake, "stakeDeRegistrationLegacy", (c) => Certificate.stakeDeRegistrationLegacy(stakeCredential: c)),
  (_Role.stake, "stakeDelegation", (c) => Certificate.stakeDelegation(stakeCredential: c, stakePoolId: poolA)),
  (_Role.stake, "stakeRegistration", (c) => Certificate.stakeRegistration(stakeCredential: c, coin: deposit)),
  (_Role.stake, "stakeDeRegistration", (c) => Certificate.stakeDeRegistration(stakeCredential: c, coin: deposit)),
  (_Role.stake, "voteDelegation", (c) => Certificate.voteDelegation(stakeCredential: c, dRep: drepKey)),
  (
    _Role.stake,
    "stakeVoteDelegation",
    (c) => Certificate.stakeVoteDelegation(stakeCredential: c, stakePoolId: poolA, dRep: drepScript),
  ),
  (
    _Role.stake,
    "stakeRegistrationDelegation",
    (c) => Certificate.stakeRegistrationDelegation(stakeCredential: c, stakePoolId: poolA, coin: deposit),
  ),
  (
    _Role.stake,
    "voteRegistrationDelegation",
    (c) => Certificate.voteRegistrationDelegation(stakeCredential: c, dRep: Drep.abstain(), coin: deposit),
  ),
  (
    _Role.stake,
    "stakeVoteRegistrationDelegation",
    (c) => Certificate.stakeVoteRegistrationDelegation(
      stakeCredential: c,
      stakePoolId: poolA,
      dRep: Drep.noConfidence(),
      coin: deposit,
    ),
  ),
  (
    _Role.pool,
    "poolRegistration",
    (c) => Certificate.poolRegistration(
      operator: StakePoolId(c.vKeyHash),
      vrfKeyHash: Uint8List(32),
      pledge: deposit,
      cost: deposit,
      margin: RationalNumber(numerator: BigInt.one, denominator: BigInt.from(100)),
      rewardAccount: walletRewardBech32.bech32Decode(),
      poolOwners: [c.vKeyHash],
      relays: CborList(const []),
      poolMetadata: null,
    ),
  ),
  (
    _Role.pool,
    "poolRetirement",
    (c) => Certificate.poolRetirement(operator: StakePoolId(c.vKeyHash), epoch: BigInt.from(500).toCborInt()),
  ),
  (
    _Role.committee,
    "authorizeCommitteeHot",
    (c) => Certificate.authorizeCommitteeHot(committeeColdCredential: c, committeeHotCredential: ownCcHot),
  ),
  (
    _Role.committee,
    "resignCommitteeCold",
    (c) => Certificate.resignCommitteeCold(committeeColdCredential: c, anchor: anchor("https://resign")),
  ),
  (
    _Role.drep,
    "registerDRep",
    (c) => Certificate.registerDRep(dRepCredential: c, coin: deposit, anchor: anchor("https://register")),
  ),
  (_Role.drep, "unregisterDRep", (c) => Certificate.unregisterDRep(dRepCredential: c, coin: deposit)),
  (_Role.drep, "updateDRep", (c) => Certificate.updateDRep(dRepCredential: c, anchor: null)),
];

List<({String name, String Function() describe})> _certificateCases() {
  CardanoTransaction withCerts(List<Certificate> certificates) => _tx(
    spent: [spendUtxo.identifier],
    outputs: [output(walletAddressBech32, 7830000)],
    certificates: certificates,
  );
  Credential own(_Role role) => switch (role) {
    _Role.stake || _Role.pool => ownStake,
    _Role.committee => ownCcCold,
    _Role.drep => ownDRep,
  };
  Credential ownHashAsScript(_Role role) => switch (role) {
    _Role.stake || _Role.pool => ownStakeHashAsScript,
    _Role.committee => ownCcColdHashAsScript,
    _Role.drep => ownDRepHashAsScript,
  };

  return [
    for (final (role, name, build) in _certificateKinds) ...[
      _case("certificates: $name, own", withCerts([build(own(role))])),
      _case("certificates: $name, foreign", withCerts([build(other)])),
      _case("certificates: $name, own hash as a script credential", withCerts([build(ownHashAsScript(role))])),
    ],
    _case(
      "certificates: every kind, own",
      withCerts([for (final (role, _, build) in _certificateKinds) build(own(role))]),
    ),
    _case(
      "certificates: every kind, own, reversed",
      withCerts([for (final (role, _, build) in _certificateKinds.reversed) build(own(role))]),
    ),
    _case(
      "certificates: every kind, foreign",
      withCerts([for (final (_, _, build) in _certificateKinds) build(other)]),
    ),
    _case(
      "certificates: two own pool delegations, the last wins",
      withCerts([
        Certificate.stakeDelegation(stakeCredential: ownStake, stakePoolId: poolA),
        Certificate.stakeDelegation(stakeCredential: ownStake, stakePoolId: poolB),
      ]),
    ),
    _case(
      "certificates: own pool delegation then a foreign one",
      withCerts([
        Certificate.stakeDelegation(stakeCredential: ownStake, stakePoolId: poolA),
        Certificate.stakeDelegation(stakeCredential: other, stakePoolId: poolB),
      ]),
    ),
    _case(
      "certificates: two own vote delegations, the last wins",
      withCerts([
        Certificate.voteDelegation(stakeCredential: ownStake, dRep: drepKey),
        Certificate.stakeVoteDelegation(stakeCredential: ownStake, stakePoolId: poolB, dRep: Drep.abstain()),
      ]),
    ),
    _case(
      "certificates: two own DRep registrations, the last wins",
      withCerts([
        Certificate.registerDRep(dRepCredential: ownDRep, coin: deposit, anchor: anchor("https://first")),
        Certificate.registerDRep(dRepCredential: ownDRep, coin: deposit, anchor: null),
      ]),
    ),
    _case(
      "certificates: own DRep registration, update and deregistration",
      withCerts([
        Certificate.registerDRep(dRepCredential: ownDRep, coin: deposit, anchor: anchor("https://first")),
        Certificate.updateDRep(dRepCredential: ownDRep, anchor: anchor("https://update1")),
        Certificate.updateDRep(dRepCredential: ownDRep, anchor: anchor("https://update2")),
        Certificate.unregisterDRep(dRepCredential: ownDRep, coin: deposit),
      ]),
    ),
    _case(
      "certificates: two own committee hot authorizations, the last wins",
      withCerts([
        Certificate.authorizeCommitteeHot(committeeColdCredential: ownCcCold, committeeHotCredential: ownCcHot),
        Certificate.authorizeCommitteeHot(committeeColdCredential: ownCcCold, committeeHotCredential: other),
      ]),
    ),
    _case(
      "certificates: own committee resignation then a foreign one",
      withCerts([
        Certificate.resignCommitteeCold(committeeColdCredential: ownCcCold, anchor: null),
        Certificate.resignCommitteeCold(committeeColdCredential: other, anchor: anchor("https://other")),
      ]),
    ),
    _case(
      "certificates: own registration with delegation, then deregistration",
      withCerts([
        Certificate.stakeVoteRegistrationDelegation(
          stakeCredential: ownStake,
          stakePoolId: poolA,
          dRep: drepKey,
          coin: deposit,
        ),
        Certificate.stakeDeRegistration(stakeCredential: ownStake, coin: deposit),
      ]),
    ),
    _case(
      "certificates: own deregistration, then registration with delegation",
      withCerts([
        Certificate.stakeDeRegistrationLegacy(stakeCredential: ownStake),
        Certificate.voteRegistrationDelegation(stakeCredential: ownStake, dRep: drepScript, coin: deposit),
      ]),
    ),
    _case(
      "certificates: foreign deregistration after own registration",
      withCerts([
        Certificate.stakeRegistration(stakeCredential: ownStake, coin: deposit),
        Certificate.stakeDeRegistration(stakeCredential: other, coin: deposit),
        Certificate.unregisterDRep(dRepCredential: other, coin: deposit),
      ]),
    ),
    _case("certificates: empty list", withCerts(const [])),
  ];
}

VotingProcedures _voting(Map<Voter, List<(GovActionId, Vote)>> votes) => VotingProcedures(
  voting: {
    for (final MapEntry(key: voter, value: list) in votes.entries)
      voter: (
        {for (final (id, vote) in list) id: VotingProcedure(vote: vote, anchor: null)},
        CborLengthType.definite,
      ),
  },
);

final _actionA = GovActionId(transactionId: "e1" * 32, govActionIndex: 0);
final _actionB = GovActionId(transactionId: "e2" * 32, govActionIndex: 3);

ProposalProcedure _proposal(GovAction action) => ProposalProcedure(
  deposit: BigInt.from(100000000000).toCborInt(),
  rewardAccount: walletRewardBech32.bech32Decode(),
  govAction: action,
  anchor: anchor("https://proposal"),
);

List<({String name, String Function() describe})> _voteAndProposalCases() {
  CardanoTransaction withVotes(Map<Voter, List<(GovActionId, Vote)>> votes) =>
      _tx(spent: [spendUtxo.identifier], outputs: [output(walletAddressBech32, 9830000)], votes: _voting(votes));
  Voter voter(VoterType type, String hashHex) => Voter(voterType: type, vKeyHash: hashHex.hexDecode());

  return [
    _case(
      "votes: own DRep on two actions",
      withVotes({
        voter(VoterType.DREP_KEY_HASH, walletDRepHex): [(_actionA, Vote.yes), (_actionB, Vote.abstain)],
      }),
    ),
    _case(
      "votes: own committee hot key",
      withVotes({
        voter(VoterType.CONSTITUTIONAL_COMMITTEE_HOT_KEY_HASH, walletCcHotHex): [(_actionA, Vote.no)],
      }),
    ),
    _case(
      "votes: foreign DRep",
      withVotes({
        voter(VoterType.DREP_KEY_HASH, otherHashHex): [(_actionA, Vote.yes)],
      }),
    ),
    _case(
      "votes: own and foreign voters",
      withVotes({
        voter(VoterType.DREP_KEY_HASH, otherHashHex): [(_actionA, Vote.yes)],
        voter(VoterType.DREP_KEY_HASH, walletDRepHex): [(_actionB, Vote.no)],
        voter(VoterType.CONSTITUTIONAL_COMMITTEE_HOT_KEY_HASH, walletCcHotHex): [(_actionA, Vote.abstain)],
      }),
    ),
    _case(
      "votes: own DRep hash as a script voter",
      withVotes({
        voter(VoterType.DREP_SCRIPT_HASH, walletDRepHex): [(_actionA, Vote.yes)],
      }),
    ),
    _case(
      "votes: own DRep hash as a pool voter",
      withVotes({
        voter(VoterType.STAKING_POOL_KEY_HASH, walletDRepHex): [(_actionA, Vote.yes)],
      }),
    ),
    _case(
      "votes: own committee cold hash as a hot voter",
      withVotes({
        voter(VoterType.CONSTITUTIONAL_COMMITTEE_HOT_KEY_HASH, walletCcColdHex): [(_actionA, Vote.yes)],
      }),
    ),
    _case("votes: none", withVotes({})),
    _case(
      "proposals: two",
      _tx(
        spent: [spendUtxo.identifier],
        outputs: [output(walletAddressBech32, 9830000)],
        proposals: [
          _proposal(const GovAction.infoAction()),
          _proposal(GovAction.noConfidence(prevGovActionId: _actionA)),
        ],
      ),
    ),
    _case(
      "proposals: empty list",
      _tx(spent: [spendUtxo.identifier], outputs: [output(walletAddressBech32, 9830000)], proposals: const []),
    ),
  ];
}

List<({String name, String Function() describe})> _collateralCases() {
  CardanoTransaction withCollateral(List<CardanoTransactionInput> collateral, CardanoTransactionOutput? returned) =>
      _tx(
        spent: [spendUtxo.identifier],
        outputs: [output(walletAddressBech32, 9830000)],
        collateral: collateral,
        collateralReturn: returned,
      );

  return [
    _case(
      "collateral: own, returned to the wallet",
      withCollateral([collateralUtxo.identifier], output(walletAddressBech32, 3000000)),
    ),
    _case("collateral: own, no return, within the limit", withCollateral([collateralUtxo.identifier], null)),
    _case(
      "collateral: own with a token, the token returned",
      withCollateral([tokenUtxo.identifier], output(walletAddressBech32, 1000000, tokens: [token(100)])),
    ),
    _case("collateral: own with a token, not returned", withCollateral([tokenUtxo.identifier], null)),
    _case(
      "collateral: own with a token, part of it returned",
      withCollateral([tokenUtxo.identifier], output(walletAddressBech32, 1000000, tokens: [token(99)])),
    ),
    _case(
      "collateral: own, returned to another address",
      withCollateral([collateralUtxo.identifier], output(otherAddressBech32, 5000000)),
    ),
    _case(
      "collateral: own, more returned than taken",
      withCollateral([collateralUtxo.identifier], output(walletAddressBech32, 8000000, tokens: [token(1)])),
    ),
    _case(
      "collateral: above a lower limit",
      withCollateral([collateralUtxo.identifier], output(walletAddressBech32, 3000000)),
      maxCollateralAdaExposure: 1.5,
    ),
    _case(
      "collateral: at a lower limit",
      withCollateral([collateralUtxo.identifier], output(walletAddressBech32, 3000000)),
      maxCollateralAdaExposure: 2,
    ),
    _case(
      "collateral: above the default limit",
      withCollateral([spendUtxo.identifier, collateralUtxo.identifier, otherStakeUtxo.identifier], null),
    ),
    _case(
      "collateral: foreign, no return",
      withCollateral([foreignInput], null),
    ),
    _case(
      "collateral: foreign, returned to the wallet",
      withCollateral([foreignInput], output(walletAddressBech32, 50000000)),
    ),
    _case("collateral: empty list", withCollateral(const [], null)),
  ];
}

/// A body that does a bit of everything.
CardanoTransaction _richTx({required bool isValidDi}) => _tx(
  isValidDi: isValidDi,
  spent: [spendUtxo.identifier, tokenUtxo.identifier, foreignInput],
  outputs: [
    output(walletAddressBech32, 8000000, tokens: [token(50)]),
    output(otherAddressBech32, 4000000, tokens: [token(50)]),
  ],
  certificates: [
    Certificate.stakeVoteRegistrationDelegation(
      stakeCredential: ownStake,
      stakePoolId: poolA,
      dRep: drepKey,
      coin: deposit,
    ),
    Certificate.registerDRep(dRepCredential: ownDRep, coin: deposit, anchor: anchor("https://drep")),
  ],
  withdrawals: [Withdraw(walletRewardBech32, BigInt.from(1000000))],
  votes: _voting({
    Voter(voterType: VoterType.DREP_KEY_HASH, vKeyHash: walletDRepHex.hexDecode()): [(_actionA, Vote.yes)],
  }),
  proposals: [_proposal(const GovAction.infoAction())],
  collateral: [collateralUtxo.identifier, foreignInput],
  collateralReturn: output(walletAddressBech32, 3000000),
);

List<({String name, String Function() describe})> _isValidCases() => [
  for (final txDiManagement in TxDiManagement.values) ...[
    _case("isValid: true, ${txDiManagement.name}", _richTx(isValidDi: true), txDiManagement: txDiManagement),
    _case("isValid: false, ${txDiManagement.name}", _richTx(isValidDi: false), txDiManagement: txDiManagement),
    _case(
      "isValid: absent, ${txDiManagement.name}",
      _richTx(isValidDi: true).copyWith(isValidDi: null),
      txDiManagement: txDiManagement,
    ),
    _case(
      "isValid: false with a collateral return to another address, ${txDiManagement.name}",
      _tx(
        isValidDi: false,
        spent: [spendUtxo.identifier],
        collateral: [collateralUtxo.identifier],
        collateralReturn: output(otherAddressBech32, 4000000),
      ),
      txDiManagement: txDiManagement,
    ),
    _case(
      "isValid: false with too much collateral exposed, ${txDiManagement.name}",
      _tx(isValidDi: false, spent: [spendUtxo.identifier], collateral: [tokenUtxo.identifier]),
      txDiManagement: txDiManagement,
    ),
  ],
];

List<({String name, String Function() describe})> _receiveAddressCases() => [
  _case("receive address: enterprise", _richTx(isValidDi: true), receiveAddressBech32: walletEnterpriseBech32),
  _case("receive address: reward", _richTx(isValidDi: true), receiveAddressBech32: walletRewardBech32),
  _case(
    "receive address: base with a script stake credential",
    _richTx(isValidDi: true),
    receiveAddressBech32: walletPaymentScriptStakeBech32,
  ),
  _case(
    "receive address: another base address of the wallet",
    _richTx(isValidDi: true),
    receiveAddressBech32: walletPaymentOtherStakeBech32,
  ),
];

/// Every real transaction, seen from each of its first base-address outputs, with wallet UTxOs made up for its inputs
/// and collateral, and the first DRep and committee credentials it has as the wallet's.
List<({String name, String Function() describe})> _fixtureCases() => [
  for (final fixture in TestCaseTx.values) ..._fixtureCasesOf(fixture),
];

List<({String name, String Function() describe})> _fixtureCasesOf(TestCaseTx fixture) {
  final tx = CardanoTransaction.deserializeFromHex(fixture.cborHex);
  final body = tx.body;
  final receiveAddresses = body.outputs
      .map((e) => CardanoAddress(e.address.value))
      .where((e) => e.addressType == AddressType.base)
      .map((e) => e.bech32Encoded)
      .toSet()
      .take(3)
      .toList();
  final voters = body.votingProcedures?.voting.keys ?? const <Voter>[];
  final certificates = body.certs?.certificates ?? const <Certificate>[];
  final drepHex =
      voters
          .where((e) => e.voterType == VoterType.DREP_KEY_HASH)
          .map((e) => e.vKeyHash.hexEncode())
          .followedBy(
            certificates
                .map(
                  (e) => switch (e) {
                    Certificate_RegisterDRep(:final dRepCredential) ||
                    Certificate_UnregisterDRep(:final dRepCredential) ||
                    Certificate_UpdateDRep(:final dRepCredential) => dRepCredential.vKeyHash.hexEncode(),
                    _ => null,
                  },
                )
                .nonNulls,
          )
          .firstOrNull ??
      "00" * 28;
  final ccHotHex =
      voters
          .where((e) => e.voterType == VoterType.CONSTITUTIONAL_COMMITTEE_HOT_KEY_HASH)
          .map((e) => e.vKeyHash.hexEncode())
          .firstOrNull ??
      "00" * 28;

  final spent = [...body.inputs.data, ...?body.collateral?.data];
  List<Utxo> utxosAt(String addressBech32) => [
    for (final (index, input) in spent.indexed)
      Utxo(identifier: input, content: output(addressBech32, (index + 1) * 1000000)),
  ];

  return [
    for (final receiveAddress in receiveAddresses.isEmpty ? [walletAddressBech32] : receiveAddresses) ...[
      _case(
        "fixture ${fixture.name} to $receiveAddress",
        tx,
        receiveAddressBech32: receiveAddress,
        drepCredential: drepHex,
        ccHot: ccHotHex,
        utxos: utxosAt(receiveAddress),
      ),
      _case(
        "fixture ${fixture.name} to $receiveAddress, marked invalid, collateral only",
        tx.copyWith(isValidDi: false),
        receiveAddressBech32: receiveAddress,
        drepCredential: drepHex,
        ccHot: ccHotHex,
        utxos: utxosAt(receiveAddress),
        txDiManagement: TxDiManagement.dangerouslyAssumeOnlyCollateralBurnOnInvalidDi,
      ),
    ],
  ];
}
