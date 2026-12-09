"""Git-object regression for bounded Organizer compaction transport."""
import json
import os
from pathlib import Path
import tempfile
import unittest

from scripts.catalog_compaction_transport import (
    MANIFEST, ROOT, PORTFOLIO, expand_compaction_transport,
)
from scripts.publish_research_checkpoint import diff_paths, git, mode, obj, out, read

SHARD = "results/catalog-details-20261209-test.md"
OLD = "old literal record\n"
NEW = "new literal record\n"


class CompactionTransportTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.cwd = os.getcwd()
        os.chdir(self.temp.name)
        self.addCleanup(self.temp.cleanup)
        self.addCleanup(os.chdir, self.cwd)
        git("init", "-q")
        git("config", "user.name", "Regression")
        git("config", "user.email", "regression@example.invalid")
        self.write(ROOT, "padding " + "x" * (4 * 1024 * 1024) + "\n" + OLD + "tail\n")
        self.write(PORTFOLIO, "header\n" + OLD)
        self.write("results/complete-solutions.md", OLD)
        self.write("unchanged", "exact bytes\n")
        git("add", ".")
        git("commit", "-qm", "base")
        self.parent = out("rev-parse", "HEAD")

    def write(self, path, text):
        p = Path(path)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_bytes(text.encode("utf-8"))

    def transport(self, target=ROOT, shard=True, base=None, edits=None, extra=None,
                  expected_blob=None, direct=False, executable=False):
        item = {"path": target, "base_blob": base or obj(self.parent, target),
                "edits": edits or [{"old": OLD, "new": NEW}]}
        if expected_blob is not None:
            item["expected_blob"] = expected_blob
        self.write(MANIFEST, json.dumps({"version": 1, "indexes": [item]}))
        if shard:
            self.write(SHARD, "full original evidence\n")
        if direct:
            self.write(target, "unexpected direct replacement\n")
        if extra:
            self.write(extra, "unexpected file\n")
        git("add", ".")
        if executable:
            git("update-index", "--chmod=+x", MANIFEST)
        git("commit", "-qm", "transport")
        return out("rev-parse", "HEAD")

    def test_large_root(self):
        transport = self.transport()
        expanded = expand_compaction_transport(self.parent, transport)
        self.assertEqual(out("show", "-s", "--format=%P", expanded), self.parent)
        self.assertGreater(len(read(self.parent, ROOT)), 4 * 1024 * 1024)
        self.assertEqual(read(expanded, ROOT), read(self.parent, ROOT).replace(OLD.encode(), NEW.encode()))
        self.assertEqual(read(expanded, SHARD), read(transport, SHARD))
        self.assertEqual(obj(expanded, "unchanged"), obj(self.parent, "unchanged"))
        self.assertEqual(set(diff_paths(self.parent, expanded)), {("M", ROOT), ("A", SHARD)})
        self.assertIsNone(mode(expanded, MANIFEST))
        self.assertIsNotNone(mode(transport, MANIFEST))
        self.assertEqual(out("rev-parse", "HEAD"), transport)  # helper never advances the ref

    def test_portfolio(self):
        transport = self.transport(target=PORTFOLIO, shard=False)
        expanded = expand_compaction_transport(self.parent, transport)
        self.assertEqual(diff_paths(self.parent, expanded), [("M", PORTFOLIO)])
        self.assertEqual(read(expanded, PORTFOLIO), b"header\nnew literal record\n")

    def test_stale_base(self):
        with self.assertRaisesRegex(ValueError, "base blob"):
            expand_compaction_transport(self.parent, self.transport(base="0"*40))

    def test_direct_and_literal(self):
        with self.assertRaisesRegex(ValueError, "only its manifest"):
            expand_compaction_transport(self.parent, self.transport(direct=True))

    def test_extra_file(self):
        with self.assertRaisesRegex(ValueError, "only its manifest"):
            expand_compaction_transport(self.parent, self.transport(extra="unexpected.md"))

    def test_no_shard(self):
        with self.assertRaisesRegex(ValueError, "exactly one"):
            expand_compaction_transport(self.parent, self.transport(shard=False))

    def test_wrong_index(self):
        with self.assertRaisesRegex(ValueError, "Unsupported or mixed"):
            expand_compaction_transport(self.parent, self.transport(target="results/complete-solutions.md"))

    def test_unexpected_shard_for_portfolio(self):
        with self.assertRaisesRegex(ValueError, "only the manifest"):
            expand_compaction_transport(self.parent, self.transport(target=PORTFOLIO))

    def test_incomplete_line(self):
        with self.assertRaisesRegex(ValueError, "full-line boundaries"):
            expand_compaction_transport(self.parent, self.transport(edits=[{"old": "literal", "new": "other"}]))

    def test_wrong_reconstructed_hash(self):
        with self.assertRaisesRegex(ValueError, "Reconstructed compaction blob mismatch"):
            expand_compaction_transport(self.parent, self.transport(expected_blob="0"*40))

    def test_manifest_mode(self):
        with self.assertRaisesRegex(ValueError, "new ordinary"):
            expand_compaction_transport(self.parent, self.transport(executable=True))


if __name__ == "__main__":
    unittest.main()
