import sys
import unittest
from pathlib import Path

SIMS = Path(__file__).resolve().parents[1] / "problems" / "awan-sumset-popularity" / "sims"
sys.path.insert(0, str(SIMS))

import awan89_dual
import awan89_small

EXPECTED_RESIDUALS = [
    (12, (1, 5), (-5, 1)),
    (12, (1, 5), (-5, 4)),
    (12, (1, 5), (6, 1)),
    (12, (1, 5), (-7, 3)),
    (12, (1, 5), (-7, 4)),
    (12, (1, 5), (9, 4)),
    (12, (3, 7), (-5, 1)),
    (12, (3, 7), (6, 1)),
    (12, (4, 5), (-5, 1)),
    (12, (4, 5), (-5, 4)),
    (12, (4, 5), (6, 1)),
    (12, (4, 5), (9, 4)),
    (12, (4, 7), (-5, 1)),
    (12, (4, 7), (6, 1)),
]

class ShortScaleTerminalRegression(unittest.TestCase):
    def test_candidate_rectangle_and_dual_residuals(self):
        candidates = list(awan89_dual.candidate_pairs())
        self.assertEqual(len(candidates), 474)
        self.assertTrue(all(M > 11 for M, _, _ in candidates))
        residuals = awan89_dual.residuals()
        self.assertEqual(residuals, EXPECTED_RESIDUALS)

    def test_unimodular_parent_reconstruction(self):
        for _, p, q in awan89_dual.candidate_pairs():
            for terminal in (p, q):
                parents = awan89_dual.signedparents(terminal)
                self.assertEqual(
                    (parents[0][0] + parents[1][0], parents[0][1] + parents[1][1]),
                    terminal,
                )
                det = parents[0][0] * parents[1][1] - parents[0][1] * parents[1][0]
                self.assertEqual(abs(det), 1)

    def test_every_nonresidual_pair_has_exact_dual(self):
        residual_set = set(EXPECTED_RESIDUALS)
        for M, p, q in awan89_dual.candidate_pairs():
            if (M, p, q) not in residual_set:
                self.assertIsNotNone(awan89_dual.dual(p, q))

    def test_residual_fan_support_census(self):
        supports = set()
        for _, p, q in EXPECTED_RESIDUALS:
            supports.update(awan89_small.fan_supports(p, q))
        self.assertEqual(len(supports), 4368)
        self.assertEqual(len({P for P, _ in supports}), 28)
        self.assertLessEqual(max(len(ss) for _, ss in supports), 5)

if __name__ == "__main__":
    unittest.main()
