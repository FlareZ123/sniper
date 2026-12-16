#!/usr/bin/env python3
"""Reproduce one x-slice of the p=43..101 balanced-skew profile scan."""
from pathlib import Path
import json
import os
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
DATA = HERE / "skew_three_values135.json"
SOURCE = HERE / "skew_four_distinct_agent135.cpp"
PRIMES = (43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101)
EXPECTED_PROFILE_HASH = 2463755447


def profiles_from_data():
    data = json.loads(DATA.read_text())
    certs = (list(data["same"].values()) + list(data["cross"].values())
             + [data["same_opposite"], data["cross_opposite"]]
             + list(data["parametric"]))
    profiles = set()
    for cert in certs:
        q = tuple(cert.get("Q", (6, 7)))
        for v, shift, _ in cert["rows"]:
            profiles.add((int(v), tuple(map(int, shift)), q))
    profiles = sorted(profiles)
    assert len(profiles) == 86, len(profiles)
    assert all(-2 <= value <= 2 for _, shift, _ in profiles for value in shift)
    h = 2166136261
    for v, shift, q in profiles:
        for value in (v, *shift, *q):
            h ^= value & 0xff
            h = (h * 16777619) & 0xffffffff
    assert h == EXPECTED_PROFILE_HASH, (h, EXPECTED_PROFILE_HASH)
    return profiles


def main():
    if len(sys.argv) != 4:
        raise SystemExit(
            "usage: python3 scan_skew_four_distinct_agent135.py <prime> <x_min> <x_max>"
        )
    prime, x_min, x_max = map(int, sys.argv[1:])
    if prime not in PRIMES or x_min < 2 or x_max > prime or x_min >= x_max:
        raise SystemExit(f"invalid prime or x-range: {prime}, [{x_min},{x_max})")
    profiles = profiles_from_data()
    with tempfile.TemporaryDirectory(prefix="skew-four-distinct-") as temp:
        temp = Path(temp)
        include = temp / "profiles.inc"
        include.write_text("\n".join(
            "Profile{%d,{%d,%d,%d,%d},{%d,%d}}," % (v, *d, *q)
            for v, d, q in profiles
        ) + "\n")
        binary = temp / "skew_four_distinct"
        subprocess.run([
            "g++", "-O3", "-march=native", "-fopenmp", "-std=c++20",
            str(SOURCE), "-I", str(temp), "-o", str(binary)
        ], check=True)
        env = os.environ.copy()
        env["OMP_NUM_THREADS"] = env.get("OMP_NUM_THREADS", "4")
        subprocess.run(
            [str(binary), str(prime), str(x_min), str(x_max)],
            check=True, env=env
        )


if __name__ == "__main__":
    main()
