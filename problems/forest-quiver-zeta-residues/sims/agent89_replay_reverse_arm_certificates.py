#!/usr/bin/env python3
"""Replay pinned reverse-arm norm and same-attachment tie certificates.

This wrapper does not edit the authors' compressed sources. It verifies both the
Git blob SHA of each compressed input and the Git blob SHA of each decompressed
Python source before executing the pinned routines in a temporary directory.
"""
from __future__ import annotations

import gzip
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PINS = {
    "forest_reverse_norm75.py.gz": (
        "1e2e22b0002c60b262a7d285d0a7c97c94228ed8",
        "caa3e358778f9edd243466b11289128652381be4",
    ),
    "forest_sibling_ties75.py.gz": (
        "8814cd3ef53bc38b8465e842f3cc3dd83823bb0c",
        "0436cf6502d3caca9945dd4b063fce0c1c3617dc",
    ),
    "forest_small_sibling75.py.gz": (
        "620430afaa46651ab8c90ce5affb30c9d7016167",
        "93346c7fe06465a340f9549c9d2a2cb506ad7d97",
    ),
}


def git_blob_sha(data: bytes) -> str:
    header = b"blob " + str(len(data)).encode("ascii") + b"\0"
    return hashlib.sha1(header + data).hexdigest()


def materialize(tmp: Path) -> None:
    for name, (compressed_sha, source_sha) in PINS.items():
        compressed = (HERE / name).read_bytes()
        actual_compressed_sha = git_blob_sha(compressed)
        if actual_compressed_sha != compressed_sha:
            raise RuntimeError(
                f"{name}: compressed blob SHA {actual_compressed_sha} != {compressed_sha}"
            )
        source = gzip.decompress(compressed)
        actual_source_sha = git_blob_sha(source)
        if actual_source_sha != source_sha:
            raise RuntimeError(
                f"{name}: decoded source SHA {actual_source_sha} != {source_sha}"
            )
        (tmp / name[:-3]).write_bytes(source)


def run() -> None:
    with tempfile.TemporaryDirectory(prefix="forest-reverse-agent89-") as raw:
        tmp = Path(raw)
        materialize(tmp)

        norm_out = tmp / "norm-a2-a24.json"
        norm = subprocess.run(
            [
                sys.executable,
                str(tmp / "forest_reverse_norm75.py"),
                "--lo", "2", "--hi", "24", "--small", "24",
                "--output", str(norm_out),
            ],
            cwd=tmp,
            check=True,
            text=True,
            capture_output=True,
        )
        norm_result = json.loads(norm_out.read_text())
        expected_profiles = 2_013_265_680
        if norm_result != {
            "lo": 2,
            "hi": 24,
            "small": 24,
            "rows": 2760,
            "profiles": expected_profiles,
            "norm_survivors": [],
            "exact_survivors": [],
        }:
            raise RuntimeError(f"unexpected A=2..24 result: {norm_result}")

        sibling_out = tmp / "sibling-ties-a1-a242.json"
        sibling = subprocess.run(
            [
                sys.executable,
                str(tmp / "forest_sibling_ties75.py"),
                "--lo", "1", "--hi", "242",
                "--output", str(sibling_out),
            ],
            cwd=tmp,
            check=True,
            text=True,
            capture_output=True,
        )
        sibling_result = json.loads(sibling_out.read_text())

        ties_out = tmp / "small-sibling-a1-a8.json"
        ties = subprocess.run(
            [
                sys.executable,
                str(tmp / "forest_small_sibling75.py"),
                "--lo", "1", "--hi", "8",
                "--output", str(ties_out),
            ],
            cwd=tmp,
            check=True,
            text=True,
            capture_output=True,
        )
        tie_rows = json.loads(ties_out.read_text())
        if len(tie_rows) != 8 or any(row.get("exact") for row in tie_rows):
            raise RuntimeError(f"unexpected A=1..8 sibling result: {tie_rows}")

        print(json.dumps({
            "status": "PASS",
            "source_pins": PINS,
            "norm_a2_a24": norm_result,
            "two_sibling_ties_a1_a242": sibling_result,
            "same_attachment_ties_a1_a8": tie_rows,
            "norm_stderr": norm.stderr[-1000:],
            "sibling_stderr": sibling.stderr[-1000:],
            "tie_stderr": ties.stderr[-1000:],
        }, sort_keys=True))


if __name__ == "__main__":
    run()
