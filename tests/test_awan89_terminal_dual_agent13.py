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

def det(a, b):
    return a[0] * b[1] - a[1] * b[0]

class ShortScaleTerminalRegression(unittest.TestCase):
    def test_candidate_rectangle_and_dual_residuals(self):
        candidates = list(awan89_dual.candidate_pairs())
        self.assertEqual(len(candidates), 474)
        self.assertTrue(all(M > 11 for M, _, _ in candidates))
        self.assertEqual(awan89_dual.residuals(), EXPECTED_RESIDUALS)

    def test_unimodular_parent_reconstruction(self):
        for _, p, q in awan89_dual.candidate_pairs():
            for terminal in (p, q):
                parents = awan89_dual.signedparents(terminal)
                self.assertEqual(
                    (parents[0][0] + parents[1][0], parents[0][1] + parents[1][1]),
                    terminal,
                )
                self.assertEqual(abs(det(parents[0], parents[1])), 1)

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
        fans = {P for P, _ in supports}
        self.assertEqual(len(fans), 28)
        self.assertLessEqual(max(len(ss) for _, ss in supports), 5)
        for P in fans:
            M = len(P)
            triangles = [
                (a, b, (a[0] + b[0], a[1] + b[1]))
                for i, a in enumerate(P)
                for b in P[i + 1:]
                if abs(det(a, b)) == 1 and (a[0] + b[0], a[1] + b[1]) in P
            ]
            self.assertEqual(len(triangles), M - 2)
            degrees = [
                sum(len(set(t) & set(other)) == 2 for other in triangles if other != t)
                for t in triangles
            ]
            self.assertLessEqual(max(degrees, default=0), 2)

    def test_every_support_has_a_positive_zero_sum_row_realization(self):
        supports = set()
        for _, p, q in EXPECTED_RESIDUALS:
            supports.update(awan89_small.fan_supports(p, q))
        for P, ss in supports:
            boundaries = [((1, 0), (0, 1))]
            boundaries.extend(
                ((-a[1], a[0]), (-b[1], b[0]))
                for a, b in zip(P, P[1:])
            )
            boundaries.extend(
                ((-a[0], -a[1]), (-b[0], -b[1]))
                for a, b in boundaries
            )
            vectors = [g for j in ss for g in boundaries[j]]
            # A finite set in R^2 admits a strictly positive zero-sum
            # dependence iff it is not contained in any closed half-plane
            # through 0. A supporting line can be rotated to contain one
            # of the finitely many vectors, so it suffices to test each.
            contained = any(
                all(det(g0, g) >= 0 for g in vectors)
                or all(det(g0, g) <= 0 for g in vectors)
                for g0 in vectors
            )
            self.assertFalse(contained, (P, ss))

if __name__ == "__main__":
    unittest.main()
