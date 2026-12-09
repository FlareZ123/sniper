#!/usr/bin/env python3
"""Exhaustively check the composite-modulus residue-scan extremum through a bound."""
import argparse


def scan_index(p: int, r: int) -> int:
    target = (r * r - r - 1) % p
    for i in range(p):
        j = (target - i * r) % p
        if j <= i:
            return i
    raise AssertionError((p, r))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-modulus", type=int, default=300)
    args = parser.parse_args()
    if args.max_modulus < 3:
        raise SystemExit("--max-modulus must be at least 3")
    for p in range(3, args.max_modulus + 1):
        m = p // 2
        values = [scan_index(p, r) for r in range(1, p - 1)]
        assert max(values) == m, (p, max(values), m)
        assert scan_index(p, 1) == m, (p, scan_index(p, 1), m)
    print(f"PASS: all nonendpoint residues for p=3..{args.max_modulus}; "
          "r=1 attains floor(p/2)")


if __name__ == "__main__":
    main()
