#!/usr/bin/env python3
"""Replay new fixed-gap exclusions using the pinned exact rational and two
independent finite-field certificate implementations. No estimated root or
bounded ambient-degree search is accepted as evidence.
"""
import argparse
import hashlib
from pathlib import Path
import subprocess as sp
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
PINS = {
    "fixedgaps_correlated_agent145.py": "c0324149e57cc8b2909e6a962f3e0a1ad29f3f20",
    "fixedgaps_sieve_agent145.cpp": "e8ea37f0422c47a82cb1e76d5ea0450cfce1c661",
    "fixedgaps_verify_agent145.cpp": "ea0eb9bef1a11ed3841e976890c6871dbebb934b",
}
CASES = {
    "4,5": (1000, 500, "cded0661d90fc7b1822254aef8fce8b289ea0d9c2e82f76041c291348c4a0930"),
    "5,4": (2000, 500, "7b6734342fed902bffdb2dee0c092a894d22329de0b4e0740c8d3258715ac4f6"),
}


def run(args, **kw):
    return sp.run([str(x) for x in args], cwd=ROOT, check=True, **kw)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("family", choices=CASES)
    args = parser.parse_args()
    l, m = map(int, args.family.split(","))
    A, q0, expected = CASES[args.family]
    for name, pin in PINS.items():
        data = (ROOT / name).read_bytes()
        header = f"blob {len(data)}\0".encode()
        got = hashlib.sha1(header + data).hexdigest()
        if got != pin:
            raise RuntimeError(f"source pin mismatch: {name}: {got} != {pin}")
    run([sys.executable, ROOT / "fixedgaps_correlated_agent145.py", l, m, A, q0])
    with tempfile.TemporaryDirectory(prefix="scherbak-gap-") as temp:
        t = Path(temp)
        for stem, target in [("sieve", "gen"), ("verify", "verify")]:
            run(["g++", "-std=c++17", "-O3", "-Wall", "-Wextra", "-Werror",
                 ROOT / f"fixedgaps_{stem}_agent145.cpp", "-o", t / target])
        csv = t / "witness.csv"
        with csv.open("wb") as out:
            run([t / "gen", l, m, 1, A-1, 10000], stdout=out)
        data = csv.read_bytes()
        if hashlib.sha256(data).hexdigest() != expected:
            raise RuntimeError("witness hash mismatch")
        if len(data.splitlines()) != A-1:
            raise RuntimeError("incorrect number of witness rows")
        with csv.open("rb") as inp:
            run([t / "verify", l, m, 1, A-1], stdin=inp)
        print(f"PASS family={args.family} first_indices={A-1} sha256={expected}", flush=True)


if __name__ == "__main__":
    main()
