#!/usr/bin/env python3
"""Audit the row-multiplicity obstruction to eight pair-sum edges."""
from __future__ import annotations
import argparse
from collections import Counter
from pathlib import Path


EXPECTED = {16: 2841, 17: 4368}


def allows_maximum(row_word: str) -> bool:
    counts = Counter(row_word)
    n = len(row_word)
    if n == 16:
        return all(v % 2 == 0 for v in counts.values())
    if n == 17:
        return counts.get("0", 0) % 2 == 1 and all(
            v % 2 == 0 for key, v in counts.items() if key != "0")
    raise SystemExit(f"unsupported row-word length {n}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--shapes", type=Path, required=True)
    args = ap.parse_args()
    total, possible, impossible = 0, [], []
    order = None
    for line in args.shapes.read_text().splitlines():
        fields = line.split()
        if not fields or fields[0].startswith("#"):
            continue
        if len(fields) != 4:
            raise SystemExit(f"malformed shape row: {line!r}")
        ident, _t, _lens, row_word = fields
        if order is None:
            order = len(row_word)
        if len(row_word) != order:
            raise SystemExit("mixed shape orders in one input")
        total += 1
        (possible if allows_maximum(row_word) else impossible).append(int(ident))
    if order not in EXPECTED or total != EXPECTED[order]:
        raise SystemExit(f"expected {EXPECTED} shapes by order; got n={order}, count={total}")
    print(f"ORDER {order}: {len(possible)} / {total} shapes can support 8 pair-sum edges")
    print(f"ORDER {order}: {len(impossible)} shapes force at most 7 pair-sum edges")
    if len(impossible) < 20:
        print("FORCED-AT-MOST-7 IDS:", ",".join(map(str, impossible)))


if __name__ == "__main__":
    main()
