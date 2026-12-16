#!/usr/bin/env python3
"""Regression tests for the MDD artifact summary validator."""
import json
import tempfile
import unittest
from pathlib import Path
from summarize_mdd_artifacts107 import summarize

HASH = "a" * 64
REVISION = "b" * 40


def record(orbit, part, parts, rows=1):
    return {"mask": 4098, "orbit": orbit, "part": f"{part}/{parts}",
            "nrows": rows, "ids_sha256": HASH}


def checked(orbit, part, parts, rows=1):
    return {**record(orbit, part, parts, rows), "status": 20, "actions": 7,
            "mode": "match", "vars": 10, "clauses": 20, "cnf_sha256": HASH,
            "word_sha256": HASH, "lrat_sha256": HASH}


def partition():
    return {
        "mask": 4098, "reps": [4098], "stab": 2, "canonicalI": 2,
        "wi": [1], "we": [2], "marks": [3, 4], "canonical": 3,
        "fixed_collision": 0, "nonforced": 3, "words_sha256": HASH,
        "cases": [
            {"orbit": 11, "canonical": 2, "bad": 0, "remaining": 2, "fixers": 1},
            {"orbit": 22, "canonical": 1, "bad": 0, "remaining": 1, "fixers": 1},
        ],
    }


class SummaryTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        part = partition()
        (self.root / "partition.json").write_text(json.dumps(part), encoding="utf-8")
        (self.root / "partition.npz").write_bytes(b"synthetic partition bytes")
        for shard in range(2):
            d = self.root / f"shard-{shard}"
            d.mkdir()
            (d / "revision.txt").write_text(REVISION + "\n", encoding="ascii")
            (d / "partition.json").write_text(json.dumps(part), encoding="utf-8")
        self.write_shard(0, [record(11, 0, 2), record(22, 0, 1)],
                         [checked(11, 0, 2)], [{**record(22, 0, 1), "status": 0}])
        self.write_shard(1, [record(11, 1, 2)], [checked(11, 1, 2)], [])

    def tearDown(self):
        self.temp.cleanup()

    def write_shard(self, shard, manifest, receipts, unknown):
        d = self.root / f"shard-{shard}"
        for name, value in (("manifest.json", manifest), ("receipts.json", receipts), ("unknown.json", unknown)):
            (d / name).write_text(json.dumps(value), encoding="utf-8")

    def test_partial_summary_has_exact_coverage(self):
        result = summarize(self.root, "49003666648", 4098, 2)
        self.assertEqual(result["extraction_status"], "partial")
        self.assertEqual(result["jobs"], {"manifest": 3, "checker_pass": 2, "unknown": 1,
                                         "unknown_statuses": {"0": 1}})
        self.assertEqual(result["rows"], {"manifest": 3, "checker_pass": 2, "unknown": 1})
        self.assertEqual(result["lrat_receipts"]["recorded_checker_pass_actions"], 14)

    def test_all_jobs_checker_pass(self):
        self.write_shard(0, [record(11, 0, 2), record(22, 0, 1)],
                         [checked(11, 0, 2), checked(22, 0, 1)], [])
        result = summarize(self.root, "49003666648", 4098, 2)
        self.assertEqual(result["extraction_status"], "all-jobs-have-recorded-checker-pass")
        self.assertEqual(result["jobs"]["unknown"], 0)

    def test_missing_classification_is_rejected(self):
        self.write_shard(0, [record(11, 0, 2), record(22, 0, 1)], [checked(11, 0, 2)], [])
        with self.assertRaisesRegex(ValueError, "exactly one classification"):
            summarize(self.root, "49003666648", 4098, 2)

    def test_inconsistent_revision_is_rejected(self):
        (self.root / "shard-1" / "revision.txt").write_text("c" * 40, encoding="ascii")
        with self.assertRaisesRegex(ValueError, "do not share one source revision"):
            summarize(self.root, "49003666648", 4098, 2)

    def test_wrong_deterministic_shard_is_rejected(self):
        self.write_shard(0, [record(11, 0, 2), record(11, 1, 2), record(22, 0, 1)],
                         [checked(11, 0, 2), checked(11, 1, 2)], [{**record(22, 0, 1), "status": 0}])
        self.write_shard(1, [], [], [])
        with self.assertRaisesRegex(ValueError, "expected deterministic shard"):
            summarize(self.root, "49003666648", 4098, 2)

    def test_partition_totals_are_checked(self):
        part = partition()
        part["nonforced"] = 4
        (self.root / "partition.json").write_text(json.dumps(part), encoding="utf-8")
        for shard in range(2):
            (self.root / f"shard-{shard}" / "partition.json").write_text(json.dumps(part), encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "partition totals disagree"):
            summarize(self.root, "49003666648", 4098, 2)


if __name__ == "__main__":
    unittest.main()
