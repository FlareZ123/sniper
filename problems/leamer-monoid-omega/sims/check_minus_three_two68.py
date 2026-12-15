#!/usr/bin/env python3
"""Exact regression for the p=3h-1, numerator -3 modular-record lemma."""

def error(p: int, j: int) -> int:
    return (3 * j) % p

def records(p: int) -> list[int]:
    out = []
    best = p
    for j in range(1, p + 1):
        e = error(p, j)
        if e < best:
            out.append(j)
            best = e
    return out

def check() -> tuple[int, int]:
    cases = positions = 0
    for h in range(3, 5001):
        p = 3 * h - 1
        assert records(p) == [1, h, p], (h, records(p))
        for j in range(1, p + 1):
            e = error(p, j)
            if j < h:
                assert e == 3 * j
            elif j == h:
                assert e == 1
            elif j < p:
                assert e >= 2
            else:
                assert e == 0
            cases += 1
        positions += 3
    return cases, positions

if __name__ == "__main__":
    cases, positions = check()
    print(f"PASS: {cases:,} exact residues; {positions:,} strict-record positions; h=3..5000")
