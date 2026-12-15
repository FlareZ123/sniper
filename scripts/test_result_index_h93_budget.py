#!/usr/bin/env python3
"""Regression checks for the compact result index and H93 quota correction."""
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]


class ResultIndexH93BudgetTests(unittest.TestCase):
    def test_root_result_index_is_navigation_only(self):
        text = (ROOT / "results/README.md").read_text(encoding="utf-8")
        self.assertIn("DO NOT add math anywhere in this README", text)
        self.assertIn("[Browse result records](records/)", text)
        self.assertNotIn("H93", text)
        self.assertNotIn("Rank-seven pattern-fibre", text)

    def test_h93_dossier_uses_correct_exact_quota(self):
        text = (ROOT / "problems/irdcs-three-hit/README.md").read_text(encoding="utf-8")
        self.assertIn("exactly **100**, not 101", text)
        self.assertIn("floor-length sum is 1492", text)
        self.assertIn("baseline of 1900", text)
        self.assertIn("quota 101 is withdrawn", text)

    def test_h93_supporting_derivation_matches_dossier(self):
        text = (ROOT / "problems/irdcs-three-hit/im-results/h93-start-layer-reduction.md").read_text(encoding="utf-8")
        self.assertIn("=\\boxed{100}", text)
        self.assertIn("floor sum is $28(8)+35(7)+48(6)+67(5)+100(4)=1492$", text)
        self.assertIn("The earlier quota 101 is withdrawn", text)


if __name__ == "__main__":
    unittest.main()
