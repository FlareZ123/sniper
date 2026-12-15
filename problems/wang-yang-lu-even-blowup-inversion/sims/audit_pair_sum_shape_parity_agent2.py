#!/usr/bin/env python3
"""Audit the row-multiplicity obstructions to 8- and 7-edge pair matchings."""
from __future__ import annotations
import argparse
from collections import Counter
from pathlib import Path

EXPECTED = {16: 2841, 17: 4368}
EXPECTED_EIGHT = {16: 0, 17: 0}
EXPECTED_SEVEN = {16: 2626, 17: 4368}


def odd_type_mask(row_word: str) -> int:
    counts = Counter(row_word)
    return sum(1 << t for t, ch in enumerate("0123456789abcdef")
               if counts.get(ch, 0) % 2)


def allows_eight_edges(row_word: str) -> bool:
    odd = odd_type_mask(row_word)
    n = len(row_word)
    return odd == 0 if n == 16 else odd == 1


def allows_seven_edges(row_word: str) -> bool:
    n = len(row_word)
    if n not in (16, 17):
        raise SystemExit(f"unsupported row-word length {n}")
    singleton_count = n - 14
    odd = odd_type_mask(row_word)
    if odd.bit_count() <= singleton_count:
        return True
    for delta in range(1, 16):
        shifted = 0
        for t in range(16):
            if (odd >> t) & 1:
                shifted |= 1 << (t ^ delta)
        if (odd ^ shifted).bit_count() <= 2 * singleton_count:
            return True
    return False


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--shapes", type=Path, required=True)
    args = ap.parse_args()
    total = eight = seven = 0
    order = None
    for line in args.shapes.read_text().splitlines():
        fields = line.split()
        if not fields or fields[0].startswith("#"):
            continue
        if len(fields) != 4:
            raise SystemExit(f"malformed shape row: {line!r}")
        _ident, _t, _lens, row_word = fields
        if order is None:
            order = len(row_word)
        if len(row_word) != order:
            raise SystemExit("mixed shape orders in one input")
        total += 1
        eight += allows_eight_edges(row_word)
        seven += allows_seven_edges(row_word)
    if order not in EXPECTED or total != EXPECTED[order]:
        raise SystemExit(f"expected {EXPECTED} shapes by order; got n={order}, count={total}")
    if eight != EXPECTED_EIGHT[order] or seven != EXPECTED_SEVEN[order]:
        raise SystemExit(f"unexpected parity census: n={order}, eight={eight}, seven={seven}")
    print(f"ORDER {order}: {eight}/{total} shapes pass the eight-edge parity condition")
    print(f"ORDER {order}: {seven}/{total} shapes are not ruled out at seven edges")
    print(f"ORDER {order}: {total-seven}/{total} shapes force at most six edges")


if __name__ == "__main__":
    main()
