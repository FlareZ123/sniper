#!/usr/bin/env python3
"""Replay all four exhaustive rank-(3,3,3) shards, optionally compare the frozen input."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
DIGEST = "a96504e6bac226a660809fa23bf213e5e1ab64619083ab6cb07c3be1d08db5b3"
EXPECTED = [(33415, 462887, 205), (27585, 149453, 135),
            (32976, 966280, 61), (23127, 111055, 309)]

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--frozen", type=Path, help="frozen zero-double direct endpoint input")
    p.add_argument("--workers", type=int, default=4)
    p.add_argument("--output", type=Path)
    args = p.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        exe = tmp / "kernel3332"
        subprocess.run(["g++", "-std=c++17", "-O3",
                        str(ROOT / "kernel3332.cpp"), "-o", str(exe)], check=True)
        def run(s):
            planes = tmp / f"planes{s}.txt"
            with planes.open("w") as out:
                scan = subprocess.run([str(exe), str(s), "4"], stdout=out,
                                      stderr=subprocess.PIPE, text=True, check=True)
            extension = subprocess.run([str(exe), "extend", str(planes)],
                                       capture_output=True, text=True, check=True)
            print(f"SHARD {s}\n{scan.stderr}{extension.stderr}", flush=True)
            keys = {tuple(map(int, row.split())) for row in extension.stdout.splitlines()}
            n, z, k = EXPECTED[s]
            assert len(planes.read_text().splitlines()) == n
            assert f"END planes {n} z {z} " in extension.stderr
            assert len(keys) == k and all(len(key) == 12 for key in keys)
            return keys
        with ThreadPoolExecutor(max_workers=args.workers) as pool:
            sets = list(pool.map(run, range(4)))
        keys = set().union(*sets)
        assert len(keys) == 710
        result = "".join(" ".join(map(str, key)) + "\n" for key in sorted(keys))
        digest = hashlib.sha256(result.encode()).hexdigest()
        assert digest == DIGEST, (digest, DIGEST)
        if args.frozen:
            data = args.frozen.read_bytes()
            assert hashlib.sha256(data).hexdigest() == "4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376"
            frozen = {tuple(map(int, row.split()[:12])) for row in data.decode().splitlines()}
            assert keys == frozen, (len(keys-frozen), len(frozen-keys))
        if args.output:
            args.output.write_text(result)
        print(f"PASS: {len(keys)} canonical tuples; sha256 {digest}")

if __name__ == "__main__":
    main()
