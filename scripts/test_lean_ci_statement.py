#!/usr/bin/env python3
"""Offline strict CI request tests, using actual Git objects."""
import json
import os
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import blob_sha, sha256
from audit_lean_statements import strict_audit, statement_audit_scope
from lean_ci_audit import git, prepare, run


class StrictCIRequestTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.repo = self.root / "repo"
        self.repo.mkdir()
        self.source = "problems/sample/sims/proof.lean"
        file = self.repo / self.source
        file.parent.mkdir(parents=True)
        data = b"theorem localA : True := True.intro\n"
        file.write_bytes(data)
        self.blob = blob_sha(data)
        git(self.repo, "init", "-q")
        git(self.repo, "config", "user.name", "Test")
        git(self.repo, "config", "user.email", "test@example.invalid")
        git(self.repo, "add", ".")
        git(self.repo, "commit", "-qm", "proof")
        self.rev = git(self.repo, "rev-parse", "HEAD").decode().strip()
        file.write_text("uncommitted source must not be used\n")
        self.prepared = self.root / "prepared"

    def prepare(self, statements_json):
        return prepare(self.repo, self.prepared, source=self.source, expected_blob=self.blob,
                       revision=self.rev, declarations="localA", statements_json=statements_json)

    def test_strict_request_forwarding_and_integrity(self):
        raw = b'{"localA":"True"}'
        request = self.prepare(raw.decode())
        self.assertEqual(request["expected_statements_sha256"], sha256(raw))
        self.assertEqual((self.prepared / "expected-statements.json").read_bytes(), raw)
        target = self.root / "audit"
        with patch("lean_ci_audit.strict_audit", return_value=2) as strict, patch("lean_ci_audit.audit") as ordinary:
            self.assertEqual(run(self.prepared, target), 2)
            strict.assert_called_once_with(self.prepared / "source.lean", raw, target, lean="lean",
                                           expected_blob=self.blob, revision=self.rev,
                                           source_label=self.source, allow=[])
            ordinary.assert_not_called()
            (self.prepared / "expected-statements.json").write_bytes(b'{"localA":"False"}')
            with self.assertRaises(ValueError):
                run(self.prepared, target)
            self.assertEqual(strict.call_count, 1)

    def test_polymorphic_request_forwarding(self):
        raw = b'{"localA":{"universes":["u","v"],"proposition":"forall (a : Sort u) (b : Sort v), True"}}'
        request = self.prepare(raw.decode())
        self.assertEqual(request["expected_statements_sha256"], sha256(raw))
        target = self.root / "audit"
        with patch("lean_ci_audit.strict_audit", return_value=0) as strict:
            self.assertEqual(run(self.prepared, target), 0)
            strict.assert_called_once_with(self.prepared / "source.lean", raw, target, lean="lean",
                                           expected_blob=self.blob, revision=self.rev,
                                           source_label=self.source, allow=[])

    def test_explicit_mixed_scope_and_integrity(self):
        raw = b'{"localA":"True"}'
        args = dict(source=self.source, expected_blob=self.blob, revision=self.rev,
                    declarations="localA,localB", statements_json=raw.decode())
        with self.assertRaises(ValueError):
            prepare(self.repo, self.prepared, **args)
        self.assertFalse(self.prepared.exists())
        request = prepare(self.repo, self.prepared, **args, statement_subset=True)
        self.assertIs(request["statement_subset"], True)
        target = self.root / "audit"
        with patch("lean_ci_audit.strict_audit", return_value=0) as strict:
            self.assertEqual(run(self.prepared, target), 0)
            strict.assert_called_once_with(self.prepared / "source.lean", raw, target, lean="lean",
                                           expected_blob=self.blob, revision=self.rev,
                                           source_label=self.source, allow=[],
                                           named_declarations=["localA", "localB"])
            request.pop("statement_subset")
            (self.prepared / "request.json").write_text(json.dumps(request))
            with self.assertRaises(ValueError):
                run(self.prepared, target)
            self.assertEqual(strict.call_count, 1)

    def test_mixed_scope_invalid_before_output(self):
        for statements in ("", '{"localA":"True"}', '{"other":"True"}',
                           '{"localA":"True","other":"True"}'):
            with self.subTest(statements=statements), self.assertRaises(ValueError):
                prepare(self.repo, self.prepared, source=self.source, expected_blob=self.blob,
                        revision=self.rev, declarations="localA", statements_json=statements,
                        statement_subset=True)
            self.assertFalse(self.prepared.exists())
        for invalid in ([], ["localA"], ["other"], ["localA", "other", "other"], "localA,other"):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                statement_audit_scope({"localA": "True"}, invalid)

    def test_invalid_request_before_output(self):
        for bad in ('{}', '{"other":"True"}', '{"localA":"True","localA":"False"}', '{"localA":0}'):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                self.prepare(bad)
            self.assertFalse(self.prepared.exists())

    def test_no_statements_retains_ordinary_request(self):
        request = self.prepare("")
        self.assertNotIn("expected_statements_sha256", request)
        target = self.root / "audit"
        with patch("lean_ci_audit.audit", return_value=0) as ordinary, patch("lean_ci_audit.strict_audit") as strict:
            self.assertEqual(run(self.prepared, target, kernel_replay=True), 0)
            self.assertTrue(ordinary.call_args.kwargs["kernel_replay"])
            strict.assert_not_called()


@unittest.skipUnless(os.environ.get("SNIPER_LEAN_MIXED_LIVE") == "1", "requires pinned Lean")
class MixedLiveTests(unittest.TestCase):
    def test_real_mixed_scope(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source = root / "proof.lean"
            source.write_text("theorem exactA : True := True.intro\n"
                              "axiom extra : False\ntheorem otherB : False := extra\n")
            pin = blob_sha(source.read_bytes())
            for label, expected, allow, code, status in (
                    ("pass", "True", ["extra"], 0, "subset-statements-match-within-allowlist"),
                    ("outside", "True", [], 2, "subset-statements-match-outside-allowlist"),
                    ("wrong", "False", ["extra"], 1, "statement-check-failed-or-input-changed")):
                with self.subTest(label=label):
                    out = root / label
                    result = strict_audit(source, json.dumps({"exactA": expected}).encode(),
                                          out, expected_blob=pin, allow=allow,
                                          named_declarations=["otherB", "exactA"])
                    self.assertEqual(result, code)
                    report = json.loads((out / "manifest.json").read_text())
                    self.assertEqual(report["status"], status)
                    self.assertEqual(report["declarations"], ["otherB", "exactA"])
                    self.assertEqual(report["statement_declarations"], ["exactA"])
                    self.assertEqual(report["named_only_declarations"], ["otherB"])
                    named = json.loads((out / "named-audit/manifest.json").read_text())
                    self.assertEqual(named["declarations"], ["otherB", "exactA"])
                    self.assertEqual(named["kernel_replay"]["status"], "pass")
                    if code in (0, 2):
                        self.assertEqual(report["matched_declarations"], ["exactA"])
                        self.assertEqual(set(report["statement_dependencies"]), {"exactA"})
                    else:
                        self.assertNotIn("matched_declarations", report)


if __name__ == "__main__":
    unittest.main()
