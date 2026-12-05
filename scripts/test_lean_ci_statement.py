#!/usr/bin/env python3
"""Offline strict CI request tests, using actual Git objects."""
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import blob_sha, sha256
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


if __name__ == "__main__":
    unittest.main()
