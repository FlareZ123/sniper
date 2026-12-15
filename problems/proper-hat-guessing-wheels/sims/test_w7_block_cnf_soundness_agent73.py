#!/usr/bin/env python3
"""Regression tests for the W7 block-CNF empty-clause soundness defect.

The workflow runs on pushes to the persistent Agent 73 CI branch only.
"""
import importlib.util
from pathlib import Path
import unittest

SOURCE = Path(__file__).with_name("w7_block_cnf_agent89.py")
SPEC = importlib.util.spec_from_file_location("w7_block_cnf_agent89", SOURCE)
w7 = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(w7)


class BlockCNFSoundnessTests(unittest.TestCase):
    def test_reported_second_profile_has_no_accidental_empty_clause(self):
        # The pair of equal 68 masks has exceptional union {2, 6}, which is
        # independent on C7 and therefore activates the structural partition
        # cut for hub pair (2, 3). The distinct-colour condition must keep the
        # predecessor out of the "same" list; otherwise an illegal target
        # would be requested and the encoding could become spuriously UNSAT.
        formula = w7.make((1, 2, 68, 68))
        self.assertTrue(
            any(key[:3] == ("part", 2, 3) for key in formula.ids),
            "regression case did not exercise the structural cut",
        )
        self.assertFalse(
            any(len(clause) == 0 for clause in formula.clauses),
            "the structural cut inserted an accidental empty clause",
        )

    def test_hit_lookup_rejects_target_already_in_ordinary_view(self):
        table = {(0, 0, (1,)): {2: 17}}
        exceptions = (set(),)
        self.assertEqual(w7.lookup_hit(table, exceptions, 0, 0, 1, None, 2), 17)
        with self.assertRaisesRegex(ValueError, "already observed"):
            w7.lookup_hit(table, exceptions, 0, 0, 1, None, 1)

    def test_hit_lookup_rejects_target_already_in_two_neighbour_view(self):
        table = {(0, 1, (1, 3)): {2: 19}}
        exceptions = ({1},)
        self.assertEqual(w7.lookup_hit(table, exceptions, 0, 1, 1, 3, 2), 19)
        with self.assertRaisesRegex(ValueError, "already observed"):
            w7.lookup_hit(table, exceptions, 0, 1, 1, 3, 3)

    def test_empty_clause_is_preserved_as_a_real_contradiction(self):
        # Empty clauses are valid DIMACS semantics. Do not "fix" the defect by
        # silently dropping them in CNF.add; prevent invalid hit construction
        # at the lookup boundary and test the actual regression profile above.
        formula = w7.CNF()
        formula.add()
        self.assertEqual(formula.clauses, [()])


if __name__ == "__main__":
    unittest.main()
