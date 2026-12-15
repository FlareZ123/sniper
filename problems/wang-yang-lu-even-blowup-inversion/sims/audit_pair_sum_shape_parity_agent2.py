#!/usr/bin/env python3
"""Audit the row-multiplicity obstruction to eight pair-sum edges."""
from __future__ import annotations
import argparse
from collections import Counter
from pathlib import Path


def allows_maximum(row_word: str) -> bool:
    counts = Counter(row_word)
    if len(row_word) == 16:
        return all(v % 2 == 0 for v in counts.values())
    if len(row_word) == 17:
        return counts.get("0", 0) % 2 == 1 and all(
            v % 2 == 0 for key, v in counts.items() if key != "0")
    return True


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--shapes", type=Path, required=True)
    args = ap.parse_args()
    total, possible, impossible = 0, [], []
    for line in args.shapes.read_text().splitlines():
        fields = line.split()
        if not fields or fields[0].startswith("#"):
            continue
        if len(fields) != 4:
            raise SystemExit(f"malformed shape row: {line!r}")
        ident, _t, _lens, row_word = fields
        total += 1
        (possible if allows_maximum(row_word) else impossible).append(int(ident))
    if total != 2841:
        raise SystemExit(f"expected 2841 pinned normalized shapes, found {total}")
    print(f"PAIR-SUM EXTREMAL PARITY: {len(possible)} / {total} shapes can support 8 edges")
    print(f"PAIR-SUM EXTREMAL PARITY: {len(impossible)} shapes force at most 7 edges")
    print("FORCED-AT-MOST-7 IDS:", ",".join(map(str, impossible)))


if __name__ == "__main__":
    main()
