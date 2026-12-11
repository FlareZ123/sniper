#!/usr/bin/env python3
import contextlib
import io
import json
from pathlib import Path
import tempfile
import unittest

from lean_audit_diagnostics import LOG_BYTES, MAX_MANIFEST, report


def write_manifest(path, record):
    path.mkdir(parents=True, exist_ok=True)
    (path / "manifest.json").write_text(json.dumps(record), encoding="utf-8")


def capture(root, batch=False):
    output = io.StringIO()
    with contextlib.redirect_stdout(output):
        report(root, batch)
    raw = output.getvalue()
    assert "##[" not in raw and "::" not in raw
    return [json.loads(line.split(" ", 1)[1]) for line in raw.splitlines()]


class DiagnosticsTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name) / "out"

    def test_missing_and_invalid_manifest(self):
        self.assertEqual(capture(self.root)[0]["preview_status"], "missing-or-nonordinary")
        self.root.mkdir()
        (self.root / "manifest.json").write_bytes(b"!" * (MAX_MANIFEST + 1))
        self.assertEqual(capture(self.root)[0]["preview_status"], "unavailable")

    def test_compile_failure_preview_is_bounded_and_escaped(self):
        write_manifest(self.root, {"status": "compile-failed-or-source-changed",
                                  "compile": {"status": "fail", "exit_code": 1}})
        data = b"::error::first\n" + b"x" * (3 * LOG_BYTES) + b"\n##[last]"
        (self.root / "compile.log").write_bytes(data)
        manifest, log = capture(self.root)
        self.assertEqual(manifest["phases"]["compile"]["exit_code"], 1)
        self.assertEqual(log["omitted_bytes"], len(data) - 2 * LOG_BYTES)
        self.assertTrue(log["head"].startswith("::error::first"))
        self.assertTrue(log["tail"].endswith("##[last]"))

    def test_strict_failure_and_nested_named_result(self):
        write_manifest(self.root, {"status": "statement-check-failed-or-input-changed",
                                  "statement_check": {"status": "fail"}})
        nested = self.root / "named-audit"
        write_manifest(nested, {"status": "audited-within-allowlist", "audit": {"status": "pass"}})
        (nested / "statement-check.log").write_text("wrong type", encoding="utf-8")
        outer, log, inner = capture(self.root)
        self.assertEqual(log["log"], "named-audit/statement-check.log")
        self.assertEqual(inner["status"], "audited-within-allowlist")
        self.assertEqual(outer["status"], "statement-check-failed-or-input-changed")

    def test_batch_keeps_failed_and_passing_cases_distinct(self):
        write_manifest(self.root, {"results": [{"id": "01", "status": "fail"},
                                               {"id": "02", "status": "pass"}]})
        write_manifest(self.root / "01", {"status": "unparsed", "audit": {"status": "pass"}})
        (self.root / "01" / "audit.log").write_text("unexpected output", encoding="utf-8")
        write_manifest(self.root / "02", {"status": "audited-outside-allowlist", "results": [
            {"declaration": "X.bad", "outside_allowlist": ["X.extra"]}]})
        batch, first, log, second = capture(self.root, True)
        self.assertEqual([x["status"] for x in batch["cases"]], ["fail", "pass"])
        self.assertEqual(first["status"], "unparsed")
        self.assertEqual(log["log"], "01/audit.log")
        self.assertEqual(second["outside_allowlist"][0]["axioms"], ["X.extra"])

    def test_gzip_transport_pins_are_distinct(self):
        transport = {"format": "gzip", "archive_blob": "a" * 40,
                     "archive_sha256": "b" * 64, "archive_bytes": 77,
                     "decoded_blob": "c" * 40, "decoded_sha256": "d" * 64,
                     "decoded_bytes": 120, "unexpected": "omit"}
        write_manifest(self.root, {"source": "proof.lean.gz", "source_blob": "c" * 40,
                                  "source_transport": transport})
        result = capture(self.root)[0]
        self.assertEqual(result["source_blob"], "c" * 40)
        self.assertEqual(result["source_transport"],
                         {k: v for k, v in transport.items() if k != "unexpected"})

    def test_no_follow_symlink_or_untrusted_log_field(self):
        write_manifest(self.root, {"status": "compile-failed", "compile": {"status": "fail", "log": "../secret"}})
        secret = self.root.parent / "secret"
        secret.write_text("never print", encoding="utf-8")
        (self.root / "compile.log").symlink_to(secret)
        self.assertEqual(len(capture(self.root)), 1)


if __name__ == "__main__":
    unittest.main()
