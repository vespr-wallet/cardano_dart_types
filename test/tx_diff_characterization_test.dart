import "package:test/test.dart";

import "goldens/tx_diff_goldens.dart";
import "test_utils/tx_diff_cases.dart";

/// Pins `CardanoTransaction.diff` as it was before it was built on TxEffects: each case's TxDiff, or the exception it
/// throws, has to match the goldens recorded from the old implementation exactly.
void main() {
  final cases = txDiffCases();

  test("every case has a golden and every golden a case", () {
    expect(cases.map((e) => e.name).toList(), txDiffGoldens.keys.toList());
  });

  for (final c in cases) {
    test(c.name, () => expect(c.describe(), txDiffGoldens[c.name]));
  }
}
