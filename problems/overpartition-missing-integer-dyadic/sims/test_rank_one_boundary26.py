#!/usr/bin/env python3
"""Regression tests for the exact h=21 rank-one Jacobi boundary certificate."""
import importlib.util
from pathlib import Path
import unittest

HERE = Path(__file__).resolve().parent
SPEC = importlib.util.spec_from_file_location(
    "rank_one_boundary26", HERE / "rank_one_boundary26.py"
)
CERT = importlib.util.module_from_spec(SPEC)
assert SPEC.loader is not None
SPEC.loader.exec_module(CERT)


class RankOneBoundary26Tests(unittest.TestCase):
    def test_equal_coarse_data_do_not_determine_jacobi_bit(self):
        left = CERT.certificate(171151, 31, 5521, 47)
        right = CERT.certificate(170743, 1511, 113, 149)

        coarse = lambda x: (
            x["h"], x["chi"], x["K_mod4"], x["a_p"], x["a_q"],
            x["P"], x["Omega_P_mod2"],
        )
        self.assertEqual(coarse(left), coarse(right))
        self.assertEqual((left["J"], right["J"]), (1, -1))
        self.assertEqual((left["B_mod2"], right["B_mod2"]), (1, 0))
        self.assertNotEqual(left["Z_plus_B_mod2"], right["Z_plus_B_mod2"])

    def test_norm_certificates_are_primitive_and_unique(self):
        self.assertEqual(CERT.primitive_norm_solutions(171151, 21), [(47, 7)])
        self.assertEqual(CERT.primitive_norm_solutions(170743, 21), [(149, 7)])
        self.assertEqual(47**2 + 171151 * 7**2, 2**23)
        self.assertEqual(149**2 + 170743 * 7**2, 2**23)

    def test_semiprime_shell_census_has_the_recorded_mixed_groups(self):
        rows, mixed = CERT.exhaustive_h21_semiprime_shell()
        self.assertEqual(rows, 30)
        self.assertEqual(len(mixed), 3)
        self.assertEqual(mixed[(-1, 1, 0, 0, 7, 1)].total(), 6)
        self.assertEqual(mixed[(1, 0, 0, 0, 7, 1)].total(), 9)
        self.assertEqual(mixed[(-1, 3, 0, 0, 7, 1)].total(), 4)
        self.assertEqual(
            mixed[(-1, 1, 0, 0, 7, 1)][1], 5
        )
        self.assertEqual(
            mixed[(-1, 1, 0, 0, 7, 1)][-1], 1
        )

    def test_jacobi_factorization_and_quadratic_reciprocity(self):
        self.assertEqual(CERT.jacobi(171151, 7), 1)
        self.assertEqual(CERT.jacobi(170743, 7), -1)
        self.assertEqual(CERT.legendre(7, 31) * CERT.legendre(7, 5521), -1)
        self.assertEqual(CERT.legendre(7, 1511) * CERT.legendre(7, 113), 1)


if __name__ == "__main__":
    unittest.main(verbosity=2)
