#!/usr/bin/env python3
"""Shard the exact n=14, max-degree-2 moment-profile census."""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent))
from sun_moment_criterion10 import profiles, criterion

SHARDS = 16
TOTAL = 160

def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: sun_moment_n14_agent10.py SHARD")
    shard = int(sys.argv[1])
    if not 0 <= shard < SHARDS:
        raise SystemExit("shard out of range")
    representatives = list(profiles(14, 2))
    if len(representatives) != TOTAL:
        raise AssertionError(f"expected {TOTAL} dihedral profiles, got {len(representatives)}")
    checked = 0
    for index in range(shard, TOTAL, SHARDS):
        profile = representatives[index]
        verdict = criterion(profile)
        if not isinstance(verdict, str) or verdict == "small":
            raise AssertionError(f"unexcluded profile {index}: {profile}: {verdict}")
        checked += 1
        print(f"shard={shard} profile={index} degrees={profile} certificate={verdict}", flush=True)
    expected = len(range(shard, TOTAL, SHARDS))
    if checked != expected:
        raise AssertionError(f"checked {checked}, expected {expected}")
    print(f"PASS shard={shard}/{SHARDS} checked={checked}/{TOTAL}", flush=True)

if __name__ == "__main__":
    main()
