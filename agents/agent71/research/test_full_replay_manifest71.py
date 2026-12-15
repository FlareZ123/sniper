#!/usr/bin/env python3
"""Fail-closed audit of the complete C10^4 Davenport replay shard manifest.

This checks the *coverage contract* before any expensive Lean jobs start:
the one-double and zero-double source rows must each be partitioned exactly
once, with immutable input pins and a push-only workflow on this identity's
reusable CI branch.
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
WORKFLOW = ROOT / ".github/workflows/agent71-davenport-full-replay.yml"
RUNNER = ROOT / "agents/agent71/research/run_full_replay71.py"

EXPECTED = {
    "one": {
        "count": 256,
        "artifact": "16392962836",
        "zip": "1281beef55d535e02f0ef0ec7bb031ef0b7c8a8962513fb7abc429c11acd85e0",
        "pairs": "2379c5d3994cd1c7b38814592bbcfb60f643d3f691be8a319c8e9af6a9292c11",
        "direct": "4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82",
    },
    "zero": {
        "count": 710,
        "artifact": "16393792973",
        "zip": "6b51494fff6e9967742a07f33e523d36acb87e2a85d607a207f9ced8d0695a79",
        "pairs": "e4315953ed3b47fb2ba368b6a3453070999b0be20f071ce5e9368823974afbee",
        "direct": "4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376",
    },
}

ROW = re.compile(
    r"- \\{lane: (one|zero), start: (\\d+), end: (\\d+), "
    r"count: (\\d+), artifact: (\\d+), zip: ([0-9a-f]{64}), "
    r"pairs: ([0-9a-f]{64}), direct: ([0-9a-f]{64})\\}"
)


def main() -> None:
    workflow = WORKFLOW.read_text(encoding="utf-8")
    runner = RUNNER.read_text(encoding="utf-8")

    assert re.search(r"(?m)^on:\\n  push:\\n    branches:\\n      - ci/agent71$", workflow), (
        "workflow must be push-only on ci/agent71"
    )
    assert "workflow_dispatch:" not in workflow
    assert "agents/agent71/research/test_full_replay_manifest71.py" in workflow
    assert "SOURCE_REVISION: 07eaea87b75391ff2e2364a2cd676a671c8ea539" in workflow
    assert "max-parallel: 8" in workflow
    assert "needs: preflight" in workflow

    rows = []
    for match in ROW.finditer(workflow):
        lane, start, end, count, artifact, zip_sha, pair_sha, direct_sha = match.groups()
        rows.append({
            "lane": lane, "start": int(start), "end": int(end), "count": int(count),
            "artifact": artifact, "zip": zip_sha, "pairs": pair_sha, "direct": direct_sha,
        })
    assert len(rows) == 16, f"expected 16 replay shards, found {len(rows)}"

    for lane, expected in EXPECTED.items():
        shards = sorted((r for r in rows if r["lane"] == lane), key=lambda r: r["start"])
        assert len(shards) == 8, f"{lane}: expected 8 shards, found {len(shards)}"
        cursor = 0
        for shard in shards:
            assert shard["start"] == cursor, f"{lane}: gap/overlap at row {cursor}: {shard}"
            assert shard["end"] > shard["start"]
            assert shard["count"] == expected["count"]
            for field in ("artifact", "zip", "pairs", "direct"):
                assert shard[field] == expected[field], f"{lane}: inconsistent {field} pin"
            cursor = shard["end"]
        assert cursor == expected["count"], f"{lane}: covered [0,{cursor}), expected [0,{expected['count']})"

    for required in (
        "lean", "--trust=0", "--error=hasSorry", "DavenportJoined2_",
        "no_atom", "check_axioms", "expected-count", "source-revision",
    ):
        assert required in runner, f"replay runner missing strict check: {required}"

    print("PASS: 966 source rows partitioned exactly once across 16 immutable-input shards")
    print("PASS: one-double [0,256), zero-double [0,710); strict Lean and axiom audits retained")


if __name__ == "__main__":
    main()
