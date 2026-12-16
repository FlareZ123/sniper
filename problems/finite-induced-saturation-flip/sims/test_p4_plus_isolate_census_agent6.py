#!/usr/bin/env python3
"""Exact labeled census regression for H = P4 disjoint-union K1 (n <= 7)."""

from pathlib import Path
import subprocess
import tempfile
import unittest


SOURCE = Path(__file__).with_name("p4_plus_isolate_census_agent6.cpp")
EXPECTED = {
    5: "n=5 graphs=1024 H_free=964 induced_saturated=0",
    6: "n=6 graphs=32768 H_free=25376 induced_saturated=0",
    7: "n=7 graphs=2097152 H_free=1112480 induced_saturated=0",
}


class P4PlusIsolateCensusTest(unittest.TestCase):
    def test_exact_labeled_census(self):
        with tempfile.TemporaryDirectory() as tmp:
            binary = Path(tmp) / "census"
            subprocess.run(
                [
                    "g++", "-O3", "-std=c++17", "-Wall", "-Wextra", "-Werror",
                    str(SOURCE), "-o", str(binary),
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            for n, expected in EXPECTED.items():
                with self.subTest(n=n):
                    result = subprocess.run(
                        [str(binary), str(n)],
                        check=True,
                        capture_output=True,
                        text=True,
                    )
                    self.assertEqual(result.stdout.strip(), expected)


if __name__ == "__main__":
    unittest.main()
