// Generated from cardano_dart_types 4.0.2's CardanoTransaction.diff, before TxEffects. Do not edit.
// ignore_for_file: leading_newlines_in_multiline_strings, unnecessary_raw_strings

const txDiffGoldens = <String, String>{
  r"""empty transaction""": r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""outputs: send to another address with change""": r"""{
  "lovelace": "-6000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "19e4af3ea35fa1cb67589e1563c6a298a1f9800c483835a1f52a085ee145609c"
}""",
  r"""outputs: tokens in and out""": r"""{
  "lovelace": "-10000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-40"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "53c308a8171c72109df321a84699e7299ec22f73d021ac7540c1eda877eb190e"
}""",
  r"""outputs: the wallet's payment credential with another stake credential is not the wallet""": r"""{
  "lovelace": "-10000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ae79937c72992665bff0454478631806745c667a3948eb8c1aca12138930615c"
}""",
  r"""outputs: the wallet's enterprise address is not the wallet""": r"""{
  "lovelace": "-10000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ae79937c72992665bff0454478631806745c667a3948eb8c1aca12138930615c"
}""",
  r"""outputs: spending a wallet UTxO at another address of the wallet""": r"""{
  "lovelace": "-200000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#3"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8a2b1282ed2ff8b72020dbdd7084a8f54e4c6b49760c255f892a335588b3ed34"
}""",
  r"""outputs: received only, no wallet input""": r"""{
  "lovelace": "7000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=1"
  ],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "50ae970b77c0241b4e9f08be7c4f1d2022b3553fffd2b833ddc325fce9e89dbe"
}""",
  r"""outputs: datum and script ref to the wallet""": r"""{
  "lovelace": "-1000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "938f9776499777f92ed9ef030d10235ed3f808c28b6413e1db88975b87a416a4"
}""",
  r"""outputs: two outputs to the wallet""": r"""{
  "lovelace": "-1000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=2"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "a24bd478542b9fcdea9b22a187442613cfebbe26c6409ab1c9ab80d44e22b662"
}""",
  r"""outputs: the last of duplicate wallet UTxOs wins""": r"""{
  "lovelace": "-20000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "9ee3d6af8a39a2e959a9951c8bc0ea53ffb2e0a773dc003041d71993065e07ef"
}""",
  r"""outputs: a mint is not summarised""": r"""{
  "lovelace": "-1000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=7"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "08ce0264679433f9d5a4e032bc192a2fb6ac6a032893bf1357f9fcc0fedb1a38"
}""",
  r"""withdrawals: own""": r"""{
  "lovelace": "-500000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "aa40026f83bd4445b7aad979eb9ea38426bcd17bc5f64900db5c497db17164b3"
}""",
  r"""withdrawals: foreign""": r"""{
  "lovelace": "1000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ff399291bb202c6a957e53b66b3be77b4335a7045e2a6cdb07a28a0a5da8fd18"
}""",
  r"""withdrawals: own and foreign""": r"""{
  "lovelace": "-500000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "aa40026f83bd4445b7aad979eb9ea38426bcd17bc5f64900db5c497db17164b3"
}""",
  r"""withdrawals: own twice""": r"""{
  "lovelace": "-1000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "938f9776499777f92ed9ef030d10235ed3f808c28b6413e1db88975b87a416a4"
}""",
  r"""withdrawals: own hash as a script reward address""": r"""{
  "lovelace": "1000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ff399291bb202c6a957e53b66b3be77b4335a7045e2a6cdb07a28a0a5da8fd18"
}""",
  r"""withdrawals: own zero""": r"""{
  "lovelace": "1000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ff399291bb202c6a957e53b66b3be77b4335a7045e2a6cdb07a28a0a5da8fd18"
}""",
  r"""withdrawals: empty""": r"""{
  "lovelace": "1000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ff399291bb202c6a957e53b66b3be77b4335a7045e2a6cdb07a28a0a5da8fd18"
}""",
  r"""certificates: stakeRegistrationLegacy, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeRegistrationLegacy, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeRegistrationLegacy, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeDeRegistrationLegacy, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": true,
  "marshalBlake2b256": "9392705cc48fbfd570a2fedc52d58ae5bb3fcc8efad6a629aa2f5b65d0a30b9a"
}""",
  r"""certificates: stakeDeRegistrationLegacy, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeDeRegistrationLegacy, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": true,
  "marshalBlake2b256": "9392705cc48fbfd570a2fedc52d58ae5bb3fcc8efad6a629aa2f5b65d0a30b9a"
}""",
  r"""certificates: stakeDelegation, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8abb091d91907859213d47a498e06af20e2471b78ba88d23beb8ab7ee4b382a2"
}""",
  r"""certificates: stakeDelegation, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeDelegation, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8abb091d91907859213d47a498e06af20e2471b78ba88d23beb8ab7ee4b382a2"
}""",
  r"""certificates: stakeRegistration, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeRegistration, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeRegistration, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeDeRegistration, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": true,
  "marshalBlake2b256": "9392705cc48fbfd570a2fedc52d58ae5bb3fcc8efad6a629aa2f5b65d0a30b9a"
}""",
  r"""certificates: stakeDeRegistration, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeDeRegistration, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": true,
  "marshalBlake2b256": "9392705cc48fbfd570a2fedc52d58ae5bb3fcc8efad6a629aa2f5b65d0a30b9a"
}""",
  r"""certificates: voteDelegation, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5ecd585f0382cf4da26436a795cd6c323f64dabe3f41d1c6ac7e35f83f5e4552"
}""",
  r"""certificates: voteDelegation, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: voteDelegation, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5ecd585f0382cf4da26436a795cd6c323f64dabe3f41d1c6ac7e35f83f5e4552"
}""",
  r"""certificates: stakeVoteDelegation, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8201581cd2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "74f754f0c5ce1e0fde08cb3e317e717d710f1d479e7a899cd1eef8c929bd85ba"
}""",
  r"""certificates: stakeVoteDelegation, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeVoteDelegation, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8201581cd2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "74f754f0c5ce1e0fde08cb3e317e717d710f1d479e7a899cd1eef8c929bd85ba"
}""",
  r"""certificates: stakeRegistrationDelegation, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8abb091d91907859213d47a498e06af20e2471b78ba88d23beb8ab7ee4b382a2"
}""",
  r"""certificates: stakeRegistrationDelegation, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeRegistrationDelegation, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8abb091d91907859213d47a498e06af20e2471b78ba88d23beb8ab7ee4b382a2"
}""",
  r"""certificates: voteRegistrationDelegation, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8102",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "4c6039c86c69777682cce3790f8d990a1a794afaf8ffe1ac31197ce399036f58"
}""",
  r"""certificates: voteRegistrationDelegation, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: voteRegistrationDelegation, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8102",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "4c6039c86c69777682cce3790f8d990a1a794afaf8ffe1ac31197ce399036f58"
}""",
  r"""certificates: stakeVoteRegistrationDelegation, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8103",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "3156d1dc869a7efcead3e4386a7c5992c5624f16864a3a0ebf1a96db8ada02c1"
}""",
  r"""certificates: stakeVoteRegistrationDelegation, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: stakeVoteRegistrationDelegation, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8103",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "3156d1dc869a7efcead3e4386a7c5992c5624f16864a3a0ebf1a96db8ada02c1"
}""",
  r"""certificates: poolRegistration, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: poolRegistration, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: poolRegistration, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: poolRetirement, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: poolRetirement, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: poolRetirement, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: authorizeCommitteeHot, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": "8200581cdddddddddddddddddddddddddddddddddddddddddddddddddddddddd",
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "560acd2f5c176a159b4ffc64f2b33564f0418a27d14bcc484d4e228b1673682f"
}""",
  r"""certificates: authorizeCommitteeHot, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: authorizeCommitteeHot, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": "8200581cdddddddddddddddddddddddddddddddddddddddddddddddddddddddd",
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "560acd2f5c176a159b4ffc64f2b33564f0418a27d14bcc484d4e228b1673682f"
}""",
  r"""certificates: resignCommitteeCold, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": "8200581ccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "875b3015a1ef6b4eb052ae36d5b4f39af264aa72608eac880b106ffd33abda54"
}""",
  r"""certificates: resignCommitteeCold, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: resignCommitteeCold, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": "8201581ccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "333bd89db07f33dc8b502c67328baed85e2ea46e9555c4a40a42038678dadc1b"
}""",
  r"""certificates: registerDRep, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://register",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "98352e99134a0f542517c3f54334bce7ad05feb1e830aa3170c75490a27a5ed7"
}""",
  r"""certificates: registerDRep, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: registerDRep, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://register",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "98352e99134a0f542517c3f54334bce7ad05feb1e830aa3170c75490a27a5ed7"
}""",
  r"""certificates: unregisterDRep, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": true,
  "stakeDeregistration": false,
  "marshalBlake2b256": "c1901e9222b45c63d592f841dd865a63597277e5d68b080c51b91edfb9e918e5"
}""",
  r"""certificates: unregisterDRep, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: unregisterDRep, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": true,
  "stakeDeregistration": false,
  "marshalBlake2b256": "c1901e9222b45c63d592f841dd865a63597277e5d68b080c51b91edfb9e918e5"
}""",
  r"""certificates: updateDRep, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac null",
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "d18c4812c3f14015ab0890ca71855284890c50680db6c31f67e7c76836883838"
}""",
  r"""certificates: updateDRep, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: updateDRep, own hash as a script credential""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac null",
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "d18c4812c3f14015ab0890ca71855284890c50680db6c31f67e7c76836883838"
}""",
  r"""certificates: every kind, own""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8103",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://register",
  "dRepUpdate": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac null",
  "authorizeConstitutionalCommitteeHot": "8200581cdddddddddddddddddddddddddddddddddddddddddddddddddddddddd",
  "resignConstitutionalCommitteeCold": "8200581ccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  "votes": [],
  "proposals": [],
  "dRepDeregistration": true,
  "stakeDeregistration": false,
  "marshalBlake2b256": "0b9cde0eacdd50dacd795ea223d5e58c4562e9bb425883a2daf114a542cea6e8"
}""",
  r"""certificates: every kind, own, reversed""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://register",
  "dRepUpdate": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac null",
  "authorizeConstitutionalCommitteeHot": "8200581cdddddddddddddddddddddddddddddddddddddddddddddddddddddddd",
  "resignConstitutionalCommitteeCold": "8200581ccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "c27a905b8f70747405005bf7ff1e54caf3bbf7b386df2d6e7793962b7dda3c43"
}""",
  r"""certificates: every kind, foreign""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: two own pool delegations, the last wins""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool1kxcmrvd3kxcmrvd3kxcmrvd3kxcmrvd3kxcmrvd3kxcmzfzg587",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b1c9a68d93f4c2ed055ff63a1f88cd54a7e7e09c00288aa325b782ef9e85222e"
}""",
  r"""certificates: own pool delegation then a foreign one""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8abb091d91907859213d47a498e06af20e2471b78ba88d23beb8ab7ee4b382a2"
}""",
  r"""certificates: two own vote delegations, the last wins""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool1kxcmrvd3kxcmrvd3kxcmrvd3kxcmrvd3kxcmrvd3kxcmzfzg587",
  "dRepDelegation": "8102",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "f76c63927bcfe954f8d14bd941ec28cfe6a249f290a2a9b98296bfa0be484553"
}""",
  r"""certificates: two own DRep registrations, the last wins""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac null",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5a3e87d8b0afe3d64f2f708222a8918708e746c49de05b3732583fb82c62408d"
}""",
  r"""certificates: own DRep registration, update and deregistration""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://first",
  "dRepUpdate": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://update2",
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": true,
  "stakeDeregistration": false,
  "marshalBlake2b256": "4373074a7888915ef973b0b3a9a13919b530bdcda9a3a5b08d1153a93cabea10"
}""",
  r"""certificates: two own committee hot authorizations, the last wins""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": "8200581cffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "e8fcd68c79750c60a98a4f3c8a05f6e230b2bd1772a1b34f220e7136c1fbc30e"
}""",
  r"""certificates: own committee resignation then a foreign one""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": "8200581ccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "875b3015a1ef6b4eb052ae36d5b4f39af264aa72608eac880b106ffd33abda54"
}""",
  r"""certificates: own registration with delegation, then deregistration""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": true,
  "marshalBlake2b256": "f0562d6334dec0eac674048559f45d1615ad21be60e67d481fe098e78b68fd6f"
}""",
  r"""certificates: own deregistration, then registration with delegation""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8201581cd2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "e222066dadb111d929296983e2adab623d95ca5e2dd80de0090c18aa54d1e6d5"
}""",
  r"""certificates: foreign deregistration after own registration""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""certificates: empty list""": r"""{
  "lovelace": "-2170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "837cf0b22c03759bd88ef147230c8d5d380720dea6aee634f48cadfffdc50853"
}""",
  r"""votes: own DRep on two actions""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes",
    "e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2#3=abstain"
  ],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "bd04b6e68e2299f823d325d47f369203a6da849e62c991cab3b4e13b17dddfcb"
}""",
  r"""votes: own committee hot key""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=no"
  ],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "fece4f029b6c0a8c741dca4a83d8c748ed06260505f5a96647d86159db6fb64d"
}""",
  r"""votes: foreign DRep""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""votes: own and foreign voters""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2#3=no",
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=abstain"
  ],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "a754966e83192cc655d554a367c19cc6d60925e449a41ebd3c6131fe4e7bd5f8"
}""",
  r"""votes: own DRep hash as a script voter""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3a5d2605641c4f5faec14d3218c5a0e8a51e173fe9e78a98e553c825221dbf1"
}""",
  r"""votes: own DRep hash as a pool voter""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3a5d2605641c4f5faec14d3218c5a0e8a51e173fe9e78a98e553c825221dbf1"
}""",
  r"""votes: own committee cold hash as a hot voter""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""votes: none""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""proposals: two""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [
    "155660006105ea61c3f80f04b02e948b9f6b152be403a5d9fdc5a49e164dd636#0 8106",
    "155660006105ea61c3f80f04b02e948b9f6b152be403a5d9fdc5a49e164dd636#1 8203825820e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e100"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "cefb82610f13cb93184a1b05224d8dd37d35585ff7ad28d04ed55fdc356b2785"
}""",
  r"""proposals: empty list""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: own, returned to the wallet""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: own, no return, within the limit""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: own with a token, the token returned""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: own with a token, not returned""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [6bd844e71a61c2b592f3a67749541e4415fb8ffe504fc347034c21f39f8cbc66] puts 3 ADA and native tokens of the wallet at risk as collateral, which is lost if a script fails. At most 15 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""collateral: own with a token, part of it returned""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [5216646e4e84b71aa4c421bed8e8f425b624b05c2d62d0ff6c26183821852f1d] puts 2 ADA and native tokens of the wallet at risk as collateral, which is lost if a script fails. At most 15 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""collateral: own, returned to another address""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: own, more returned than taken""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: above a lower limit""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [3d2d5dd3e843dfac9de2b5ccc326bebad0ae03b4f0fa80229a80454d2bd9df21] puts 2 ADA of the wallet at risk as collateral, which is lost if a script fails. At most 1.5 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""collateral: at a lower limit""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: above the default limit""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [3f3bc07e304a371bce0ab5a80519932407f20c63cca2963b1f2c3afb7a7dc943] puts 17 ADA of the wallet at risk as collateral, which is lost if a script fails. At most 15 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""collateral: foreign, no return""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: foreign, returned to the wallet""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""collateral: empty list""": r"""{
  "lovelace": "-170000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b3630622f7c8d06c64945e58f4b49a09cc8977a99debbdd422e4ee52ca43a8f3"
}""",
  r"""isValid: true, safeAlwaysReject""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: false, safeAlwaysReject""": r"""{
  "throws": "TransactionMarkedInvalidException",
  "message": "Transaction [844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e] is marked as failing script validation (isValid = false) and is not summarised: the flag is not covered by the signature, so it can be switched to true after signing, and signing it as marked would only forfeit the collateral. See TxDiManagement"
}""",
  r"""isValid: absent, safeAlwaysReject""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: false with a collateral return to another address, safeAlwaysReject""": r"""{
  "throws": "TransactionMarkedInvalidException",
  "message": "Transaction [2298b3a94d93ededac4266c21476bdd541c0b43eb9e58e57d9ab45697d5ea3c0] is marked as failing script validation (isValid = false) and is not summarised: the flag is not covered by the signature, so it can be switched to true after signing, and signing it as marked would only forfeit the collateral. See TxDiManagement"
}""",
  r"""isValid: false with too much collateral exposed, safeAlwaysReject""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [a1fd9d703246a3f064f5096bcacdd29b8ce93617a8b86fd2c8d8f05d155aec87] puts 3 ADA and native tokens of the wallet at risk as collateral, which is lost if a script fails. At most 15 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""isValid: true, dangerouslyAssumeTrue""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: false, dangerouslyAssumeTrue""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: absent, dangerouslyAssumeTrue""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: false with a collateral return to another address, dangerouslyAssumeTrue""": r"""{
  "lovelace": "-10000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "ae79937c72992665bff0454478631806745c667a3948eb8c1aca12138930615c"
}""",
  r"""isValid: false with too much collateral exposed, dangerouslyAssumeTrue""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [a1fd9d703246a3f064f5096bcacdd29b8ce93617a8b86fd2c8d8f05d155aec87] puts 3 ADA and native tokens of the wallet at risk as collateral, which is lost if a script fails. At most 15 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""isValid: true, dangerouslyAssumeOnlyCollateralBurnOnInvalidDi""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: false, dangerouslyAssumeOnlyCollateralBurnOnInvalidDi""": r"""{
  "lovelace": "-2000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b775e7f4c6067a244de776cc8243a8eb017628a59d67891d9c9a78f5adaea68f"
}""",
  r"""isValid: absent, dangerouslyAssumeOnlyCollateralBurnOnInvalidDi""": r"""{
  "lovelace": "-6000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-50"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "222a4ba1f74be75995dbef9dd78fb1f6bfbe53d0c45ed7600fb27008a21a73d2"
}""",
  r"""isValid: false with a collateral return to another address, dangerouslyAssumeOnlyCollateralBurnOnInvalidDi""":
      r"""{
  "lovelace": "-5000000",
  "assets": [],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "e7e8a53868a8f94cb2f8a8ec3c06579223891411941c582541dfbfea80f8b79b"
}""",
  r"""isValid: false with too much collateral exposed, dangerouslyAssumeOnlyCollateralBurnOnInvalidDi""": r"""{
  "throws": "CollateralExposureTooHighException",
  "message": "Transaction [a1fd9d703246a3f064f5096bcacdd29b8ce93617a8b86fd2c8d8f05d155aec87] puts 3 ADA and native tokens of the wallet at risk as collateral, which is lost if a script fails. At most 15 ADA and no tokens are allowed: return the rest to the wallet address [addr1q8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qvssm7fz9ajmtd58ksljgkyvqu6gl23hlcfgv7um5v0rn8qtnzlfk] with the collateral return output, or use smaller collateral inputs"
}""",
  r"""receive address: enterprise""": r"""{
  "throws": "Exception",
  "message": "Exception: receiveAddressBech32 is not a base or stake address: addr1v8l7hny7x96fadvq8cukyqkcfca5xmkrvfrrkt7hp76v3qg8y3pyd"
}""",
  r"""receive address: reward""": r"""{
  "lovelace": "-14000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-100"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8dd379e7905a158d00d2d41b7c2365321ac631ec46b9b2d3b0d9d74ecdef6163"
}""",
  r"""receive address: base with a script stake credential""": r"""{
  "lovelace": "-14000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-100"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": "pool15xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6rgdp5xs6z98tdly",
  "dRepDelegation": "8200581cd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1",
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "8dd379e7905a158d00d2d41b7c2365321ac631ec46b9b2d3b0d9d74ecdef6163"
}""",
  r"""receive address: another base address of the wallet""": r"""{
  "lovelace": "-13000000",
  "assets": [
    "33333333333333333333333333333333333333333333333333333333.74=-100"
  ],
  "usedUtxos": [
    "1111111111111111111111111111111111111111111111111111111111111111#0",
    "1111111111111111111111111111111111111111111111111111111111111111#2"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": "drep14w46h2at4w46h2at4w46h2at4w46h2at4w46h2at4w46kxzm6ac https://drep",
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1#0=yes"
  ],
  "proposals": [
    "844d6b598dd704353bce25d45253423b08f83c63ca9c1ef0348a98d4381d711e#0 8106"
  ],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "091a0987ba72ff40f09380e0ad165c30dc65544750285104998eefc46597aeea"
}""",
  r"""fixture sentryF8 to addr1q9jxx0zle0ktnye4td4e6d2a56mrnksddt6vtp46yu577ack3avz4t7pe28xqtjgf3a965vyapwsxkxhk668uy973cqsqyl6pt""":
      r"""{
  "lovelace": "-376500000",
  "assets": [
    "084f29a424e87baca7a80b9d856f26933bc8a023ef1ffe53ed8f98dd.4c61796572=276479"
  ],
  "usedUtxos": [
    "e8824c7a0c4e4d7d58009ba1675a72656f4899278906d9523cf0408f1a98f7fb#0",
    "81bbdfd49a781e25b819d284ee528ff98ab8227f2effb0a4bf188fc26e701672#0",
    "29944bdde1c50ad173fe653475f10c58ec591399ffe254d10522f3f1238a56f9#2",
    "3ed7b2bc0a8aa19ca072227e8b97f9f074e2ed04351be652e63da67e1f0a6658#2",
    "929a34a45bf040cd6ba0571e35d7525774e81d8b2e2e1086fefe865dfe5c1ef6#0",
    "424b798f4141f85da6f66f50337501b40f166eeba5c8ebf307e88196825d9262#0",
    "e3b204936bec62a55d49497ada97fb2325ae82ac94a27225083c6de8fd754010#0",
    "7fe7b158cad84113e70f7544511f7b72c6a5b1443f08702581db2bdaf966c383#0",
    "4a19461044319f217d2278720cc7b91ba70ae8f88b43aa55c6346058b7a2f490#4",
    "4a19461044319f217d2278720cc7b91ba70ae8f88b43aa55c6346058b7a2f490#10",
    "dd432978b0ded5bd26606b42dd54bedaa8871be45c2be6e0b54256bf1dad0052#0",
    "5a0948350135c346f31641ed43dd44c28e8e08475f82888b54cd80a7c45e4846#0",
    "ef59b0b0500dc2b9146ea66aa1b9fef0af5bac421514daa99977061f013cf809#0",
    "122d57f1ccb023c5124175e0b2f7d541b307b31c9a56eefd639ec1aca3328144#0",
    "77cb4ec145029f998c60d68ebbdd83f27456128013078cc7f7e36b0ed42ef7e5#1",
    "a2b0ccf3cbd81961c45d77a448a372feaa38a1be38d713fb6ddb2cdca492c487#1",
    "bee714330b4f23fbbca235d75084730c3da59152764823b3326f7111457de77a#1",
    "9fbe962ae356022e48c79b78f5f8ef5ea479c7a6e564dca62169aec600b9558a#0",
    "29692d17ee764a154985542d0073b3262d9b53b39c104fa4c1b170b0ab3442bc#2",
    "d798bae11d049d323d5fb5799902acf2a6e1d4c425b44104d855675af3ae20a5#2",
    "d07bc607c790f5973b23c518b06c80e1f2aff11cdf0209d89b4420a68a519557#0",
    "4a3da257bbace0df28cd96c0a7c2533b46f57db74d74b777ff0e8ddf3ef68b6e#0",
    "6eb61e8770120b43ac60745d54a0ff2b7f32e6f2e30fe79bbf1aa238741984ec#0",
    "852f18cd955278f98a90cf6f131cbe13214d88b432c893d5cfe7704c17e26fda#2",
    "1f1ac2c017ef7268713a30be4411613b729182136bcab918ce8259da378bc36e#2",
    "86e50f537599cfd7f1ee004b7f6a0b55fb41b94f09287f6dd2fcc54c25052b7e#0",
    "eadc02e2588fbb0dae33e22dcc2803d547c1fc1fd31fc9db8854ce883e8352e2#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "c857824941d1b4de8f203f11c1331fb412616387ce817d0c4154b21b5d473a89"
}""",
  r"""fixture sentryF8 to addr1q9jxx0zle0ktnye4td4e6d2a56mrnksddt6vtp46yu577ack3avz4t7pe28xqtjgf3a965vyapwsxkxhk668uy973cqsqyl6pt, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryF8 to addr1qykqs09mqyfxnahm0g2nguwhxupem8rl0tj372jt7t7lfd8zdngtzqcq86sl0qp43ysml9lnrtkg2pdlunjargen7e0qk5yprw""":
      r"""{
  "lovelace": "-338222425",
  "assets": [
    "4f9db5f07abcdaf13b9c58d381748aeb91176e789dc9bb0e7357f1b7.000de140575030303333=1",
    "7d757d36ce79e19f224fd956aafe078d40f0999f944f36e42491def2.5361666172695371756164202332323732=1",
    "e79497f972acb83461608d3f48281a406ee1e9f64ed168868145141e.5374616b65506f6f6c323437=475000000",
    "ea02c99c0668891d6b7cdc49e075cbddf9cd5b89404e5a8a8e5d7016.534c4f5020436f696e=26376",
    "f28f457472e539dc75e1598a2beddf49ce5a717998c708f05f5de610.44454653=25",
    "f42d942e6d7f9f3adeacd3468df58079867da7c12cfeff784dd68a2b.5468652043686f73656e20447578=69",
    "f4364875e75320d405ceadebdf0db63fadaff55c72d4ff6b82f0676a.434152474f=16100000",
    "f5808c2c990d86da54bfc97d89cee6efa20cd8461616359478d96b4c.4670b06ae5b94c7bb8f122ee36696ac3bcf5de284131320f8ced558f6f6d96a5=80523",
    "f5808c2c990d86da54bfc97d89cee6efa20cd8461616359478d96b4c.7688568bbae05b5622835c99ab3d2af9ab2903666498b974b7cdfc0b5b93d7c7=1383020",
    "f6935753e74d2e2a2c3a24965ec25a7baaa5b0034c6bc5a075c856d0.43617264616e6f4e757473=2397255",
    "f6ac48c64aa7af16434d9f84e014d11fba38525b436acc338ff20b0d.4d7463=1",
    "1fdcd2b39e45911076f5010f034dc01e0cf2b926d56d2c027729844b.000de140434f412031333436=1",
    "1fdcd2b39e45911076f5010f034dc01e0cf2b926d56d2c027729844b.000de140434f412031303034=1",
    "a11467b63beea09a527d3f6fb4418cc8efa1d25c8dc0b9da10a2e668.534d617274=31000",
    "29728939434a25e57ef6a9b94ba3215508264fee665bbb35b16a2d56.000de1404d4434353735=1",
    "29728939434a25e57ef6a9b94ba3215508264fee665bbb35b16a2d56.000de1404d4431383439=1",
    "29728939434a25e57ef6a9b94ba3215508264fee665bbb35b16a2d56.000de1404d4432303132=1",
    "29728939434a25e57ef6a9b94ba3215508264fee665bbb35b16a2d56.000de1404d4432313538=1",
    "1b51b9e904971a91582cbd8ee2e3eac95f011774480c7a6df325f6de.46757a7a79536e6f7762616c6c30393035=1",
    "0f0dc956aa0bf7fdf513a658f305755cda09ca27579ad6459466a25d.000de14042616279536e656b6c657436373335=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202332343539=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202332373233=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202332373834=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202332393233=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202332393838=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333313434=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333313732=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333313736=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333323933=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333363230=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333363531=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333373034=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333373036=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333373332=1",
    "afa1a5285da6f5c0708c30315ef9afc2ee8b891bda171b8c25017bc5.53717565616b6572202333393338=1",
    "b000df2bcd82d550e3eca1181e1c45e96125055d42a57670dc495d79.4245414e=300000",
    "b0af30edf2c7f11465853821137e0a6ebc395cab71ee39c24127ffb4.4e465443=386",
    "b4273f1d8d0021d188784c3d72dc514f602b7ab8cfb87e3134550c42.446f6765414441=14500",
    "b558ea5ecfa2a6e9701dab150248e94104402f789c090426eb60eb60.536e656b6b696530333538=1",
    "b6408f665a71750e622a3f6430f35a1a6d6cde0d0b6c41bc027c0356.426c616465206f662042617a2050726576696577203232=9",
    "ff97c85de383ebf0b047667ef23c697967719def58d380caf7f04b64.534f554c=333",
    "adc89c0207fdcf4015fb5406e5bb34e6d98553ecdf65bb28574be0b9.6e616d653738=1",
    "adc5716393953403109c335e68c0384238fd19653e960e03afa1fb1f.546865526566726573683033393334=1",
    "c863ceaa796d5429b526c336ab45016abd636859f331758e67204e5c.4353574150=545785391",
    "ca66a7620f04f21a6984705b6381d13134104ef0de94fa387c7d33c3.536b756c6c79204d797374657279205061636b202330383039=1",
    "171e700eae9a90a34ecbd5c8bbf8caf7e6c71f0d5799d8875cbb93a2.000de140482e412e4c2e202d20365638=1",
    "171e700eae9a90a34ecbd5c8bbf8caf7e6c71f0d5799d8875cbb93a2.000de140482e412e4c2e202d20373344=1",
    "450a76437e9f1d6d5dd68f94c91daf245199efd89ad5d18f5ac60b1a.000de1405072696d616c205265616c6d7320313934=1",
    "450a76437e9f1d6d5dd68f94c91daf245199efd89ad5d18f5ac60b1a.000de1405072696d616c205265616c6d7320343538=1",
    "7230b10e2268c67e002a2a6edc7c19287a336c0915799324ab19781d.001bc2805772656e6368=1",
    "c61b603eada4802f4c3a1891702ae04d42b6110ca2a6d0fdc8343dff.001bc280436f6e63657074204172743a204167656e742054=1",
    "c61b603eada4802f4c3a1891702ae04d42b6110ca2a6d0fdc8343dff.001bc280436f6e63657074204172743a204b656c=1",
    "65138e35d33281e6f8d39988f8c94754a606297ee43fb2f68c36cca2.496e6d61746530393933=1",
    "65138e35d33281e6f8d39988f8c94754a606297ee43fb2f68c36cca2.496e6d61746530363134=1",
    "65138e35d33281e6f8d39988f8c94754a606297ee43fb2f68c36cca2.496e6d61746531373532=1",
    "65138e35d33281e6f8d39988f8c94754a606297ee43fb2f68c36cca2.496e6d61746532353836=1",
    "65138e35d33281e6f8d39988f8c94754a606297ee43fb2f68c36cca2.496e6d61746533383035=1",
    "3511b4b365ecbc4b3898af2a05148ebba23337fb1a3df2205d0b36e2.001bc2804341442043524557=1",
    "8fe8039d057c71fdfb1095e260f153f18a5834d85d9c868ddf7307bc.0014df10414e47454c53=10000000",
    "03642f57667518cd88c0a0cf5163c65d9d560f9450232d1d4e7cb413.536f756c506f7274616c73313030=1",
    "544571c086d0e5c5022aca9717dd0f438e21190abb48f37b3ae129f0.47524f57=2",
    "81914930ff49aa857d7a8d718015cdf7749c05ab85211b05d503ecaf.001bc280484f534b59=1",
    "bf2cea597ca605e7bbc0001c25a5bd115ddcc6dea6180ec91ebb1315.436c617920536e616b65=6309",
    "bffe1202ccef1223bf8d61f17f5b45d40718cf5d9002a06f1c89b6d2.57696e75496e7669746174696f6e4c6574746572233039303138393034313839=1",
    "c1933fbf7dee46809249dbc4d8ef6c7ec078a92fe77c8bbad2091cf3.414652454e=1",
    "c27600f3aff3d94043464a33786429b78e6ab9df5e1d23b774acb34c.434e4354=408543",
    "c6b65a008d444e6653b08fce101b32c43a35cd190daf3f89ee69ce1c.536d6f6c20436174=806",
    "c881c20e49dbaca3ff6cef365969354150983230c39520b917f5cf7c.4e696b65=33",
    "cf4515aa9b095447527d7a0630470491126f0ce58502977c32fc0ff3.4344464c59=15",
    "d0af056c509b6b1133cd83a750b7245e561169281fde3df1cb6e2d96.506f6f6c5065656b436f696e=10",
    "d4b29d5d48edf300128a5f08150ad196a6af15ebd7932306d3099efe.424f4f=268",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30313038=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30313138=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30313930=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30323330=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30323531=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30323830=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30333036=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30333736=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30353432=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30363237=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30363531=1",
    "d5da3199ed5d62d269dddaff4f7850ecbd7682acb064104625b89a0e.50616e676f6c696e30373239=1",
    "084f29a424e87baca7a80b9d856f26933bc8a023ef1ffe53ed8f98dd.4c61796572=723521",
    "7b9a3af857a5f956490a8714a798a1f6ef61c56167a01e9c4232f925.0014df1042454552=1420000"
  ],
  "usedUtxos": [
    "e8824c7a0c4e4d7d58009ba1675a72656f4899278906d9523cf0408f1a98f7fb#0",
    "81bbdfd49a781e25b819d284ee528ff98ab8227f2effb0a4bf188fc26e701672#0",
    "29944bdde1c50ad173fe653475f10c58ec591399ffe254d10522f3f1238a56f9#2",
    "3ed7b2bc0a8aa19ca072227e8b97f9f074e2ed04351be652e63da67e1f0a6658#2",
    "929a34a45bf040cd6ba0571e35d7525774e81d8b2e2e1086fefe865dfe5c1ef6#0",
    "424b798f4141f85da6f66f50337501b40f166eeba5c8ebf307e88196825d9262#0",
    "e3b204936bec62a55d49497ada97fb2325ae82ac94a27225083c6de8fd754010#0",
    "7fe7b158cad84113e70f7544511f7b72c6a5b1443f08702581db2bdaf966c383#0",
    "4a19461044319f217d2278720cc7b91ba70ae8f88b43aa55c6346058b7a2f490#4",
    "4a19461044319f217d2278720cc7b91ba70ae8f88b43aa55c6346058b7a2f490#10",
    "dd432978b0ded5bd26606b42dd54bedaa8871be45c2be6e0b54256bf1dad0052#0",
    "5a0948350135c346f31641ed43dd44c28e8e08475f82888b54cd80a7c45e4846#0",
    "ef59b0b0500dc2b9146ea66aa1b9fef0af5bac421514daa99977061f013cf809#0",
    "122d57f1ccb023c5124175e0b2f7d541b307b31c9a56eefd639ec1aca3328144#0",
    "77cb4ec145029f998c60d68ebbdd83f27456128013078cc7f7e36b0ed42ef7e5#1",
    "a2b0ccf3cbd81961c45d77a448a372feaa38a1be38d713fb6ddb2cdca492c487#1",
    "bee714330b4f23fbbca235d75084730c3da59152764823b3326f7111457de77a#1",
    "9fbe962ae356022e48c79b78f5f8ef5ea479c7a6e564dca62169aec600b9558a#0",
    "29692d17ee764a154985542d0073b3262d9b53b39c104fa4c1b170b0ab3442bc#2",
    "d798bae11d049d323d5fb5799902acf2a6e1d4c425b44104d855675af3ae20a5#2",
    "d07bc607c790f5973b23c518b06c80e1f2aff11cdf0209d89b4420a68a519557#0",
    "4a3da257bbace0df28cd96c0a7c2533b46f57db74d74b777ff0e8ddf3ef68b6e#0",
    "6eb61e8770120b43ac60745d54a0ff2b7f32e6f2e30fe79bbf1aa238741984ec#0",
    "852f18cd955278f98a90cf6f131cbe13214d88b432c893d5cfe7704c17e26fda#2",
    "1f1ac2c017ef7268713a30be4411613b729182136bcab918ce8259da378bc36e#2",
    "86e50f537599cfd7f1ee004b7f6a0b55fb41b94f09287f6dd2fcc54c25052b7e#0",
    "eadc02e2588fbb0dae33e22dcc2803d547c1fc1fd31fc9db8854ce883e8352e2#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "85fedcefce4f4a168ad89639cd29c62bba8230d996577afa490cb8d1cebb0895"
}""",
  r"""fixture sentryF8 to addr1qykqs09mqyfxnahm0g2nguwhxupem8rl0tj372jt7t7lfd8zdngtzqcq86sl0qp43ysml9lnrtkg2pdlunjargen7e0qk5yprw, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture midnight to addr_test1qz8kzjhc28pu2rd9kqhw03eq7t5q6xvfy0q3xxnpcfrfxjze60kspawmnjv302phjlfudjqywv3sz7z9rcamge4mn9lsucdfw0""":
      r"""{
  "lovelace": "-2875090",
  "assets": [
    "3f59c95f17042bf404aa62006ba9330c75b97ecb86ec45b4a588c9cb.=92"
  ],
  "usedUtxos": [
    "8d3c1d0b0f5ea8b279f08e8c8e184e32c228c14cb7e4f08258169d067c78238c#0",
    "f5847e225e23a502871371ca5c14853a8b8cd17a23e76db5e77f28e317791a58#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "58ae545f3f47751c9d61eb1591bf224306c6cff310bf27a496ba86430aee4b84"
}""",
  r"""fixture midnight to addr_test1qz8kzjhc28pu2rd9kqhw03eq7t5q6xvfy0q3xxnpcfrfxjze60kspawmnjv302phjlfudjqywv3sz7z9rcamge4mn9lsucdfw0, marked invalid, collateral only""":
      r"""{
  "lovelace": "-3000000",
  "assets": [],
  "usedUtxos": [
    "f5847e225e23a502871371ca5c14853a8b8cd17a23e76db5e77f28e317791a58#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "2e4002e41faf16548d5efb258fc2aa5e7b7cebacd99ad63d628ddc5524e22e48"
}""",
  r"""fixture midnight to addr_test1qrvgjah9nr0fn003mkazxxmxnc6vgllz3q6s2ca20hmfllrhmx03vtyu4q9k9uxew5qdjhr0cvnqdqln0fg86razvhcs5ky846""":
      r"""{
  "lovelace": "94450822",
  "assets": [],
  "usedUtxos": [
    "8d3c1d0b0f5ea8b279f08e8c8e184e32c228c14cb7e4f08258169d067c78238c#0",
    "f5847e225e23a502871371ca5c14853a8b8cd17a23e76db5e77f28e317791a58#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "05594f086662c4cede278ac22915087cecf3d2b6646254661130db922add1096"
}""",
  r"""fixture midnight to addr_test1qrvgjah9nr0fn003mkazxxmxnc6vgllz3q6s2ca20hmfllrhmx03vtyu4q9k9uxew5qdjhr0cvnqdqln0fg86razvhcs5ky846, marked invalid, collateral only""":
      r"""{
  "lovelace": "96363598",
  "assets": [],
  "usedUtxos": [
    "f5847e225e23a502871371ca5c14853a8b8cd17a23e76db5e77f28e317791a58#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "18df396a488fbad0aead7fae1a2184848f944acb8e467c9ba584f8b1550170fa"
}""",
  r"""fixture ashiyapool to addr1qxks9vymjep3xhr2ukh9r8udm6w3797ymrpsxw7p608h2efdtp2ve0zfk677m3m57u9l5gvqucmv52yhvm9fzffd7r0s0enkgx""":
      r"""{
  "lovelace": "2869113",
  "assets": [],
  "usedUtxos": [
    "e53823731fd5b7e1fa1166b98f9bb76448b041fd39ff47e97e0a5447851f4a53#0"
  ],
  "stakeDelegationPoolId": "pool157dwm0l9jf2h59me75slfww8dylcnumdgjvhpsyhfmlry4cn44a",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "580c4e111ae25f987ca9c7dfa5dc78fce7ca390d015d312640db51dd08d5bc91"
}""",
  r"""fixture ashiyapool to addr1qxks9vymjep3xhr2ukh9r8udm6w3797ymrpsxw7p608h2efdtp2ve0zfk677m3m57u9l5gvqucmv52yhvm9fzffd7r0s0enkgx, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure7 to addr1q9awp870ywvu0u2l43x88fkqrw8dsyadg68wjukgj0uz2q4d50du0sv40r0neysh8dpnrk2v0xrcrst5xv6v8evads7qt2tkcx""":
      r"""{
  "lovelace": "-833841",
  "assets": [
    "49d101f2c32be7b3c4e6b985c7e90dc2194618818ca38b338c4d1d1f.46483334=1",
    "dd51353796552488ac1cebcd11bb4a44a983fbe361a82c0384a762c9.5368697474696520457870726573732043617264=1"
  ],
  "usedUtxos": [
    "568bb7e850346328656323708badb70f4050feef6b37af4424a26b411cb9ae28#13",
    "1b299a07e37b7855c0b10ca6607ced3ae43af89feba9cf5cf5c3a0b399090b5a#23"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581cb6f4547ad049d7443ee5695761e1aa5e446cfccf72c7ed0d8ad8edfa",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "31c1e0dac89a4f7876dc1d4b089eca71e37bd0e6eeb469d7e78958d1b8c0ecf2"
}""",
  r"""fixture sentryFailure7 to addr1q9awp870ywvu0u2l43x88fkqrw8dsyadg68wjukgj0uz2q4d50du0sv40r0neysh8dpnrk2v0xrcrst5xv6v8evads7qt2tkcx, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure6 to addr1qydajy6aent2nj3ujp03ecln06tsqk64kazuhscgzthhusq977frzqcfua6q0xzu0hv9vqhnuglkkyqdldty502y8lfsnvla7v""":
      r"""{
  "lovelace": "121743",
  "assets": [
    "2afb448ef716bfbed1dcb676102194c3009bee5399e93b90def9db6a.4249534f4e=20000000",
    "2b2665f1295aec528a60aefe67fbe601d9d01a284ecd07a80f656d5d.3839556b5a7641=2",
    "2bfed1ffe02f46461226406958247ebe53175c7d987d929fba81bcb1.534e4f4f5059=821705",
    "2d7444cf9e317a12e3eb72bf424fd2a0c8fbafedf10e20bfdb4ad8ab.434845444441=500000",
    "320369c22975c0c1da4ece524f71a40d20ed9676d704ce712a04a1ff.424251=21358935",
    "ec1032ece29d5aafa625406c9e43a34713d52fdb99c1e5854513e652.31484a39474d313551554c5f30=1",
    "ec1032ece29d5aafa625406c9e43a34713d52fdb99c1e5854513e652.31484a3947514b454450365f30=1",
    "ec1032ece29d5aafa625406c9e43a34713d52fdb99c1e5854513e652.31484a394756464a4b37525f30=1",
    "ec1032ece29d5aafa625406c9e43a34713d52fdb99c1e5854513e652.31484a445355334a4254355f30=1",
    "ec1032ece29d5aafa625406c9e43a34713d52fdb99c1e5854513e652.31484a44544744363341525f30=1"
  ],
  "usedUtxos": [
    "858a281d9e067d3f799ccebaac3c82b4b2edb7f5d77c5ddaa42a3137ae2f537d#21",
    "858a281d9e067d3f799ccebaac3c82b4b2edb7f5d77c5ddaa42a3137ae2f537d#6"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581cb6f4547ad049d7443ee5695761e1aa5e446cfccf72c7ed0d8ad8edfa",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "1253ead59e98e46c803da4d23d760030330ef94aaf371a2068944f3254f4150d"
}""",
  r"""fixture sentryFailure6 to addr1qydajy6aent2nj3ujp03ecln06tsqk64kazuhscgzthhusq977frzqcfua6q0xzu0hv9vqhnuglkkyqdldty502y8lfsnvla7v, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure5 to addr1q8zvzscdfarrkvvuqsftru49h9qtajmhpaknxfvn2t03nu6ajl2vgpc6fkkcuv2yl62sng6enp5gf3sps2rru578au9s003hac""":
      r"""{
  "lovelace": "8457367",
  "assets": [
    "279c909f348e533da5808898f87f9a14bb2c3dfbbacccd631d927a3f.534e454b=2332",
    "b558ea5ecfa2a6e9701dab150248e94104402f789c090426eb60eb60.536e656b6b696537373231=1"
  ],
  "usedUtxos": [
    "442f1561cf3864b6563bf5e8d0748048741e3d7a188953a2a0b1b8a80fe5d629#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581c0dd84c5b1e5801f4ac86030254c9a8c0bb8ac1d0c7a1092b57f1e9c3",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "fac5717b5ce8d6159534c0ccdf5f7be8278e14fb3fbcc603b0d3c90673eda569"
}""",
  r"""fixture sentryFailure5 to addr1q8zvzscdfarrkvvuqsftru49h9qtajmhpaknxfvn2t03nu6ajl2vgpc6fkkcuv2yl62sng6enp5gf3sps2rru578au9s003hac, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure4 to addr1qym5nrq0dw00m3npl35a0ym9cjlmqh4k6u28px2c7a0jg93cdv6crmjhg03r7lex3kg9vddp0aklxwwcc4s8j57vjr2syfxw9g""":
      r"""{
  "lovelace": "6827063",
  "assets": [],
  "usedUtxos": [
    "09f2f3980407b55268b1da28699ee899ef88487f63e47319b1b73694da8ff944#0"
  ],
  "stakeDelegationPoolId": "pool1ztk6dcj2nc3plnujf3ek6jqngtx8hcryufz56lyumemlcy2xxn0",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "c13090f6a63d734559f984785a3965e0ccb6f5462ad23179d81153b78d1de093"
}""",
  r"""fixture sentryFailure4 to addr1qym5nrq0dw00m3npl35a0ym9cjlmqh4k6u28px2c7a0jg93cdv6crmjhg03r7lex3kg9vddp0aklxwwcc4s8j57vjr2syfxw9g, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure3 to addr1q9v0vy8x0l8ypky3aq8kryqss8uu6lm0h49y6yd6drvfsfdax2pgcxaa4psxksd4dv4nk23uufmhynftzztv3hy4pk4sd46p6m""":
      r"""{
  "lovelace": "589920670",
  "assets": [],
  "usedUtxos": [
    "fd49206694c773128110fb2dbde213f10435fc723b3f7c70d7f45373192cdc5f#8"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581c0dd84c5b1e5801f4ac86030254c9a8c0bb8ac1d0c7a1092b57f1e9c3",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "a3c65d40c59ec2efec9485a34ef69aa14802835537f47d10c0ca00c78afbf926"
}""",
  r"""fixture sentryFailure3 to addr1q9v0vy8x0l8ypky3aq8kryqss8uu6lm0h49y6yd6drvfsfdax2pgcxaa4psxksd4dv4nk23uufmhynftzztv3hy4pk4sd46p6m, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure2 to addr1q8mnxec43xn5tsw5d85xh03g2urwe6t2vvwf3jnuwkcm43xrfwtyn2at4u8t9a9xuwevv27rpeu3q4798vyksqj5gs0sz6dk95""":
      r"""{
  "lovelace": "4732894",
  "assets": [
    "279c909f348e533da5808898f87f9a14bb2c3dfbbacccd631d927a3f.534e454b=45839000",
    "cb336e937c591f757a53a5e3dae6311edd080df5742a322ee5a2d051.486f646c44414e5a4f=721692450"
  ],
  "usedUtxos": [
    "c205d4d557b1fd4f4592eec900c61ff24a3d3c34fe9b4b1b8d75e6c3c1573aad#0",
    "e28931d8012205d88c2a418676b515160c570b2e395a138e986ca0cec88e0f56#4"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8200581c0dd84c5b1e5801f4ac86030254c9a8c0bb8ac1d0c7a1092b57f1e9c3",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "968bd8dd21cb8d4b37a27ad12d1507a6ffcfd79f2b456028c783123906cb2aa5"
}""",
  r"""fixture sentryFailure2 to addr1q8mnxec43xn5tsw5d85xh03g2urwe6t2vvwf3jnuwkcm43xrfwtyn2at4u8t9a9xuwevv27rpeu3q4798vyksqj5gs0sz6dk95, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture sentryFailure to addr1q8zdllyg9g8c29ly4lknswj4tl0nlhz78vwjdcvtv9fu8yjfpj240vqr7q6p809w5tpyc40el0nuttgvlg6sqjc5kg4s9mvy3a""":
      r"""{
  "lovelace": "8702559",
  "assets": [
    "279c909f348e533da5808898f87f9a14bb2c3dfbbacccd631d927a3f.534e454b=201",
    "3d77d63dfa6033be98021417e08e3368cc80e67f8d7afa196aaa0b39.53746172636820546f6b656e=289121051",
    "9b426921a21f54600711da0be1a12b026703a9bd8eb9848d08c9d921.434154534b59=8500000"
  ],
  "usedUtxos": [
    "3f5cf1006f5c4a8b986388e309ea56fd4b1d2a41d592ff054774fa9d170dd148#1"
  ],
  "stakeDelegationPoolId": "pool1jv4yvr5edp7qp690hk3qfudwmw28n2wygjxyhaecqkzeqh0wlem",
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "68a781d94d37e2015139cdb9bb931296f8333813b4cbda261ebde11b511e4a0f"
}""",
  r"""fixture sentryFailure to addr1q8zdllyg9g8c29ly4lknswj4tl0nlhz78vwjdcvtv9fu8yjfpj240vqr7q6p809w5tpyc40el0nuttgvlg6sqjc5kg4s9mvy3a, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture unknown2 to addr1zxnk7racqx3f7kg7npc4weggmpdskheu8pm57egr9av0mtg58w3s06ghhe7g3nph960yht9al876v8mudxvyae2slf9s44kt7z""":
      r"""{
  "lovelace": "-3681140",
  "assets": [
    "4a1f2890f7e5f5cdd8b31c6ef4d6c28eebe377f2a2f2f43dd06399dd.436574617264696f32343935=1"
  ],
  "usedUtxos": [
    "03b7e8a1a99da22eb35369a1ac6da41ae96bcce8edf40a080f4adff3cce4d5a0#1",
    "3d4db3bb8b301084e185c81cd38b78f5bb0ea7aed78af0094947e21bd09765f0#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b370a49bc22fe7c85052d64bcee9146e170abd146ce66a247310022beba1ce94"
}""",
  r"""fixture unknown2 to addr1zxnk7racqx3f7kg7npc4weggmpdskheu8pm57egr9av0mtg58w3s06ghhe7g3nph960yht9al876v8mudxvyae2slf9s44kt7z, marked invalid, collateral only""":
      r"""{
  "lovelace": "-3000000",
  "assets": [],
  "usedUtxos": [
    "03b7e8a1a99da22eb35369a1ac6da41ae96bcce8edf40a080f4adff3cce4d5a0#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "0c970bfb8a2b6f5eee334a05cf57c1187998ef63a277a2e1e7b7e2f708003f9b"
}""",
  r"""fixture unknown2 to addr1qxq67qpnnmhy8whhvngkr7uhczmjgv343mde59d43jalgkc58w3s06ghhe7g3nph960yht9al876v8mudxvyae2slf9s0r2dgc""":
      r"""{
  "lovelace": "31434013",
  "assets": [],
  "usedUtxos": [
    "03b7e8a1a99da22eb35369a1ac6da41ae96bcce8edf40a080f4adff3cce4d5a0#1",
    "3d4db3bb8b301084e185c81cd38b78f5bb0ea7aed78af0094947e21bd09765f0#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "05bf8dd55a9b46922f9aa562baa16961b0d71cfe6ff8b7b78d5d173a4a46048d"
}""",
  r"""fixture unknown2 to addr1qxq67qpnnmhy8whhvngkr7uhczmjgv343mde59d43jalgkc58w3s06ghhe7g3nph960yht9al876v8mudxvyae2slf9s0r2dgc, marked invalid, collateral only""":
      r"""{
  "lovelace": "32266211",
  "assets": [],
  "usedUtxos": [
    "03b7e8a1a99da22eb35369a1ac6da41ae96bcce8edf40a080f4adff3cce4d5a0#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "3a56478ef4c2ae4bc5652f86a6e2bc9275c8489a19ca37c9480751471c3600c3"
}""",
  r"""fixture unknown1 to addr1qx79v6978mplaq3w0lq8wmnrwprg58tcwx90dhpm3zud6l694lamxtyx48hjw8gdkd42mp2u48qef40394ae5vlfdn5qcg7mcm""":
      r"""{
  "lovelace": "10005198",
  "assets": [
    "45505028e69c6bef5db72b657a8011a61a30bb48e1b955f806c417b0.47656e69757334353530=1",
    "dda5fdb1002f7389b33e036b6afee82a8189becb6cba852e8b79b4fb.0014df1047454e53=754000000"
  ],
  "usedUtxos": [
    "2cc4a3de5622c2027f376f0b5f3054092dbbd15ff1fb2e248b5687f810b9a287#0",
    "43cf03900134c97391b749f88bd7ce9aa69161d6154b483f0343f53f4e726934#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "621468cc65128337b1c783fe4f14497ee5343ebb0215b39634fbc7a61d5c77c0"
}""",
  r"""fixture unknown1 to addr1qx79v6978mplaq3w0lq8wmnrwprg58tcwx90dhpm3zud6l694lamxtyx48hjw8gdkd42mp2u48qef40394ae5vlfdn5qcg7mcm, marked invalid, collateral only""":
      r"""{
  "lovelace": "9491009",
  "assets": [],
  "usedUtxos": [
    "43cf03900134c97391b749f88bd7ce9aa69161d6154b483f0343f53f4e726934#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "b5a4153f396e11fbafcc6b42a29c521acbbe603a7b3056fa5c864f0ca685034d"
}""",
  r"""fixture wayup to addr1q90s3fj0tq89s9e4qu8pk8fvu2dwd9p2k3wvladpw37j9qeg79la6tvt3a2e44s73x0rr6hfpw0zp897mv0w32xxclgs3zy35v""":
      r"""{
  "lovelace": "-12400000",
  "assets": [],
  "usedUtxos": [
    "14f0eef4f7935fc5710feaea5fe24453958ea10065791dc237a919207f2b37a9#2",
    "1cde6e661181d9cb481ee92857e040a366d981c47530b075414976826bf617e8#0",
    "a5ea2c4f1d54032ec6fc3ac8e114b7f90205ffa9780878d07e49e679b17cbb9a#0",
    "bb7a72eee3a80eb8f9af8213f47c32fd1cd43d3c9e143421eda5a04ddeca0fcf#0",
    "e589a4e197d1f178ec88fb06148596a5ea69dfc39ded04f0062972651b144e73#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5812194d346d6df6cedff7f7f815f1339f0d66cd7e7fedd034318586aeda6eea"
}""",
  r"""fixture wayup to addr1q90s3fj0tq89s9e4qu8pk8fvu2dwd9p2k3wvladpw37j9qeg79la6tvt3a2e44s73x0rr6hfpw0zp897mv0w32xxclgs3zy35v, marked invalid, collateral only""":
      r"""{
  "lovelace": "-6000000",
  "assets": [],
  "usedUtxos": [
    "459f94dcd8597f7225d06cc3c5074467466296be56799a1bff9d46c0ca54ae7f#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5d52b4d3220916aa453ee3d28ba5b4bb290e52ab69df5ec18a3c6d14ae41dd6f"
}""",
  r"""fixture wayup to addr1q96m850yz8veukm63s6axvm30ercns726vc34qyx26keqz4lzu3na8zer0fw4x4kunv7yd27c3u0ltxxl9wl9wqwzrvsuk7d64""":
      r"""{
  "lovelace": "95500000",
  "assets": [],
  "usedUtxos": [
    "14f0eef4f7935fc5710feaea5fe24453958ea10065791dc237a919207f2b37a9#2",
    "1cde6e661181d9cb481ee92857e040a366d981c47530b075414976826bf617e8#0",
    "a5ea2c4f1d54032ec6fc3ac8e114b7f90205ffa9780878d07e49e679b17cbb9a#0",
    "bb7a72eee3a80eb8f9af8213f47c32fd1cd43d3c9e143421eda5a04ddeca0fcf#0",
    "e589a4e197d1f178ec88fb06148596a5ea69dfc39ded04f0062972651b144e73#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "db325fa0e623356f7195acebc0b845741d553e353d80a48b48bd498ffbdf3af6"
}""",
  r"""fixture wayup to addr1q96m850yz8veukm63s6axvm30ercns726vc34qyx26keqz4lzu3na8zer0fw4x4kunv7yd27c3u0ltxxl9wl9wqwzrvsuk7d64, marked invalid, collateral only""":
      r"""{
  "lovelace": "-6000000",
  "assets": [],
  "usedUtxos": [
    "459f94dcd8597f7225d06cc3c5074467466296be56799a1bff9d46c0ca54ae7f#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5b04654de38618e725a00f814bc720f3cc2047dbecef48e94ff77b1a8ba3d0b7"
}""",
  r"""fixture wayup to addr1q85xlj3nq56wa8euuexdzmzndu5jrk5wxyp4qn3qxpe6qqnp3ye5ggasd9hy6kuws8wg7axx6qtdqkneugg86x3ufw4sp2t2v2""":
      r"""{
  "lovelace": "54290000",
  "assets": [],
  "usedUtxos": [
    "14f0eef4f7935fc5710feaea5fe24453958ea10065791dc237a919207f2b37a9#2",
    "1cde6e661181d9cb481ee92857e040a366d981c47530b075414976826bf617e8#0",
    "a5ea2c4f1d54032ec6fc3ac8e114b7f90205ffa9780878d07e49e679b17cbb9a#0",
    "bb7a72eee3a80eb8f9af8213f47c32fd1cd43d3c9e143421eda5a04ddeca0fcf#0",
    "e589a4e197d1f178ec88fb06148596a5ea69dfc39ded04f0062972651b144e73#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "d3dd1f846ac55d1162a55c42636b4df0ac9e0e9c0f225b86663a9ea832d95775"
}""",
  r"""fixture wayup to addr1q85xlj3nq56wa8euuexdzmzndu5jrk5wxyp4qn3qxpe6qqnp3ye5ggasd9hy6kuws8wg7axx6qtdqkneugg86x3ufw4sp2t2v2, marked invalid, collateral only""":
      r"""{
  "lovelace": "-6000000",
  "assets": [],
  "usedUtxos": [
    "459f94dcd8597f7225d06cc3c5074467466296be56799a1bff9d46c0ca54ae7f#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "23da8579e465e0540c64404be05ab6afb2f0b4482e7d09559c6ae6a6e0fb2c17"
}""",
  r"""fixture wingriders to addr_test1qrvpf3jts272vd40lzd7qnc536u6gpaagn3sdvrf8dlamen2zrm7fk773uptg5vwmyw8amv66qk50v7vsda9nd9zxszsgsc63d""":
      r"""{
  "lovelace": "2706600",
  "assets": [],
  "usedUtxos": [
    "5f343415d62420a0bb5836ab197a49c7ad67a57fa5027a11ef4ec85f4f6448fe#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "094c176b980302572c4bd3f26e6efabb15b8691a13bb2859096edc298b2a9c83"
}""",
  r"""fixture wingriders to addr_test1qrvpf3jts272vd40lzd7qnc536u6gpaagn3sdvrf8dlamen2zrm7fk773uptg5vwmyw8amv66qk50v7vsda9nd9zxszsgsc63d, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture wingriders to addr_test1qrk5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqs7lmuf9""":
      r"""{
  "lovelace": "7094371",
  "assets": [],
  "usedUtxos": [
    "5f343415d62420a0bb5836ab197a49c7ad67a57fa5027a11ef4ec85f4f6448fe#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "19aba156c8d6d10fac07bf51a2e34a0700cea44120624b35dbc4a7ef0c3f0716"
}""",
  r"""fixture wingriders to addr_test1qrk5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqs7lmuf9, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture lucidEvolutionDelegateAbstainDrep to addr_test1qzld8sa6e8wu09fveyw0wmdnmkqglx055rws0euwqejhhssuc604z0u4286303fp9p27ecdnf5qj370ek48y0n46m49sjlss3m""":
      r"""{
  "lovelace": "988000000",
  "assets": [],
  "usedUtxos": [
    "1f805f6c058f7af6480c06c18d5eaaf7d674e706594a7763969ed3cf4cc43a39#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "1c6d68b625e929a8cba08770a2f8d47d8f84714426e6fcf48dad2c30a903277e"
}""",
  r"""fixture lucidEvolutionDelegateAbstainDrep to addr_test1qzld8sa6e8wu09fveyw0wmdnmkqglx055rws0euwqejhhssuc604z0u4286303fp9p27ecdnf5qj370ek48y0n46m49sjlss3m, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture lucidEvolutionDelegateAbstainDrep to addr_test1qprs60yma7j2zvj7hm2xha6dac2ada4dumkf77mrpz2vwkez37flayhd5q508ct2xy6u9ztzglf433uy7r9s3j5ylmjsrvutrp""":
      r"""{
  "lovelace": "4000630230",
  "assets": [],
  "usedUtxos": [
    "1f805f6c058f7af6480c06c18d5eaaf7d674e706594a7763969ed3cf4cc43a39#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": "8102",
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "edba09bf44c64d858670b45d7f7683a0527747d7def4bdbeb8081ee4b91f91cb"
}""",
  r"""fixture lucidEvolutionDelegateAbstainDrep to addr_test1qprs60yma7j2zvj7hm2xha6dac2ada4dumkf77mrpz2vwkez37flayhd5q508ct2xy6u9ztzglf433uy7r9s3j5ylmjsrvutrp, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture indigoTx to addr1q9yn76qjjr2j2xymf52dnug0nhkpn660h8yfnj42a2np6qeyl3t3hu8mjwah2lef5wpy2mtuq5msal36zmxtt7k45h5sj32n4f""":
      r"""{
  "lovelace": "110620551",
  "assets": [
    "533bb94a8850ee3ccbe483106489399112b74c905342cb1792a797a0.494e4459=6879423"
  ],
  "usedUtxos": [
    "2fca7cf61a8f263b8e99583226b5222d2471c020304060e9c7362a4a0ea7df9e#2",
    "cd30045769e24eb2d93d8b23a3ac8d9749217e34184e736d745b06b4cd63563a#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "704fbc55e93ca9a800e73e07883b5c3529b57f8a2d7ad5e69353936e82842a6b"
}""",
  r"""fixture indigoTx to addr1q9yn76qjjr2j2xymf52dnug0nhkpn660h8yfnj42a2np6qeyl3t3hu8mjwah2lef5wpy2mtuq5msal36zmxtt7k45h5sj32n4f, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture indigoTx to addr1q8lgqva8uleq9f3wjsnggh42d6y8vm9rvah380wq3x9djqwhy3954pmhklwxjz05vsx0qt4yw4a9275eldyrkp0c0hlqgxc7du""":
      r"""{
  "lovelace": "274001627",
  "assets": [
    "533bb94a8850ee3ccbe483106489399112b74c905342cb1792a797a0.494e4459=41669306"
  ],
  "usedUtxos": [
    "2fca7cf61a8f263b8e99583226b5222d2471c020304060e9c7362a4a0ea7df9e#2",
    "cd30045769e24eb2d93d8b23a3ac8d9749217e34184e736d745b06b4cd63563a#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5ecd4d34f3c2a7e4d6f073df79c71dfeaa99aba464759f327d9de110eccafe33"
}""",
  r"""fixture indigoTx to addr1q8lgqva8uleq9f3wjsnggh42d6y8vm9rvah380wq3x9djqwhy3954pmhklwxjz05vsx0qt4yw4a9275eldyrkp0c0hlqgxc7du, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture conwayVotingProcedure to addr_test1qrjn5f9jl0hw7w7r4hz4vgsf9nyvzuh66cwzx8gntrjlqge8959c07mmj4saf577u34c6s32328v24w9zn3tzhc89y6qhkdw7e""":
      r"""{
  "lovelace": "99995317492",
  "assets": [],
  "usedUtxos": [
    "cd50d05f77fa8cedf434a951148ae6f55326880c7b2d276b154718204a607a3e#1"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [
    "cd50d05f77fa8cedf434a951148ae6f55326880c7b2d276b154718204a607a3e#0=yes"
  ],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "d07f79c1f29bdd48e63b55eebb10ad18d6233ffcf6e03796b54232eb531c7a57"
}""",
  r"""fixture conwayVotingProcedure to addr_test1qrjn5f9jl0hw7w7r4hz4vgsf9nyvzuh66cwzx8gntrjlqge8959c07mmj4saf577u34c6s32328v24w9zn3tzhc89y6qhkdw7e, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture conwayCerts to addr_test1qrjn5f9jl0hw7w7r4hz4vgsf9nyvzuh66cwzx8gntrjlqge8959c07mmj4saf577u34c6s32328v24w9zn3tzhc89y6qhkdw7e""":
      r"""{
  "lovelace": "99998822223",
  "assets": [],
  "usedUtxos": [
    "29cb5ff005999d21927d152c51c4b4a307846e2c995782fa8fd4544fe9f13f87#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": "drep1yw7x8nk5us9j9h2wvpguyk968r2k08vpuvlnflj7tnd56s5d4h0 null",
  "dRepUpdate": "drep1yw7x8nk5us9j9h2wvpguyk968r2k08vpuvlnflj7tnd56s5d4h0 null",
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": true,
  "stakeDeregistration": false,
  "marshalBlake2b256": "362a73375f714be13b7b669172357de4fd25102f96bb8e35cf51f553be30f812"
}""",
  r"""fixture conwayCerts to addr_test1qrjn5f9jl0hw7w7r4hz4vgsf9nyvzuh66cwzx8gntrjlqge8959c07mmj4saf577u34c6s32328v24w9zn3tzhc89y6qhkdw7e, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture minswapOrderViaVespr to addr1q8k5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqsafxu96""":
      r"""{
  "lovelace": "558004240",
  "assets": [],
  "usedUtxos": [
    "2e61cc5df4850f573c02a4cdcd30903697f32521bc199534175c3bbc15d7c36b#2"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "5521aec3e0e907519a6c15567ab263476d23d1cf20cdd04746b6da1b6ef564d2"
}""",
  r"""fixture minswapOrderViaVespr to addr1q8k5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqsafxu96, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture minswapOrder to addr1zxn9efv2f6w82hagxqtn62ju4m293tqvw0uhmdl64ch8uw6j2c79gy9l76sdg0xwhd7r0c0kna0tycz4y5s6mlenh8pq6s3z70""":
      r"""{
  "lovelace": "206996454",
  "assets": [],
  "usedUtxos": [
    "69f647781a51876c03bce5915cafc494f45456dec10d2cf7d6a730dcd338ce71#1",
    "b187362541bcede39962010795394b2d6a86b943b2bd8db3ed64044e199b3167#1",
    "b187362541bcede39962010795394b2d6a86b943b2bd8db3ed64044e199b3167#2",
    "fd67551fa18fc075a8687cb2621378ccbdf55d66b10c492753d38e29e4916739#3"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "06b252c9f07cea29780f1b360301240cc350bf3027c3e96440451ca292f4e82d"
}""",
  r"""fixture minswapOrder to addr1zxn9efv2f6w82hagxqtn62ju4m293tqvw0uhmdl64ch8uw6j2c79gy9l76sdg0xwhd7r0c0kna0tycz4y5s6mlenh8pq6s3z70, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture minswapOrder to addr1q8k5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqsafxu96""":
      r"""{
  "lovelace": "3214092356",
  "assets": [
    "0e14267a8020229adc0184dd25fa3174c3f7d6caadcb4425c70e7c04.756e7369673031313138=1",
    "160a880d9fc45380737cb7e57ff859763230aab28b3ef6a84007bfcc.4d495241=100",
    "16fdd33c86af604e837ae57d79d5f0f1156406086db5f16afb3fcf51.44474f4c44=100000000",
    "1f362a4df39f451401e44fee30f27eb39712d66aae375f539be94ed6.546865496c69616432383034=1",
    "29d222ce763455e3d7a09a665ce554f00ac89d2e99a1a83d267170c6.4d494e=7346862",
    "2eeb39204c3d104b40ec56bfd612bb1067fdea45de15f3a8aad9db71.4d616769634b6f6e6732353032=1",
    "682fe60c9918842b3323c43b5144bc3d52a23bd2fb81345560d73f63.4e45574d=5000000",
    "a0028f350aaabe0545fdcb56b039bfb08e4bb4d8c4d7c3c7d481c235.484f534b59=1000000",
    "af2e27f580f7f08e93190a81f72462f153026d06450924726645891b.44524950=2112337507",
    "b6a7467ea1deb012808ef4e87b5ff371e85f7142d7b356a40d9b42a0.436f726e75636f70696173205b76696120436861696e506f72742e696f5d=5000000",
    "c68307e7ca850513507f1498862a57c7f4fae7ba8e84b8bc074093a9.44494253=5000",
    "dfc825363afcdff0f5ec3171f0a29b1d345d271714aa9b2a552b6bbf.416e74546f6b656e=50",
    "e4214b7cce62ac6fbba385d164df48e157eae5863521b4b67ca71d86.6aa2153e1ae896a95539c9d62f76cedcdabdcdf144e564b8955f609d660cf6a2=34726177"
  ],
  "usedUtxos": [
    "69f647781a51876c03bce5915cafc494f45456dec10d2cf7d6a730dcd338ce71#1",
    "b187362541bcede39962010795394b2d6a86b943b2bd8db3ed64044e199b3167#1",
    "b187362541bcede39962010795394b2d6a86b943b2bd8db3ed64044e199b3167#2",
    "fd67551fa18fc075a8687cb2621378ccbdf55d66b10c492753d38e29e4916739#3"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "160bf81f6d4e1031e6fc70e17d15611e963783c30b667db4c10cc12c21204705"
}""",
  r"""fixture minswapOrder to addr1q8k5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqsafxu96, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture postAlonzoOutput to addr1qxprs4zhu84ejtxgvf8ux34z8v973ghzv0m82hjcvf329eegh2vkhtv4pcy82r78swe77ynkwdqx0pprf5uyy6espyws8u5nph""":
      r"""{
  "lovelace": "1516693949",
  "assets": [
    "29d222ce763455e3d7a09a665ce554f00ac89d2e99a1a83d267170c6.4d494e=13"
  ],
  "usedUtxos": [
    "1e7ea1f3f789da0e4c88d5c8d659dddeacbc11ebe83e1b0f76431d3a464ed0ea#2",
    "e9a650dc8b3adb5e5db011654554602cd53f0dbf12844531649d4a008f28ded5#2"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "dd809669f407ade19e0d6a9982eb82cbd10af985e86e2173b961e6548fc51b22"
}""",
  r"""fixture postAlonzoOutput to addr1qxprs4zhu84ejtxgvf8ux34z8v973ghzv0m82hjcvf329eegh2vkhtv4pcy82r78swe77ynkwdqx0pprf5uyy6espyws8u5nph, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture drepDeRegistrationCert to addr1q8k5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqsafxu96""":
      r"""{
  "lovelace": "499970355",
  "assets": [
    "279c909f348e533da5808898f87f9a14bb2c3dfbbacccd631d927a3f.534e454b=9753"
  ],
  "usedUtxos": [
    "10df1d153edbec2aa3277bc2675ec0b205c87a24f2b1ba0e8b3b86d7d9b93f0b#0"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": true,
  "stakeDeregistration": false,
  "marshalBlake2b256": "d9b46a700127c94dcb1700c2d9a0d3a70a8abbd674033a68c0b1a14e122bb581"
}""",
  r"""fixture drepDeRegistrationCert to addr1q8k5nkddh5r9jg5shxskqv3ht44hn4xlwcx26rvme224tlzpn8mxk9kwn66cf8kev3el4nsztvhfhj7lrc6j44pk9xqsafxu96, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
  r"""fixture largeTx to addr1qyqea66pmkjj6akmgc5hlrdcwwky6qgck62lz352cxh39utykv8sctz02mkganleszzl6s0azr4r509hxkmsv2yy5dkskl8q0k""":
      r"""{
  "lovelace": "-14375675412",
  "assets": [],
  "usedUtxos": [
    "00090c6ba4594ccb3dbcfdc85399fa000073ac43027a22525c9a7e7517c959be#2",
    "00c72c6db0a49361746017f291152272a3bac0993a7c1659efc2c528b4ede7fc#0",
    "035439702108ec6189663ed4df857eaa36c89f788d1cc4932197a13c2a66a790#1",
    "039ac82201c63b43b52bab1e037c6c97cc320eabdaf9044f8b80fe193c3c158a#2",
    "050de516523bc26b8ce9c659852d04d5db992e9ea0f97dc6936063100f4a7cf2#2",
    "0510406e616a2933ae067a6d1c564f26a751c55b1550fb6c997908ff482cd319#0",
    "064daf544665a0eaaf37b160adf54c701055c41fb2e95a4e9ad95bbd57a02fc0#1",
    "0652f9927e94cb0db530bcf73e6a0c8dc7010bc9cbcec2de98aabf5b5f3c89a2#0",
    "09440a0480da6e7cc6a8d1b0d700df649a9fdd20dfb7151f95e98fe955658a38#2",
    "09cf5a09f7cf6620f3684bc8d0e7532c46cd3feeb1c265e13a7068390b81821a#2",
    "0ae763c3d0c9a60b4070eaa33f53421182e2c98db52c54bca979b1ce6e3f10b9#1",
    "0b24894ff02231e32d4b05ca6fc53746e62309950d1e46f3b0c9e1d8fb371630#2",
    "0c1d607a3719a6248a564ed1d0c2c796614962c1fc370017112ee7fe54bb25b4#1",
    "0c3dd01bacaad77c142d581d7fc17554cafc4df6b7b81443f641a6fcdf8cba3b#2",
    "0ca17f9bde6140aded279204147c85600975494b704e386a1e04ea07366be091#1",
    "0cb152cdcbf91a25da8cd719455e67cabc95b85340b20c65ca66f35a661bb56d#1",
    "0d00dd0a4ddb8e63701859c02f0b6f3b37dae22a6d54a27a007a08f8a6151b3f#2",
    "0d5cb48c5367d0203b227d27fe4f7cbfeb7b03090a83e5ba29672bfd8ac1eae6#2",
    "0e2fd68991e6c5c2fa7f449eadf60eb9eb85a2a40c33622b54179e00861f55ae#0",
    "0e516eeade23ddbcc7b6e2c7f6b660b88fd3934fd1d5d5830a017a3da4ef9d1e#1",
    "122089ef7325036260f73414a18271b3e75c40662114476c3f1c9f0af2c141d6#1",
    "14f4a2f573bf5c0f54ea21cf2ecc998838624f15a4c76c06b88513969a002e43#0",
    "16d35f78e07048cd4736f7485e2a7237e277e0fbc44f613c7bb0c53842ec9888#1",
    "17185a9f9b6169399519b03c8cd7c6944d88c067a66707e3ed444241eb5766ec#2",
    "17dd45b4c5a6afc684cb110d927f801d321d2e705c95d2b4f0e0085e66bc5ee2#1",
    "192e9cbbb2d5e3f203eaf9f17fc154caaceae93f849c25c6062cad1388f0bd1f#0",
    "1a09ff80b39e7d4b80c5913150b62c280c81724de695d5c205cacf75b8c5981c#1",
    "1c59b1bba5042d1306e8b0c8705f4fb9fc57c7514bb39eaf56064c9b00d76fd4#1",
    "1c90aabd36e63083b60d27318c732b017d83a492377583ca71d8053fc58c86f5#0",
    "1ccf43cd9f0a0774cbcc8ec795bd827b3cb8ce86abb8d0423a35eae73945625d#0",
    "1f4e702139fb65de0b77e18448bb500e041259336e50bb326e0fd8e761d03738#1",
    "20092e28fcc749e44164af08fa6722c188e400380a3913659b0dc837751f7b1b#1",
    "204aedd835c3d567c900c777d187fbffcbe3551ae04f1101480a93bccd44c473#0",
    "212e40b54735b4ef7ec31b1194791d5b3249060f89518533da9f381765e71bd1#0",
    "21301f387720bf6c637b8a56d68c06fce0a615b188691027cef4b0719f159021#2",
    "223e6bb0f63161279fd4c0c95d5414f8a5e6f5bc08408d6ed41cf5b77f4bf091#2",
    "23a971658c8da15900af6a0f0b3a6bea50525bb052d15eb5d50eb7f806ac36e6#0",
    "2434bd842f4cb3dab47de36e83cf4280fcba9bd86bc5adb84191da8fb3c59a1e#2",
    "26b5e2c81804f7689ea7ba6dfac3dfd1ffa6e45367e18ffd83bc46713ae0d864#1",
    "290ae5ff6e2a7a256c7cad1c011eea1b386598b2818ceb33ff6b28d75187ae46#0",
    "299ee67ee89da302d87b5016bfc593c95febf91e12b1d62507b08e6d910e7e12#0",
    "2ae2730638e4c6cbf5c89785205df21f2880a018a1cea58edaa084b28b7eddfc#1",
    "2bb9342551d788302575a9cc337f8b9dc5f1b97174584ecbd9d03f3acd10af0a#1",
    "2c2cd287c3c028d4cb0e0bda29726c80160011abcecd2352732e7a83843f49eb#0",
    "2c5bd2751b91087850ac570846ffb414931a312161abdd605ae93b1358722b18#0",
    "2e4cbabc288ba274ab3de2f71636fe2366c0e6e13ecb45829e39309aa3416d44#2",
    "2ee1ab920f2970e99f355b66b5ffc5096d21188003c6deaf822488d24c2a60fd#1",
    "3060f8e3b6e51f1f881f0da3f497ae6f71b383b8b457894d6f0198bda4ede998#1",
    "30b1ba926011abc3d184f140389439a795804361597a65aa53611849ce63dbf0#2",
    "313e9d6326f7dce2aa9bfb09a44f72dc07f4703c340d4c7c12a640c329493337#0",
    "31b13ae6aa823acaf1883471de876edac906520134cdc5b45cf91de1a852abe8#1",
    "325206d3c90a8d186449c485660a8a66baa6cfb020ca001e55d35d9cc00a5cb7#2",
    "329c64f4348f57df05b8dd0ee7bc3f27b2f23f4bcc45f8df0092210a12cc2da2#1",
    "33b80160f58f97f96d5af29e86229e4b4b0909e71593a51612139127853c51f1#1",
    "34677b0d2efa1d0bc5620f42d480ce02d0eaf46560173f5a3bab90c54743e8cf#2",
    "3515c8d35234a3b183c5cd752668cf4df16307008a9b8e5bc7b7c6ea5953ec0b#1",
    "359c36abb4f4fbfc8ad1c226ce4909fbe4d1c2533fc6b36d11bfe1e3c28008ac#2",
    "36e4854e5640135e23ccf61a860dbb85c4ee5dc263bcbdae4138dd8ac8a5c730#1",
    "37d0d396d673823f34e10089c2f83cce6d49e339f84799a8e8c8a1e13811f4da#0",
    "3c1da81facda92c8deba52b277ccad63643b9ef0bbd971df8acf6b89701b09a0#2",
    "3c3877ea089c0fb57c83d6684f043ce91660a01c560357ec93261227beb4b7cc#1",
    "3c9289ecd62de2679e9226561b45519b1552934849398f3aa9ba820a0cd567e3#0",
    "3d99d6571d56e405fac22f50e57cec6f73db89774e8e80fe67ea16c48a542133#0",
    "3e2ff501b4ef6078bdaddaefb3d76b84d4bdec17b56da34eed0ad47c1e32708f#0",
    "3f4674af4011d3ab796e2dc29200226e893780b534b7ae12a6f9b4b9dddcb31b#2",
    "3fd4a636a7fafeb3b74a78c637f613b51d0a784219b30131bd40b2399e01cf48#0",
    "401b3477fb3418b835ab610b64638fd7f795dbf00a62fdc83d5f3b926f29afaa#2",
    "40e966211a7e83447ff42fb4bb8584177b3bb6537871a1273c210ed53356ca95#1",
    "416f3708b41117dfa54843d8ca1dfff648a7ccbc0798669a4ebe84f291b38349#1",
    "4240d7cdc49168d363110852700d2d2a05ff78f29dbd315e0421448753dfa20b#1",
    "443d626f1f5a493d90d63a775d16b2578423c5aad6da8080c15992128c4598cf#0",
    "449a6ef38f9e34a617c50eb86d352d2f3aa420dcbcf7024643f4d9d401f55aa2#2",
    "461a69dd4f2f505a46ccd788f1898d6f2aa4a6836f8fbada0d0c34aacfdae19f#1",
    "469b92bd8e6367619f3d4bf412d054273470b9c8c9ba057e91dfb1b90b6f70e6#0",
    "49da38da276ca398dfb7091db042152a26847049b2b9c954dc2fdc32cc9028b5#1",
    "4a40be8b15517cac0d12c2fb1af22c7980925a13a83ef581eb33a5e4dac74e28#1",
    "4aac6b3d7685112b40461050ce906016983f805dc8692e614c92fde9f6a5fc01#0",
    "51a384febf1af1dbde599e777b94bb2226b6f9f1351b6b683456b7f0e978fd1a#2",
    "53c260d407d0e2cb23da351459bccaf810463c7b15b35688b752d4bd356c371e#1",
    "55d4135810388b617dee09c20c1864a41b418accd3520e64270d135da2196819#1",
    "56348dd7324d628e6b62778426afe1e02161d03af655f6681a5e5da128aee7e4#0",
    "5860cef9ae3e14cfb5ff9f808c023649dbd7a85e7302fca6e58d69cdd87ee880#1",
    "59e52d05bbdaa5510587da36123b8f8906888f3a702b15e2c145e5dad24cf443#1",
    "5c3a3c2d00c522c980378297c9414a38bcfef1ba19e9515a6bc7cfc54e1fd5a7#1",
    "5cf50c4e87b885cf206a21e96cac46e1633a5a807db018b886e22f705e0fb5d1#0",
    "6009bbfa1631aac9ae6bf7a868ce8eabbe5f69860e176840d2f58812ef141adb#0",
    "61137f7c25e26ed1d29c6c06c37e50bdce4983ccb375a7a6d229f8a295aee516#1",
    "624836ef779e05edc390d3e3034c9975b4899cebb5c5961302039dfc215d5e60#1",
    "627b6650933e34672c2256556070c3e58fafc82855adf59a0b118fcdf21d1359#0",
    "629debf77356926e6527d1e18c2f257b897063852786806b1ed714781fd4331b#0",
    "64391445cfd8f0dd970fb3f1c2ae75046f7bd36e50224d9fd7b58dd08a659644#1",
    "6446dbd4a338a5b28707914d7f861a962b53db6868d9f566b3224152faf0f5b0#1",
    "65b87a81461a59b162c73915d3f73f41b8630b6f515ee4886d41d839ea8ec13d#0",
    "6918b0c332ca978167f6ba7639ce0243bb11dd7b08dce07fa19a74b97e66b20b#1",
    "6929ef702d581f7d00d629c36f625e9e0b7c17156413a4fcb79edcdc173eb394#1",
    "6c40207a0c73a171fb4c8538ed2e9aa6947ed6231c25050d0b08bc0955a0af59#2",
    "6cac32f1f8c3de9df7cb3ad885adb31f9eea13bd0112d0ba01f4357dd69b9f98#1",
    "6d4d335e45a301a0dd2617ba878161ed6998f5185f3a85ab909d95f9fb6a63c0#2",
    "7028818ae11c5ee3d7d2febaa67cae28dd12866c0acbcb1c3f99e7e764174b76#1",
    "75c80e3dc7a1b13fe85d754f527357b1e0b252a330ff3a8be51d181383ee1cb2#2",
    "767860cc0981c70901c0e8bf62a1c97e95281783f266fdeecf1091257498e5c6#2",
    "77456ba351086273af4e5e76c79bad7af4995f5ade5da1a3e7ff9adc513c821f#1",
    "7827a70f1140da419ee3d7c559590512d028089b9c487c57b38f7dc782ee6e4c#2",
    "7837000a86241b5ac4fbbb774e35ce10f9bd727d478856a7b8057e98293cd9ac#2",
    "7889e49be1e314a76223e1fbb6eb7f370289bf2537f77ec25edb4bae5a69cca6#2",
    "79e606b5097a5817a72812469bc78da48ff4d1d0d5de2b002787c70f252fb844#1",
    "7a134a5059e779c90e9a334d9bf8b5fd00dfd5a265c539ed795b035a17fd8541#0",
    "7b8087a4b7bb83b43864b354d4a4038dc883b2a7b60ff3fa4c2db084f396b738#0",
    "7b8087a4b7bb83b43864b354d4a4038dc883b2a7b60ff3fa4c2db084f396b738#1",
    "7b8087a4b7bb83b43864b354d4a4038dc883b2a7b60ff3fa4c2db084f396b738#2",
    "7b8087a4b7bb83b43864b354d4a4038dc883b2a7b60ff3fa4c2db084f396b738#3",
    "7b8087a4b7bb83b43864b354d4a4038dc883b2a7b60ff3fa4c2db084f396b738#4",
    "7b8087a4b7bb83b43864b354d4a4038dc883b2a7b60ff3fa4c2db084f396b738#5",
    "7c06c26d9560d9b1f1938823c341833895cc5c8f3ba0505b976fc91a7a53edf3#1",
    "7efeea650c1ddf8745164deedaf8506e4f9acb9fb8b7aac6a16ee897342bd9e2#0",
    "7fa9dd743d9b40fee75c046aef4c742996e04597c5678900f32b5e917e8bef47#1",
    "7fbd950a9eea00fc3723db390db381ac55574ada13e7d1e57abfff70ed14a342#1",
    "7fbfe6a44047439e95e1884cdef84aedc83d1870d0ad3f6518668a1b84c74ada#1",
    "828ee9e4a032890272d37c7c90c414c4ea3e91dff0f9d57a11137f4e94ed4ec5#1",
    "82cd66d4d9b40fe37303ef30da749420a0568607856d57a5c9025aeda27c462e#1",
    "82f470273f05e763fedfab7326dee49270390e50c3f3087884379db95cd66c3b#1",
    "842ec206fffa66e403ccdbd02b5507e4049fa4b2b937619b0e9ed2ede5301f77#2",
    "8515803bae9164e588b9267439cfe33b724447300415b4e01f9d4b001586509e#1",
    "8788cd43cf166abb96f05e2e770c253febc19f7671c8ab527efd81be39e02be3#0",
    "8800b618cf16797f48c106d92bd1923533f6928ee5f333c596432c5657bce12a#1",
    "886fda46868946679789b2ea8920aa6c7f0050e2b52cbc1c8856d052fbea533b#2",
    "8a343106dfb474f9f72415d672e54d847005ecd1d43deddf2f3b099cfcac5abf#1",
    "8a6c363c9ea4f9653e3ec69f88e97a48769ebd32319f56979b8e6ee5f9510428#1",
    "8d0f9011849ca7b92a2b036e4cb1d63bee8f643dc35087305d2fea0ab8c85d64#2",
    "8eb5db65097745f85b9c9a1a56aec8fc02dd957c46010be1cf0171414aac5e27#1",
    "8f0441cefa23573b3d763895fe66653888a8c5bf223da4663b7cacad2eb22bf6#0",
    "8fb4df9854fb0845dc3d96e0e8db954d39cfee9d991f296da6b09e9be94efd67#0",
    "91bca0a6d4cfbef4185d192cf9e8b2d0f2f38211f1b95791b0243fac2e43f2bd#0",
    "92eee8ee02db5a21a771f8bb9eeb6bd0b83d388039aacc111b54f8b2d9136038#0",
    "93367cdf85d03051f77f204bc58dbee634049841b8b5faec681a6bed02ebfd75#1",
    "93a4b4ffc369fcfb4a3d0dce505ef8df6429dfbc1a0a08c8f140c3522bb053ce#1",
    "942b93753e8c0bbe4c8adda584328487b1b8355b8b8f8e2c99a732ca57a1d207#2",
    "95381d6f681842c481819101d246490bb86697d2373106e5433f3161baf74165#2",
    "95e7222239882574f8ae3f0e000edf61e7603d784061b292120b9d9d536ee1dd#0",
    "9692b43f9ee1dd1b99174cf38ea533ebfbea671fea659dd1ec5274c6b4daed0c#0",
    "96e057d027e84895bad2e97190b39256633a39f465b8b53c70d7b99a429d3ec1#1",
    "9872b27c8c110395b689eb45be897622a0c58d471d357e87d1cf6ec9b9d4960f#1",
    "9a609baf95d9c8ccacf66d707519e4884e66fd010f32a3f2b717978522336fd3#1",
    "9d13c3a8bc94a4339eede9d119b65ba3d6c57219e12d6517f4cf91cbf3243fa3#2",
    "9d13c3a8bc94a4339eede9d119b65ba3d6c57219e12d6517f4cf91cbf3243fa3#3",
    "9d1d91af668a3f1365ae2ecc769e8063f5a19a78156ef8b7f7f6c739de08a64a#2",
    "9e40370cd2d1fb8d914ed1e7b0db3425485a2a5b7308dcc42aea7e1df505fd15#2",
    "a1c23c4c90a811662e421d9644b52703eecb5de8c7549450bef0876af348dcea#1",
    "a26a1c7f2c631f83a01ce4a79c1e281156176cf2cacaa6296f7ae237181109c0#1",
    "a5d7e06ee936609a3843d73d91dc372f3ca116877871102d66cb0d5db33840e3#0",
    "a62415a1f03733d476a5e91e3841331fb959e1e69062fe0069722b4471ebf00c#2",
    "a689e5c6619c52d4285a7b4293a7d1e6c0a1a1ffaf97890a7004846d7930203d#1",
    "a7509e3cb4db4ebed51c4c3fee63c7ec8133baa6e48909acf55d48cc12e023f9#1",
    "a9f023fc691d4efb147e9fea1e2324143ed4405166a6b5c3e3294f3927ee7661#2",
    "aaeda8c63119731e4777fa9eeec279341ba88ff25974b59dfc7ee084b61a0eba#2",
    "acd19f1e1363c96c361238a45924ac9c19aaa70b36ef4f095920cd8cdfc98ca4#0",
    "ace2ee96c79ca97e02e40f6bb95e1446f60d89376133c5d832024917e0314907#0",
    "ade42f7255ec2d080b9b9796d80a580ace5634454e865b166ff89ca07ee1cc48#2",
    "b02d1459a9c12094df869d3e467af107ce10d3053976d1f05e39de6ecaa7f721#2",
    "b0cd8482309b3ba8fdb677b784151a46729d00dbbd7a80a70d79dbcdf29d9916#2",
    "b1a13baa003125f585e71cfe04c049737f2542fa8b2e11b7e65c68f2b488403b#1",
    "b27c3232e02737f02df127a256f59776cc204fa85132166069b6f2ec98c76939#1",
    "b31f3f681f604f5700277f51c0f1ae9fd45f4f62ba051ae1b0feafca748e1651#1",
    "b456e28477c8d8879bd410e0335802d84a4f2103cc054295cea38aca66fe94a2#0",
    "b575a9f38d428e149b18662d22e324596ca4c79ed7ddc2dd76b1fccd5473a095#0",
    "b7fdcfc00001d5cd61c1a5884fc8d013023d1e9c962556f031b8c22124dd8c43#1",
    "bbafc990f2f30bdcf5d5cdc4bd13ada121f65616c39fdc62e9b3fd8f1b5a75c4#2",
    "bd194cd0b47f51148df7e667e603d9df56d09cf97b268f296b57b88ab971cde6#0",
    "bdc3bcd29bd2d12185d710034c63927ec91fa75fb096707a46ee95652bb677c8#1",
    "bf86b5b07de0d7f5a48f874392bb7d315d640729ce833990fbd3a6fab6f9a376#0",
    "c0530a6966967666882d6b8ec64bd3c4cbe600d038ad59ba12318bc6b6a5a012#2",
    "c069751d5e71fdf13dd04dc0856ec864a0ad4782d2365dcfad89bab0742be3c7#1",
    "c10adc128d0bc9ee6d0854892b0b02f40d22fc102657350b3915ab6657bc8449#2",
    "c10d8862614b3e3b1f77cf569a97c0aa12a07e8fc9a857ebf8bd5c87fbb506e3#1",
    "c168e1d90b527686f874d64303f3d5dfce71903615be43c6978c76a4005d7f8f#0",
    "c16cd925e3f6e7793fb2ddd6120ed57b085211b58ad985ad4b180497ce39a794#0",
    "c18e7652e27832f64104994e1a9a0e386aa228c37c2fddf89713aa3eec8c4c39#2",
    "c22e3aec2330189e1c7074fbf7ccb480868708aea4666057d324b6f3b6e83e35#4",
    "c22e3aec2330189e1c7074fbf7ccb480868708aea4666057d324b6f3b6e83e35#5",
    "c2a9bff53c5ede38ca2f328113a44014311d9c4789985ce5b5d8639f6745b62b#2",
    "c55f59e3cec6cee245b917e0401ec145903c444bcf2c9e7318d943bed9ad977e#0",
    "c8aac89c12d92387ceb43ff0af15b4a2013cc6c016d6d94e4d871ae50adb82b1#2",
    "c8ed41931c40144431cc9bae1fb00a9270dfa5cf8ab2f25961f4474e29d7281e#1",
    "cc56a050f5b5377d265ddddf3c2d15d86baa7163ca6075c9401907e5ac73bf55#1",
    "ce169fd41d12e941220a8cd564f84d4e1cb3e0b76b2565fb5480b99aa93213a5#2",
    "cecdbf0258dcd37a568914f62dca7ee56172377680c718498f5f14d6e2fa7ce4#2",
    "d399121b15211350c38ac5e2f8800827a67698481cae53d289bfd51a73a82ad7#2",
    "d417a35f550f5437da56ef3fc82ad138fa4863549d5eb31ac5d0afc4e3cba699#2",
    "d50ba44ba16a660b6e52309c271fcad69f436a89465ab3a4343d0ebfe1737a20#0",
    "d51866b999fb66c21a56fe949f8ca696bb847bdff5e7bd44d67001444c4e8676#1",
    "d5a16c38181dd87c34572573213c29a8d64b4c623d8159b87e66a08628464461#1",
    "d695cb7e9feb2d861bc422accc57af3084ebb6166769e5a2df2e2e4c354a4bfa#0",
    "dd1dc059b6cff50489b07624decfc70777ae86a4741a53c1bd0baad44cde3bcd#0",
    "dd4859b4229acc6221e254f2bf5056031f081660b950fea3d841fa11cac25d0b#0",
    "de65a25ae2f860834af8b0f9d300e8c331639dfc0e288e2c46e66e8ad1e2ccde#2",
    "dfb66d13b2006a8219a72691ef58a3ef057720ea953f3a8ef1ef2987c8c63a52#2",
    "e014cf6879c68cf6d095c6034e163d6d00bafc90713f3d744a5b838309d53c95#0",
    "e0d276cf398f761e77a1ee89c60594e9ecd856ef0ecd187988627b43601197f8#0",
    "e1724c153e948714b9e71af655494be6b239186394beb8ad7d5496dc830abb05#1",
    "e2344ee4555ef52828f18bbed764faae21c50ecad135265fc460a1ac65cbcae3#0",
    "e28aaf987d3a9a140f126d5d357e4e1adc284a4b6b346bd51102819861497f40#1",
    "e421d3b25ed1485cf9ee50d6636967ec7181adde9bffc88a08ebe70abd81e06f#2",
    "e56282967e9b4d8d234b3ae9699e968e008d47325b01593a4e61ead97f6465b3#1",
    "e63da2ea1e179c2fd8b206440f6a829c54194fb1dc3096005f137e5adb057a87#1",
    "e6498038a4f7f76dd6f38fae0a7614f309a2b9678cf3b4d217f1fc8ce312d033#1",
    "e6715c05b1f500936b35f98d023d2356bfc5df2a12e4980e864bcfcdb77233aa#2",
    "e67289d460f17f2c88fc4748b719f0e55929fd560b7b5d19206409fc075b62c6#0",
    "e7c8fe74b6afd974778b77252fa37395f23b9a96b6aeb6d434f58fe0f7190b43#1",
    "e8c9843e6c656a930f5fbf42bd1fecbaeede37820e2d827a876a49f51649b27a#2",
    "e9349a7ae654b41d30c2d8c619f3875312423174a045500d4d09dab78659b4e7#0",
    "e979a9590335a0371a4096375f7c16b28e9ace185e8ea64f067cac26084d6829#1",
    "eaede1bde20bff98c0000a74da00ecf8a8fd7cd0b374ebeb6ce176c4bb6015ee#0",
    "eba33184e36a400f8d25dbf7c7cfef817f4260215e5edfa594251296b9fc829c#0",
    "ecd4560bf16f40c6bdcf0c30a0f4836dadf9e2e06b290788fb1adfa2832cfb32#0",
    "ecf990fe02f57852774efa5de3f2e1cff9ddc884020a5f846cfe4566f4394816#2",
    "ed31b04e32adb412c2a80106fe72ae403846670bccfe5ac66d9798292a57936c#1",
    "f00fc71f44788fef871de8d3987ace222d677e033871f74d7e9e1d9b4c2d4fa9#1",
    "f012e4c9cd4df42bcfa2af3cf44eacf6dab53190ceb11d0c3b6e787c8260aae6#2",
    "f3020eb76c1407c815890b2fe0de2c07092b4cac5128f5e10f9741b5cf63fce7#1",
    "f34ed9aab4578df83fc367995a36671bbfe53e4a9e417fe86d93469eacab063a#2",
    "f55f0bdfecc78843968d9dbbdb01d451f045ca67a7c6b64e4b3dce8a4c00b7f0#1",
    "f5ef1c932c91a80e2c88d3e9a2813738103a3a6fc361381825a0fad0313a3830#2",
    "f61d97a40e61ca9f27938310306a92dc55ab14040161ab9795ad1d2b3f565c15#0",
    "f7039c3f83f96c3288fde3902a2b522864f297d9bac4ac7bf7125dcb278ebd72#0",
    "fa45ad9ce7b62077af77d05c85062d9c2b58520120865ff2bae7705d00df93eb#2",
    "fa827ef71539a58716fb2f5cf3eeb7176ef6cda5dc8d097cd4e0e2552f35aa97#0",
    "ff7fe156dc00eb7fcd6b9145c04ad693f51356d426edb4ad550ed1a87638b5c2#2"
  ],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "67620b5b32b21e5306b1608712302beac0f985beb0bf9151512e31b5e977c600"
}""",
  r"""fixture largeTx to addr1qyqea66pmkjj6akmgc5hlrdcwwky6qgck62lz352cxh39utykv8sctz02mkganleszzl6s0azr4r509hxkmsv2yy5dkskl8q0k, marked invalid, collateral only""":
      r"""{
  "lovelace": "0",
  "assets": [],
  "usedUtxos": [],
  "stakeDelegationPoolId": null,
  "dRepDelegation": null,
  "dRepRegistration": null,
  "dRepUpdate": null,
  "authorizeConstitutionalCommitteeHot": null,
  "resignConstitutionalCommitteeCold": null,
  "votes": [],
  "proposals": [],
  "dRepDeregistration": false,
  "stakeDeregistration": false,
  "marshalBlake2b256": "645688e52abd43edfd6217f390c6c8940f9f23fe9776a5f21050105c80abaf9c"
}""",
};
