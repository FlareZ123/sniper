#!/usr/bin/env python3
"""Finite exact checks supplementary to proof.md, not the unbounded proof."""
from __future__ import annotations
import argparse

def add(a: list[int], b: list[int]) -> list[int]:
    out = [0] * max(len(a), len(b))
    for i, v in enumerate(a):
        out[i] += v
    for i, v in enumerate(b):
        out[i] += v
    return out

def scaled_shift(a: list[int], factor: int, shift: int = 0) -> list[int]:
    return [0] * shift + [factor * v for v in a]

def trim(a: list[int]) -> list[int]:
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a

def r_rows(limit: int) -> list[list[int]]:
    rows = [[1]]
    for n in range(1, limit + 1):
        rows.append(add(rows[n - 1], [0] + rows[n // 2]))
    return rows

def m_rows(limit: int) -> list[list[int]]:
    rows = [[1]]
    for n in range(1, limit + 1):
        row = [1] + [0] * (n - 1) + [1]
        for k in range(1, n):
            row[k] = sum(rows[n - 1][i] * rows[i][k - 1]
                         for i in range(k - 1, n))
        rows.append(row)
    return rows

def main(max_m: int) -> None:
    assert max_m >= 0
    rows = r_rows(1 << (max_m + 1))
    m = m_rows(max_m + 2)
    inclusive_count = 0
    target_count = 0
    for n, row in enumerate(rows):
        assert row[0] == 1
        assert len(row) == n.bit_length() + 1
    for level in range(max_m + 1):
        base = 1 << level
        assert rows[base][-1] == 1
        assert rows[base][::-1] == m[level + 1], ("M row", level)
        for remainder in range(base + 1):
            rhs = [0]
            for k, coefficient in enumerate(rows[remainder]):
                kernel = rows[1 << max(level - k, 0)]
                rhs = add(rhs, scaled_shift(kernel, coefficient, k))
            assert trim(rhs) == rows[base + remainder], (
                "inclusive lemma", level, remainder)
            inclusive_count += 1
            if remainder < base:
                rhs_q = [0]
                for k, coefficient in enumerate(rows[remainder]):
                    rhs_q = add(rhs_q, scaled_shift(
                        rows[1 << (level - k)][::-1], coefficient))
                assert trim(rhs_q) == rows[base + remainder][::-1], (
                    "Q translation", level, remainder)
                target_count += 1
    for n in range(max_m + 2):
        rhs = [1]
        for i, coefficient in enumerate(m[n]):
            rhs = add(rhs, scaled_shift(m[i], coefficient, 1))
        assert rhs == m[n + 1], ("P recurrence", n)
    assert rows[13][::-1] == [14, 44, 42, 13, 1] if len(rows) > 13 else True
    print(f"PASS: inclusive lemma at {inclusive_count} dyadic pairs; "
          f"target translation at {target_count} pairs; "
          f"M rows 1..{max_m + 1}; boundary row recurrence 0..{max_m + 1}.")
    print("These finite checks supplement the induction proof; they do not "
          "establish an unbounded claim by themselves.")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-m", type=int, default=12)
    main(parser.parse_args().max_m)
