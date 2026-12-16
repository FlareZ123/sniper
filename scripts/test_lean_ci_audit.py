#!/usr/bin/env python3
"""Offline exact-commit selection tests; no Lean or network required."""
import base64
import gzip
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from lean_ci_audit import (MAX_BASE64_ARCHIVE, MAX_GZIP_ARCHIVE, MAX_GZIP_DECODED,
                           decode_compressed_source, git, prepare, run)
from audit_lean_axioms import blob_sha, sha256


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

    def test_expanded_named_scope_keeps_other_limits(self):
        names = [f"n{i}" for i in range(32)]
        for overrides in (dict(declarations=",".join(names + ["overflow"])),
                          dict(declarations=",".join(names[:17]),
                               statements_json=json.dumps({n: "True" for n in names[:17]})),
                          dict(declarations=",".join(names[:17]),
                               statements_json='{"n0":"True"}', statement_subset=True),
                          dict(allowed=",".join(names[:17]))):
            with self.subTest(overrides=overrides), self.assertRaises(ValueError):
                self.invoke(**overrides)
            self.assertFalse(self.out.exists())
        request = self.invoke(declarations=",".join(names))
        self.assertEqual(request["declarations"], names)
        with patch("lean_ci_audit.audit", return_value=0) as mock:
            self.assertEqual(run(self.out, self.root / "audit", kernel_replay=True), 0)
            self.assertEqual(mock.call_args.args[1], names)
            self.assertTrue(mock.call_args.kwargs["kernel_replay"])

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

    def test_noninternal_inventory_preserves_pin_and_scope(self):
        request = self.invoke(declarations="@inventory-noninternal:32:16", allowed="")
        self.assertEqual(request["inventory"], {"offset": 32, "limit": 16, "scope": "noninternal"})
        target = self.root / "audit"
        with patch("lean_ci_audit.inventory", return_value=0) as inventory:
            self.assertEqual(run(self.out, target), 0)
            inventory.assert_called_once_with(self.out / "source.lean", target, lean="lean",
                                              expected_blob=self.blob, revision=self.rev,
                                              source_label=self.source, offset=32, limit=16, scope="noninternal")
        request["inventory"]["scope"] = "unknown"
        (self.out / "request.json").write_text(json.dumps(request), encoding="utf-8")
        with self.assertRaises(ValueError):
            run(self.out, target)

    def test_inventory_rejects_mixed_requests_before_output(self):
        for overrides in (dict(declarations="@inventory", allowed="propext"),
                          dict(declarations="@inventory", allowed="", statements_json='{"a":"True"}'),
                          dict(declarations="@inventory", allowed="", statement_subset=True),
                          dict(declarations="@inventory:1:33", allowed=""),
                          dict(declarations="@inventory-noninternal", allowed="propext")):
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


    def add_gzip(self, archive, suffix=".gz"):
        source = self.source + suffix
        (self.repo / source).write_bytes(archive)
        git(self.repo, "add", "--", source)
        git(self.repo, "commit", "-qm", "archive")
        rev = git(self.repo, "rev-parse", "HEAD").decode().strip()
        return dict(source=source, expected_blob=blob_sha(archive), revision=rev)

    def test_gzip_named_strict_inventory_modes_retain_both_pins(self):
        archive = gzip.compress(self.original, mtime=0)
        pins = self.add_gzip(archive)
        expected = {"format": "gzip", "archive_blob": pins["expected_blob"],
                    "archive_sha256": sha256(archive), "archive_bytes": len(archive),
                    "decoded_blob": self.blob, "decoded_sha256": sha256(self.original),
                    "decoded_bytes": len(self.original)}
        for i, (runner, options) in enumerate((
                ("audit", {}),
                ("strict_audit", {"statements_json": '{"a":"True"}'}),
                ("inventory", {"declarations": "@inventory", "allowed": ""}))):
            with self.subTest(runner=runner):
                self.out = self.root / f"prepared-{i}"
                request = self.invoke(**pins, **options)
                self.assertEqual(request["source_transport"], expected)
                self.assertEqual((self.out / "source.lean").read_bytes(), self.original)
                self.assertEqual((self.out / "source.lean.gz").read_bytes(), archive)
                target = self.root / f"audit-{i}"

                def fake_runner(*args, **kwargs):
                    self.assertEqual(args[0], self.out / "source.lean")
                    self.assertEqual(kwargs["expected_blob"], self.blob)
                    self.assertEqual(kwargs["source_label"], pins["source"])
                    self.assertEqual(kwargs["revision"], pins["revision"])
                    target.mkdir()
                    (target / "manifest.json").write_text(json.dumps({
                        "source": pins["source"], "claimed_revision": pins["revision"],
                        "source_blob": self.blob, "source_sha256": sha256(self.original)
                    }))
                    return 0

                with patch("lean_ci_audit." + runner, side_effect=fake_runner) as mock:
                    self.assertEqual(run(self.out, target, kernel_replay=True), 0)
                    self.assertEqual(mock.call_count, 1)
                result = json.loads((target / "manifest.json").read_text())
                self.assertEqual(result["source_transport"], expected)
                self.assertEqual((target / "source.lean.gz").read_bytes(), archive)

    def test_base64_gzip_named_strict_inventory_modes(self):
        binary = gzip.compress(self.original, mtime=0)
        encoded = base64.b64encode(binary)
        archive = b"\r\n".join(encoded[i:i+17] for i in range(0, len(encoded), 17)) + b"\n"
        pins = self.add_gzip(archive, ".gz.b64")
        expected = {"format": "gzip-base64", "archive_blob": pins["expected_blob"],
                    "archive_sha256": sha256(archive), "archive_bytes": len(archive),
                    "gzip_blob": blob_sha(binary), "gzip_sha256": sha256(binary),
                    "gzip_bytes": len(binary), "decoded_blob": self.blob,
                    "decoded_sha256": sha256(self.original), "decoded_bytes": len(self.original)}
        for i, (runner, options) in enumerate((
                ("audit", {}),
                ("strict_audit", {"statements_json": '{"a":"True"}'}),
                ("inventory", {"declarations": "@inventory", "allowed": ""}))):
            with self.subTest(runner=runner):
                self.out = self.root / f"base64-{i}"
                request = self.invoke(**pins, **options)
                self.assertEqual(request["source_transport"], expected)
                self.assertEqual((self.out / "source.lean.gz.b64").read_bytes(), archive)
                self.assertEqual((self.out / "source.lean").read_bytes(), self.original)
                target = self.root / f"base64-audit-{i}"

                def fake_runner(*args, **kwargs):
                    self.assertEqual(args[0], self.out / "source.lean")
                    self.assertEqual(kwargs["expected_blob"], self.blob)
                    self.assertEqual(kwargs["source_label"], pins["source"])
                    self.assertEqual(kwargs["revision"], pins["revision"])
                    target.mkdir()
                    (target / "manifest.json").write_text(json.dumps({
                        "source": pins["source"], "claimed_revision": pins["revision"],
                        "source_blob": self.blob, "source_sha256": sha256(self.original)
                    }))
                    return 0

                with patch("lean_ci_audit." + runner, side_effect=fake_runner) as mock:
                    self.assertEqual(run(self.out, target, kernel_replay=True), 0)
                    self.assertEqual(mock.call_count, 1)
                result = json.loads((target / "manifest.json").read_text())
                self.assertEqual(result["source_transport"], expected)
                self.assertEqual((target / "source.lean.gz.b64").read_bytes(), archive)

    def test_base64_gzip_rejects_wrong_pins_and_bad_transport(self):
        binary = gzip.compress(self.original, mtime=0)
        valid = base64.b64encode(binary)
        pins = self.add_gzip(valid, ".gz.b64")
        for wrong in (self.blob, blob_sha(binary), "0" * 40):
            with self.assertRaises(ValueError):
                self.invoke(**{**pins, "expected_blob": wrong})
        for archive in (b"not base64", valid+b"!", b" "+valid, valid+b"=",
                        base64.b64encode(b"not gzip"),
                        base64.b64encode(binary[:-3]),
                        base64.b64encode(gzip.compress(b"\xff")),
                        base64.b64encode(gzip.compress(b"bad\0source")),
                        base64.b64encode(gzip.compress(b"x" * (MAX_GZIP_DECODED + 1))),
                        b"\n" * (MAX_BASE64_ARCHIVE + 1)):
            with self.subTest(archive_length=len(archive)), self.assertRaises(ValueError):
                decode_compressed_source(archive, blob_sha(archive), pins["source"])
        self.assertFalse(self.out.exists())

    def test_base64_gzip_rechecks_archive_decoded_bytes_and_metadata(self):
        archive = base64.b64encode(gzip.compress(self.original))
        request = self.invoke(**self.add_gzip(archive, ".gz.b64"))
        target = self.root / "audit"
        for filename, replacement in (
                ("source.lean.gz.b64", archive+b"\n"),
                ("source.lean", b"theorem changed : True := True.intro"),
                ("request.json", json.dumps({
                    **request, "source_transport": {**request["source_transport"],
                                                   "gzip_bytes": 1}
                }).encode())):
            path = self.out / filename
            old = path.read_bytes()
            path.write_bytes(replacement)
            with self.subTest(filename=filename), patch("lean_ci_audit.audit") as mock:
                with self.assertRaises(ValueError):
                    run(self.out, target)
                mock.assert_not_called()
            self.assertFalse(target.exists())
            path.write_bytes(old)

    def test_gzip_invalid_archive_rejected_before_output(self):
        valid = gzip.compress(self.original, mtime=0)
        for archive in (b"not gzip", valid[:-3], gzip.compress(b"\xff"),
                        gzip.compress(b"bad\0source"),
                        gzip.compress(b"version https://git-lfs.github.com/spec/v1\n"),
                        gzip.compress(b"x" * (MAX_GZIP_DECODED + 1)),
                        b"x" * (MAX_GZIP_ARCHIVE + 1)):
            with self.subTest(archive_length=len(archive)), self.assertRaises(ValueError):
                self.invoke(**self.add_gzip(archive))
            self.assertFalse(self.out.exists())

    def test_gzip_wrong_pin_and_symlink_rejected(self):
        pins = self.add_gzip(gzip.compress(self.original))
        with self.assertRaises(ValueError):
            self.invoke(**{**pins, "expected_blob": self.blob})
        link = self.repo / "problems/sample/sims/link.lean.gz"
        link.symlink_to("proof.lean.gz")
        git(self.repo, "add", "--", str(link.relative_to(self.repo)))
        git(self.repo, "commit", "-qm", "link")
        with self.assertRaises(ValueError):
            self.invoke(source=str(link.relative_to(self.repo)),
                        expected_blob=blob_sha(b"proof.lean.gz"),
                        revision=git(self.repo, "rev-parse", "HEAD").decode().strip())
        self.assertFalse(self.out.exists())

    def test_gzip_prepared_archive_decoded_source_and_metadata_tamper_rejected(self):
        archive = gzip.compress(self.original)
        request = self.invoke(**self.add_gzip(archive))
        target = self.root / "audit"
        for filename, replacement in (
                ("source.lean.gz", gzip.compress(b"theorem wrong : True := True.intro")),
                ("source.lean", b"theorem changed : True := True.intro"),
                ("request.json", json.dumps({
                    **request, "source_transport": {**request["source_transport"],
                                                   "decoded_bytes": 1}
                }).encode())):
            path = self.out / filename
            old = path.read_bytes()
            path.write_bytes(replacement)
            with self.subTest(filename=filename), patch("lean_ci_audit.audit") as mock:
                with self.assertRaises(ValueError):
                    run(self.out, target)
                mock.assert_not_called()
            self.assertFalse(target.exists())
            path.write_bytes(old)


if __name__ == "__main__":
    unittest.main()
