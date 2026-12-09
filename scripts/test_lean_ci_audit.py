#!/usr/bin/env python3
"""Offline exact-commit selection tests; no Lean or network required."""
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from lean_ci_audit import git, prepare, run
from audit_lean_axioms import blob_sha


class PinTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.repo = self.root / "repo"
        self.repo.mkdir()
        self.out = self.root / "prepared"
        self.source = "problems/sample/sims/proof.lean"
        proof = self.repo / self.source
        proof.parent.mkdir(parents=True)
        self.original = b"import Std\ntheorem a : True := True.intro\n"
        git(self.repo, "init", "-q")
        git(self.repo, "config", "user.name", "Test")
        git(self.repo, "config", "user.email", "test@example.invalid")
        proof.write_bytes(self.original)
        (proof.parent / "link.lean").symlink_to("proof.lean")
        git(self.repo, "add", ".")
        git(self.repo, "commit", "-qm", "original")
        self.rev = git(self.repo, "rev-parse", "HEAD").decode().strip()
        self.blob = blob_sha(self.original)
        proof.write_bytes(b"theorem b : True := True.intro\n")
        git(self.repo, "commit", "-qam", "revised")
        proof.write_bytes(b"uncommitted source must not be used\n")

    def invoke(self, **kw):
        args = dict(source=self.source, expected_blob=self.blob, revision=self.rev,
                    declarations="a", allowed="propext, Quot.sound")
        args.update(kw)
        return prepare(self.repo, self.out, **args)

    def test_exact_historical_bytes_and_run(self):
        request = self.invoke()
        self.assertEqual((self.out / "source.lean").read_bytes(), self.original)
        self.assertEqual(json.loads((self.out / "request.json").read_text()), request)
        target = self.root / "audit"
        with patch("lean_ci_audit.audit", return_value=2) as audit:
            self.assertEqual(run(self.out, target), 2)
            audit.assert_called_once_with(self.out / "source.lean", ["a"], target, lean="lean",
                                          expected_blob=self.blob, revision=self.rev,
                                          source_label=self.source, allow=["propext", "Quot.sound"])

    def test_inventory_selector_uses_exact_historical_bytes(self):
        request = self.invoke(declarations="@inventory:4:2", allowed="")
        self.assertEqual(request["inventory"], {"offset": 4, "limit": 2})
        self.assertNotIn("declarations", request)
        self.assertEqual((self.out / "source.lean").read_bytes(), self.original)
        target = self.root / "audit"
        with patch("lean_ci_audit.inventory", return_value=0) as inventory:
            self.assertEqual(run(self.out, target), 0)
            inventory.assert_called_once_with(self.out / "source.lean", target, lean="lean",
                                              expected_blob=self.blob, revision=self.rev,
                                              source_label=self.source, offset=4, limit=2)

    def test_inventory_rejects_mixed_requests_before_output(self):
        for overrides in (dict(declarations="@inventory", allowed="propext"),
                          dict(declarations="@inventory", allowed="", statements_json='{"a":"True"}'),
                          dict(declarations="@inventory", allowed="", statement_subset=True),
                          dict(declarations="@inventory:1:33", allowed="")):
            with self.subTest(overrides=overrides), self.assertRaises(ValueError):
                self.invoke(**overrides)
            self.assertFalse(self.out.exists())

    def test_kernel_replay_forwarded(self):
        self.invoke()
        with patch("lean_ci_audit.audit", return_value=1) as audit:
            self.assertEqual(run(self.out, self.root / "audit", kernel_replay=True), 1)
            self.assertIs(audit.call_args.kwargs["kernel_replay"], True)

    def test_default_revision_is_head_not_worktree(self):
        blob = blob_sha(b"theorem b : True := True.intro\n")
        request = self.invoke(revision="", expected_blob=blob, declarations="b")
        self.assertEqual(request["revision"], git(self.repo, "rev-parse", "HEAD").decode().strip())
        self.assertEqual((self.out / "source.lean").read_bytes(), b"theorem b : True := True.intro\n")

    def test_shallow_checkout_fetches_exact_history_without_checkout(self):
        clone = self.root / "shallow"
        subprocess.check_call(["git", "clone", "--quiet", "--depth=1", self.repo.as_uri(), str(clone)])
        head = git(clone, "rev-parse", "HEAD")
        with self.assertRaises(subprocess.CalledProcessError):
            git(clone, "cat-file", "-t", self.rev)
        request = prepare(clone, self.out, source=self.source, expected_blob=self.blob,
                          revision=self.rev, declarations="a", fetch_missing=True)
        self.assertEqual(request["revision"], self.rev)
        self.assertEqual((self.out / "source.lean").read_bytes(), self.original)
        self.assertEqual(git(clone, "rev-parse", "HEAD"), head)
        self.assertEqual(git(clone, "status", "--porcelain"), b"")

    def test_blobless_sparse_checkout_fetches_historical_pin(self):
        # Match the named-audit controller's sparse checkout. A historical
        # proof need not exist in its working tree or initial object pack.
        git(self.repo, "config", "uploadpack.allowFilter", "true")
        clone = self.root / "sparse"
        subprocess.check_call(["git", "clone", "--quiet", "--depth=1", "--filter=blob:none",
                               "--sparse", self.repo.as_uri(), str(clone)])
        git(clone, "sparse-checkout", "set", "scripts")
        self.assertFalse((clone / self.source).exists())
        head = git(clone, "rev-parse", "HEAD")
        request = prepare(clone, self.out, source=self.source, expected_blob=self.blob,
                          revision=self.rev, declarations="a", fetch_missing=True)
        self.assertEqual(request["revision"], self.rev)
        self.assertEqual((self.out / "source.lean").read_bytes(), self.original)
        self.assertEqual(git(clone, "rev-parse", "HEAD"), head)
        self.assertFalse((clone / self.source).exists())
        self.assertEqual(git(clone, "status", "--porcelain"), b"")

    def test_reject_invalid_pins_paths_and_names_before_output(self):
        for overrides in [dict(expected_blob="0" * 40), dict(revision="HEAD"),
                          dict(revision=self.blob), dict(source="problems/sample/sims/*.lean"),
                          dict(source="problems/sample/sims/missing.lean"),
                          dict(source="problems/sample/sims/link.lean", expected_blob=blob_sha(b"proof.lean")),
                          dict(declarations="a,a"), dict(declarations="a,\n#eval 0"),
                          dict(allowed="propext,"), dict(declarations="")]:
            with self.subTest(overrides=overrides), self.assertRaises((ValueError, subprocess.SubprocessError)):
                self.invoke(**overrides)
            self.assertFalse(self.out.exists())


if __name__ == "__main__":
    unittest.main()
