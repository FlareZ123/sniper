"""Regression test for the exact C(19,4) fan-balanced candidate.

This checks the encoded triangulations and the incidence obstruction only.
It intentionally does not assert or infer a flip distance.
"""
import contextlib
import io
import json
import runpy
import unittest
from pathlib import Path


class C19FanBalancedTest(unittest.TestCase):
    def test_exact_pair_and_fan_obstruction(self):
        checker = Path(__file__).resolve().parents[1] / "problems" / "cyclic-c10-4-flip-diameter" / "sims" / "verify_c19_fanbalanced_agent50.py"
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            runpy.run_path(str(checker), run_name="__main__")
        result = json.loads(output.getvalue())
        self.assertEqual(result["triangulations"], 2)
        self.assertEqual(result["faces_per_triangulation"], 105)
        self.assertEqual(result["shared_faces"], 0)
        self.assertEqual(result["incidence_sum"], 630)
        self.assertEqual(result["maximum_incidence"], 34)
        self.assertEqual(result["best_fan_route_length"], 176)
        self.assertEqual(result["flip_distance"], "unknown")
        self.assertGreaterEqual(sum(x == 34 for x in result["combined_incidence"]), 3)


if __name__ == "__main__":
    unittest.main()
