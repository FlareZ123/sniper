#!/usr/bin/env python3
"""Replay the exact standard-library certificate in bv10_cartan_agent34.py."""
import runpy
import unittest
from pathlib import Path

SCRIPT = Path(__file__).with_name("bv10_cartan_agent34.py")
CERT = runpy.run_path(str(SCRIPT), run_name="bv10_certificate_replay")


class TestBV10CartanCertificate(unittest.TestCase):
    def test_combinatorial_dimensions(self):
        self.assertEqual(len(CERT["P"]), 36)
        self.assertEqual(len(CERT["T"]), 84)
        self.assertEqual(len(CERT["Q"]), 126)

    def test_four_nonzero_parameters(self):
        CERT["branch_four"]()

    def test_three_nonzero_parameters(self):
        CERT["branch_three"]()

    def test_two_nonzero_parameters(self):
        CERT["branch_two"]()


if __name__ == "__main__":
    unittest.main(verbosity=2)
