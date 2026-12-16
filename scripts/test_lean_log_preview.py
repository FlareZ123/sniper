#!/usr/bin/env python3
import contextlib
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

from lean_log_preview import (CLI_PLAIN_TAIL_BYTES, FIRST_ERRORS, LAST_ERRORS, LOG_BYTES, MAX_ERROR_TEXT,
                              MAX_SCAN_BYTES, preview_log, scan_errors)


def diagnostic(severity, data, line):
    return json.dumps(dict(severity=severity, data=data, fileName="Proof.lean",
                           pos=dict(line=line, column=3), endPos=dict(line=line, column=8),
                           kind="[anonymous]")).encode() + b"\n"


def capture(root, name="compile.log"):
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        ok = preview_log(root / name, root, "compile")
    raw = out.getvalue()
    assert "##[" not in raw and "::" not in raw
    return ok, json.loads(raw.split(" ", 1)[1]) if raw else None


class LeanLogPreviewTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)
        self.log = self.root / "compile.log"

    def test_middle_error_among_warning_and_information_lines(self):
        data = (diagnostic("warning", "unused section variables " * 100, 1) * 4 +
                diagnostic("error", "Type mismatch\n  n : Nat\nexpected R", 141) +
                diagnostic("information", "depends on axioms: [sorryAx] " * 100, 147) * 4)
        self.log.write_bytes(data)
        ok, record = capture(self.root)
        self.assertTrue(ok)
        self.assertEqual(record["bytes"], len(data))
        self.assertEqual(record["omitted_bytes"], len(data) - 2 * LOG_BYTES)
        self.assertNotIn("Type mismatch", record["head"] + record["tail"])
        summary = record["error_scan"]
        self.assertTrue(summary["scan_complete"])
        self.assertEqual(summary["structured_records"], 9)
        self.assertEqual(summary["error_count_in_scan"], 1)
        self.assertEqual(summary["errors"][0]["pos"], {"line": 141, "column": 3})
        self.assertEqual(summary["errors"][0]["data"], "Type mismatch\n  n : Nat\nexpected R")

    def test_earliest_and_latest_errors_and_escaped_bounded_text(self):
        count = FIRST_ERRORS + LAST_ERRORS + 5
        self.log.write_bytes(b"".join(diagnostic("error", "::error::##[" + "x" * 4000, i)
                                     for i in range(1, count + 1)))
        _, record = capture(self.root)
        summary = record["error_scan"]
        self.assertEqual(summary["error_count_in_scan"], count)
        self.assertEqual(summary["omitted_errors_in_scan"], 5)
        rows = summary["errors"]
        self.assertEqual([r["pos"]["line"] for r in rows],
                         list(range(1, FIRST_ERRORS + 1)) + list(range(count - LAST_ERRORS + 1, count + 1)))
        self.assertTrue(all(r["data_truncated"] and len(r["data"]) == MAX_ERROR_TEXT for r in rows))
        self.assertTrue(rows[0]["data"].startswith("::error::##["))

    def test_incomplete_prefix_and_non_json_are_explicit(self):
        first = diagnostic("error", "first", 1)
        raw = first + b"not json\n" + b"x" * MAX_SCAN_BYTES + b"\n" + diagnostic("error", "outside cap", 2)
        self.log.write_bytes(raw)
        _, record = capture(self.root)
        summary = record["error_scan"]
        self.assertFalse(summary["scan_complete"])
        self.assertEqual(summary["scanned_bytes"], len(first) + len(b"not json\n"))
        self.assertEqual(summary["other_nonblank_lines"], 1)
        self.assertEqual(summary["error_count_in_scan"], 1)
        self.assertIn("outside cap", record["tail"])

    def test_complete_final_line_without_newline_and_bad_records(self):
        raw = b"\xff\n[]\n" + diagnostic("error", "last", 4).rstrip(b"\n")
        summary = scan_errors(raw, len(raw))
        self.assertTrue(summary["scan_complete"])
        self.assertEqual(summary["other_nonblank_lines"], 2)
        self.assertEqual(summary["errors"][0]["log_line"], 3)

    def test_plain_log_retains_existing_head_tail(self):
        raw = b"::error::first\n" + b"x" * (3 * LOG_BYTES) + b"\n##[last]"
        self.log.write_bytes(raw)
        _, record = capture(self.root)
        self.assertEqual(record["omitted_bytes"], len(raw) - 2 * LOG_BYTES)
        self.assertTrue(record["head"].startswith("::error::first"))
        self.assertTrue(record["tail"].endswith("##[last]"))
        self.assertEqual(record["error_scan"]["error_count_in_scan"], 0)
        self.assertEqual(record["error_scan"]["other_nonblank_lines"], 3)

    def test_plain_cli_tail_preserves_more_kernel_context(self):
        raw = b"x" * (CLI_PLAIN_TAIL_BYTES + LOG_BYTES + 100)
        self.log.write_bytes(raw)
        out = io.StringIO()
        with contextlib.redirect_stdout(out):
            preview_log(self.log, self.root, "replay-log", plain_tail_bytes=CLI_PLAIN_TAIL_BYTES)
        record = json.loads(out.getvalue().split(" ", 1)[1])
        self.assertEqual(len(record["tail"]), CLI_PLAIN_TAIL_BYTES)
        self.assertEqual(record["omitted_bytes"], 100)

    def test_no_symlinks_or_escape_from_root(self):
        self.log.symlink_to(Path(__file__))
        self.assertEqual(capture(self.root), (False, None))
        self.log.unlink()
        self.log.write_bytes(b"outside")
        outside = self.root / "nested"
        outside.mkdir()
        self.assertFalse(preview_log(outside / ".." / "compile.log", outside, "compile"))

    def test_cli_accepts_direct_logs_and_rejects_nonchildren(self):
        self.log.write_bytes(diagnostic("error", "bad proof", 2))
        cmd = [sys.executable, str(Path(__file__).with_name("lean_log_preview.py")), str(self.root)]
        result = subprocess.run(cmd + [str(self.log)], capture_output=True, text=True, check=True)
        self.assertIn("bad proof", result.stdout)
        wrong = subprocess.run(cmd + [str(self.root.parent / "outside.log")], capture_output=True)
        self.assertNotEqual(wrong.returncode, 0)
        duplicate = subprocess.run(cmd + [str(self.log), str(self.log)], capture_output=True)
        self.assertNotEqual(duplicate.returncode, 0)


if __name__ == "__main__":
    unittest.main()
