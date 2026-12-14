#!/usr/bin/env python3
"""Exact binomial-moment tail cuts for maximum-clique intersection profiles.

For a bad outside s-clique S with fewer than k common neighbors in a fixed
maximum clique K of order r, this enumerates valid (p,q) cuts

  L_{p,q} (A_{s,0} - A_{s,k}) <= C(m-t,s-t) (A_{t,0} - A_{t,q}),

where L_{p,q} = max(0, C(s,t) - floor(U_p/C(q,p))) and
U_p = C(r,p) C(s-1,t) + C(k-1,p) C(s-1,t-1).

Only exact integer arithmetic is used. The output is a necessary-condition
library, not a graph-realizability test.
"""
from __future__ import annotations

from math import comb
from typing import Iterator


def cuts(r: int, m: int, s: int, t: int, k: int) -> Iterator[tuple[int, int, int, int, int]]:
    if not (1 <= k <= r and 1 <= t < s and s <= m):
        raise ValueError("require 1 <= k <= r and 1 <= t < s <= m")
    n = comb(s, t)
    for q in range(1, r):
        for p in range(1, q + 1):
            moment = comb(r, p) * comb(s - 1, t) + comb(k - 1, p) * comb(s - 1, t - 1)
            denominator = comb(q, p)
            low = max(0, n - moment // denominator)
            if low:
                yield p, q, moment, denominator, low


def main() -> None:
    r, m, s, t, k = 12, 13, 7, 5, 10
    print(f"parameters r={r} m={m} s={s} t={t} k={k}")
    print(f"extension factor C(m-t,s-t)={comb(m-t, s-t)}")
    print("p q U_p C(q,p) L")
    rows = list(cuts(r, m, s, t, k))
    for p, q, moment, denominator, low in rows:
        print(p, q, moment, denominator, low)
    best = max(rows, key=lambda row: row[-1])
    assert best == (4, 11, 4860, 330, 7), best
    first = next(row for row in rows if row[:2] == (1, 11))
    assert first[-1] == 3
    print(f"best: p={best[0]}, q={best[1]}, L={best[-1]}; first-moment L={first[-1]}")


if __name__ == "__main__":
    main()
