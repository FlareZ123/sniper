#!/usr/bin/env python3
"""Offline batch request tests with real historical Git objects."""
import base64
import gzip
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from audit_lean_axioms import blob_sha, sha256
from lean_ci_audit import decode_gzip_source, git
from lean_ci_batch import parse_batch, prepare_batch, run_batch


class BatchTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.repo = self.root / "repo"
        self.repo.mkdir()
        git(self.repo, "init", "-q")
        git(self.repo, "config", "user.name", "Test")
        git(self.repo, "config", "user.email", "test@example.invalid")
        self.paths = ["problems/a/sims/check.lean", "problems/b/sims/check.lean"]
        self.data = [b"theorem a : True := True.intro\n", b"theorem b : True := True.intro\n"]
        for path, data in zip(self.paths, self.data):
            dest = self.repo / path
            dest.parent.mkdir(parents=True)
            dest.write_bytes(data)
        git(self.repo, "add", ".")
        git(self.repo, "commit", "-qm", "original")
        self.rev = git(self.repo, "rev-parse", "HEAD").decode().strip()
        (self.repo / self.paths[0]).write_bytes(b"theorem changed : True := True.intro\n")
        git(self.repo, "commit", "-qam", "changed")
        self.requests = [dict(source=p, revision=self.rev, blob=blob_sha(d), declarations=[n])
                         for p, d, n in zip(self.paths, self.data, ("a", "b"))]
        self.requests[1]["expected_statements"] = {"b": "True"}
        self.prepared = self.root / "prepared"
        self.out = self.root / "audit"

    def raw(self):
        return json.dumps(self.requests).encode()

    def prepare(self):
        return prepare_batch(self.repo, self.prepared, self.raw())

    def test_exact_pins_and_independent_failure(self):
        m = self.prepare()
        self.assertEqual(len(m["entries"]), 2)
        for i, data in enumerate(self.data, 1):
            self.assertEqual((self.prepared / f"{i:02d}" / "source.lean").read_bytes(), data)
        self.assertEqual(json.loads((self.prepared / "02" / "expected-statements.json").read_bytes()), {"b": "True"})
        def fake_run(prepared, out, **kw):
            out.mkdir()
            (out / "manifest.json").write_text("{}")
            self.assertTrue(kw["kernel_replay"])
            return 2 if prepared.name == "01" else 0
        with patch("lean_ci_batch.run", side_effect=fake_run) as mock:
            self.assertEqual(run_batch(self.prepared, self.out), 1)
            self.assertEqual(mock.call_count, 2)
        result = json.loads((self.out / "manifest.json").read_bytes())["results"]
        self.assertEqual([x["status"] for x in result], ["outside-allowlist", "pass"])
        self.assertTrue(all(len(x["manifest_sha256"]) == 64 for x in result))

    def test_prepare_is_all_or_nothing(self):
        self.requests[1]["blob"] = "0" * 40
        with self.assertRaises(ValueError):
            self.prepare()
        self.assertFalse(self.prepared.exists())

    def test_tampering_rejected_before_run(self):
        self.prepare()
        (self.prepared / "02" / "source.lean").write_text("different")
        with patch("lean_ci_batch.run") as mock, self.assertRaises(ValueError):
            run_batch(self.prepared, self.out)
        mock.assert_not_called()
        self.assertFalse(self.out.exists())

    def test_exception_and_missing_manifest_do_not_fake_pass(self):
        self.prepare()
        with patch("lean_ci_batch.run", side_effect=[ValueError("test failure"), 0]) as mock:
            self.assertEqual(run_batch(self.prepared, self.out), 1)
        self.assertEqual(mock.call_count, 2)
        result = json.loads((self.out / "manifest.json").read_bytes())["results"]
        self.assertEqual([x["status"] for x in result], ["error", "error"])

    def gzip_second(self, archive=None, suffix=".gz"):
        path = self.paths[1] + suffix
        archive = gzip.compress(self.data[1], mtime=0) if archive is None else archive
        (self.repo / path).write_bytes(archive)
        git(self.repo, "add", ".")
        git(self.repo, "commit", "-qm", "compressed historical certificate")
        self.requests[1].update(source=path, revision=git(self.repo, "rev-parse", "HEAD").decode().strip(),
                                blob=blob_sha(archive))
        return archive

    def test_mixed_plain_gzip_preparation_and_independent_failure(self):
        archive = self.gzip_second()
        m = self.prepare()
        case = self.prepared / "02"
        decoded, transport = decode_gzip_source(archive, self.requests[1]["blob"])
        self.assertEqual(m["entries"][1]["request"]["source_transport"], transport)
        self.assertEqual((case / "source.lean.gz").read_bytes(), archive)
        self.assertEqual((case / "source.lean").read_bytes(), decoded)
        self.assertEqual(transport["decoded_blob"], blob_sha(self.data[1]))
        self.assertEqual(m["entries"][1]["request"]["blob"], blob_sha(archive))
        self.assertNotEqual(transport["decoded_blob"], transport["archive_blob"])
        self.assertEqual(json.loads((case / "expected-statements.json").read_bytes()), {"b": "True"})
        self.assertNotIn("source_transport", m["entries"][0]["request"])
        def fake_run(prepared, out, **kw):
            out.mkdir()
            (out / "manifest.json").write_text("{}")
            self.assertTrue(kw["kernel_replay"])
            return 1 if prepared.name == "01" else 0
        with patch("lean_ci_batch.run", side_effect=fake_run) as mock:
            self.assertEqual(run_batch(self.prepared, self.out), 1)
            self.assertEqual(mock.call_count, 2)
        report = json.loads((self.out / "manifest.json").read_bytes())
        self.assertEqual([x["status"] for x in report["results"]], ["fail", "pass"])
        self.assertEqual(report["results"][1]["request"]["source_transport"], transport)

    def test_mixed_plain_base64_gzip_and_tamper(self):
        binary = gzip.compress(self.data[1], mtime=0)
        archive = self.gzip_second(base64.b64encode(binary), ".gz.b64")
        m = self.prepare()
        case = self.prepared / "02"
        transport = m["entries"][1]["request"]["source_transport"]
        self.assertEqual(transport["format"], "gzip-base64")
        self.assertEqual(transport["archive_blob"], blob_sha(archive))
        self.assertEqual(transport["gzip_blob"], blob_sha(binary))
        self.assertEqual(transport["decoded_blob"], blob_sha(self.data[1]))
        self.assertEqual((case / "source.lean.gz.b64").read_bytes(), archive)
        self.assertEqual((case / "source.lean").read_bytes(), self.data[1])
        (case / "source.lean.gz.b64").write_bytes(archive+b"\n")
        with patch("lean_ci_batch.run") as mock, self.assertRaises(ValueError):
            run_batch(self.prepared, self.out)
        mock.assert_not_called()
        self.assertFalse(self.out.exists())
        (case / "source.lean.gz.b64").write_bytes(archive)

        def fake_run(prepared, out, **kw):
            out.mkdir()
            (out / "manifest.json").write_text("{}")
            self.assertTrue(kw["kernel_replay"])
            return 0
        with patch("lean_ci_batch.run", side_effect=fake_run) as mock:
            self.assertEqual(run_batch(self.prepared, self.out), 0)
            self.assertEqual(mock.call_count, 2)

    def test_gzip_archive_and_decoded_tampering(self):
        archive = self.gzip_second()
        self.prepare()
        case = self.prepared / "02"
        for name, original in (("source.lean.gz", archive), ("source.lean", self.data[1])):
            with self.subTest(name=name):
                (case / name).write_bytes(original + b"tampered")
                with patch("lean_ci_batch.run") as mock, self.assertRaises(ValueError):
                    run_batch(self.prepared, self.out)
                mock.assert_not_called()
                self.assertFalse(self.out.exists())
                (case / name).write_bytes(original)

    def test_gzip_forged_transport_metadata_rejected(self):
        self.gzip_second()
        m = self.prepare()
        entry = m["entries"][1]
        entry["request"]["source_transport"]["decoded_blob"] = "0" * 40
        raw = json.dumps(entry["request"]).encode()
        (self.prepared / "02" / "request.json").write_bytes(raw)
        entry["request_sha256"] = sha256(raw)
        (self.prepared / "manifest.json").write_text(json.dumps(m))
        with patch("lean_ci_batch.run") as mock, self.assertRaisesRegex(ValueError, "metadata changed"):
            run_batch(self.prepared, self.out)
        mock.assert_not_called()
        self.assertFalse(self.out.exists())

    def test_gzip_invalid_archive_does_not_publish_prepared_batch(self):
        self.gzip_second(b"not gzip")
        with self.assertRaises(ValueError):
            self.prepare()
        self.assertFalse(self.prepared.exists())

    def test_gzip_wrong_pin_and_suffix_rejected(self):
        self.gzip_second()
        self.requests[1]["blob"] = blob_sha(self.data[1])
        with self.assertRaises(ValueError):
            self.prepare()
        self.assertFalse(self.prepared.exists())
        self.requests[1]["source"] += ".gz"
        with self.assertRaises(ValueError):
            parse_batch(self.raw())

    def test_same_source_disjoint_groups_preserve_exact_scopes(self):
        # A request of 24 named declarations exceeds a single audit's cap.
        # Historical bytes and per-group allowlists/strict statement inputs
        # must remain separate, even though the source pins are identical.
        self.requests = [dict(self.requests[0], declarations=[f"Proof.t{i}" for i in range(16)],
                              allowed_axioms=["propext"]),
                         dict(self.requests[0], declarations=[f"Proof.t{i}" for i in range(16, 24)],
                              expected_statements={f"Proof.t{i}": "True" for i in range(16, 24)})]
        parsed = parse_batch(self.raw())
        self.assertEqual([len(x["declarations"]) for x in parsed], [16, 8])
        manifest = self.prepare()
        for i in ("01", "02"):
            self.assertEqual((self.prepared / i / "source.lean").read_bytes(), self.data[0])
        self.assertEqual(manifest["entries"][0]["request"]["allowed_axioms"], ["propext"])
        self.assertEqual(manifest["entries"][1]["request"]["allowed_axioms"], [])
        self.assertEqual(json.loads((self.prepared / "02" / "expected-statements.json").read_bytes()),
                         self.requests[1]["expected_statements"])
        def fake_run(prepared, out, **kw):
            out.mkdir()
            (out / "manifest.json").write_text("{}")
            self.assertTrue(kw["kernel_replay"])
            return 2 if prepared.name == "01" else 0
        with patch("lean_ci_batch.run", side_effect=fake_run) as mock:
            self.assertEqual(run_batch(self.prepared, self.out), 1)
            self.assertEqual(mock.call_count, 2)
        report = json.loads((self.out / "manifest.json").read_bytes())
        self.assertEqual([x["status"] for x in report["results"]], ["outside-allowlist", "pass"])
        self.assertEqual([len(x["request"]["declarations"]) for x in report["results"]], [16, 8])

    def test_same_source_groups_reject_conflicting_pins_and_overlaps(self):
        first = self.requests[0]
        self.requests = [first, dict(first, declarations=["b"], blob="0" * 40)]
        with self.assertRaisesRegex(ValueError, "conflicting blob pins"):
            self.prepare()
        self.assertFalse(self.prepared.exists())
        self.requests = [first, dict(first, declarations=["b"]), dict(first, declarations=["a", "c"])]
        with self.assertRaisesRegex(ValueError, "overlapping declaration groups.*a"):
            self.prepare()
        self.assertFalse(self.prepared.exists())

    def test_same_path_different_revisions_remain_independent(self):
        first = self.requests[0]
        live = git(self.repo, "rev-parse", "HEAD").decode().strip()
        data = (self.repo / first["source"]).read_bytes()
        self.requests = [first, dict(first, revision=live, blob=blob_sha(data))]
        self.prepare()
        self.assertEqual((self.prepared / "01" / "source.lean").read_bytes(), self.data[0])
        self.assertEqual((self.prepared / "02" / "source.lean").read_bytes(), data)

    def test_batch_input_bounds_and_strict_kernel(self):
        raw = self.raw()
        self.assertEqual(len(parse_batch(raw)), 2)
        invalid = [b"[]", b"[" + b" " * (60 * 1024) + b"]",
                   json.dumps([self.requests[0]] * 2).encode(),
                   json.dumps([self.requests[0]] * 5).encode(),
                   raw.replace(b'"declarations":', b'"source":"duplicate","declarations":', 1)]
        for bad in invalid:
            with self.subTest(bad=bad[:100]), self.assertRaises(ValueError):
                parse_batch(bad)
        self.requests[1]["kernel_replay"] = False
        with self.assertRaises(ValueError):
            parse_batch(self.raw())


if __name__ == "__main__":
    unittest.main()
