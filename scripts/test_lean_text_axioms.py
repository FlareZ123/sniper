#!/usr/bin/env python3
"""Regression: run 49464007908 rejected two axiom-free Lean reports."""
import contextlib
import io
from pathlib import Path
import tempfile
import unittest

from check_lean_text_axioms import MAX_BYTES, check_reports, main

STANDARD = ["propext", "Classical.choice", "Quot.sound"]
SIX = ["NBCapHighcut20to22Agent57." + x for x in (
    "nontrueEdgeAndStarConstants", "chordReserveConstants", "orderTwentyMargins",
    "orderTwentyOneMargins", "orderTwentyTwoMargins", "exceptionalTemplateScalarBounds")]
TWO = ["rootFreeRemainderContradiction", "rootedRemainderContradiction"]
SIX_LOG = "".join(f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]\n"
                  for name in SIX).encode()
TWO_LOG = "".join(f"'{name}' does not depend on any axioms\n" for name in TWO).encode()


class TextReports(unittest.TestCase):
    def test_exact_observed_reports(self):
        rows = check_reports(SIX_LOG, SIX, STANDARD)
        self.assertEqual([r["axioms"] for r in rows], [STANDARD] * 6)
        rows = check_reports(TWO_LOG, TWO, STANDARD)
        self.assertEqual([r["axioms"] for r in rows], [[], []])
        self.assertEqual(check_reports(SIX_LOG + TWO_LOG, SIX + TWO, STANDARD)[-1]["axioms"], [])

    def test_missing_duplicate_unexpected_and_nonreport_fail(self):
        first = TWO_LOG.splitlines(keepends=True)[0]
        for raw in (first, TWO_LOG + first, TWO_LOG + b"warning: sorry\n",
                    TWO_LOG + b"'other' does not depend on any axioms\n",
                    TWO_LOG.replace(b"rootedRemainderContradiction", b"wrong")):
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                check_reports(raw, TWO, STANDARD)

    def test_malformed_axiom_lists_fail(self):
        for body in (b"", b"propext,", b"propext, propext", b"not an axiom"):
            raw = b"'A' depends on axioms: [" + body + b"]\n"
            with self.subTest(body=body), self.assertRaises(ValueError):
                check_reports(raw, ["A"], STANDARD)

    def test_outside_allowlist_never_passes(self):
        raw = b"'A' depends on axioms: [propext, sorryAx, A._native.native_decide.ax_1_1]\n"
        row = check_reports(raw, ["A"], STANDARD)[0]
        self.assertEqual(row["outside_allowlist"], ["A._native.native_decide.ax_1_1", "sorryAx"])
        self.assertEqual(check_reports(SIX_LOG, SIX, [])[0]["outside_allowlist"], sorted(STANDARD))

    def test_invalid_selection_and_transport(self):
        for names in ([], TWO + TWO, ["bad name"]):
            with self.assertRaises(ValueError):
                check_reports(TWO_LOG, names, STANDARD)
        with self.assertRaises(ValueError):
            check_reports(TWO_LOG, TWO, ["propext", "propext"])
        for raw in (b"\xff", b" " * (MAX_BYTES + 1)):
            with self.assertRaises(ValueError):
                check_reports(raw, TWO, STANDARD)

    def test_cli_exit_codes(self):
        with tempfile.TemporaryDirectory() as d:
            log = Path(d) / "axioms.log"
            args = [str(log), "--declaration", "A"]
            with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
                log.write_bytes(b"'A' does not depend on any axioms\n")
                self.assertEqual(main(args), 0)
                log.write_bytes(b"'A' depends on axioms: [propext]\n")
                self.assertEqual(main(args), 2)
                self.assertEqual(main(args + ["--allow-axiom", "propext"]), 0)
                log.write_bytes(b"")
                self.assertEqual(main(args), 1)


if __name__ == "__main__":
    unittest.main()
