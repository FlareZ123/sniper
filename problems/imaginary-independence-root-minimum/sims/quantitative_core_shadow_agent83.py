#!/usr/bin/env python3
"""Exact binomial-moment tail cuts for maximum-clique intersection profiles.

For a bad outside s-clique S with fewer than k common neighbors in a fixed
maximum clique K of order r, this enumerates valid (p,q) cuts

  L_{p,q} (A_{s,0} - A_{s,k}) <= C(m-t,s-t) (A_{t,0} - A_{t,q}),

where L_{p,q} = max(0, C(s,t) - floor(U_p/C(q,p))) and
U_p = C(r,p) C(s-1,t) + C(k-1,p) C(s-1,t-1).

Since K is maximum and T is a nonempty outside t-clique, q is restricted to
q <= r-t; larger thresholds are trivial (all T already lie below q).
Only exact integer arithmetic is used.
"""
from __future__ import annotations

from math import comb
from typing import Iterator


def cuts(r: int, m: int, s: int, t: int, k: int) -> Iterator[tuple[int, int, int, int, int]]:
    if not (1 <= k <= r and 1 <= t < s <= m and s <= r):
        raise ValueError("require 1 <= k <= r and 1 <= t < s <= min(m,r)")
    n = comb(s, t)
    for q in range(1, r - t + 1):
        for p in range(1, q + 1):
            moment = comb(r, p) * comb(s - 1, t) + comb(k - 1, p) * comb(s - 1, t - 1)
            denominator = comb(q, p)
            low = max(0, n - moment // denominator)
            if low:
                yield p, q, moment, denominator, low


def get_cut(r: int, m: int, s: int, t: int, k: int, p: int, q: int) -> tuple[int, int, int, int, int]:
    if not (1 <= p <= q <= r - t):
        raise ValueError("require 1 <= p <= q <= r-t for a nontrivial maximum-clique threshold")
    moment = comb(r, p) * comb(s - 1, t) + comb(k - 1, p) * comb(s - 1, t - 1)
    denominator = comb(q, p)
    low = max(0, comb(s, t) - moment // denominator)
    return p, q, moment, denominator, low


def order_n_improvements(n_vertices: int, r_min: int = 10) -> tuple[int, dict[int, int], dict[int, int], int]:
    """Sweep all nontrivial clique-profile parameters for a fixed order."""
    total = 0
    by_r: dict[int, int] = {}
    by_p: dict[int, int] = {}
    max_gain = 0
    for r in range(r_min, n_vertices):
        m = n_vertices - r
        for s in range(2, min(r, m) + 1):
            for t in range(1, s):
                n = comb(s, t)
                for k in range(1, r - s + 2):
                    for q in range(2, r - t + 1):
                        vals = []
                        for p in range(1, q + 1):
                            moment = comb(r, p) * comb(s - 1, t) + comb(k - 1, p) * comb(s - 1, t - 1)
                            vals.append(max(0, n - moment // comb(q, p)))
                        best = max(vals[1:], default=0)
                        if best > vals[0]:
                            p = 2 + vals[1:].index(best)
                            total += 1
                            by_r[r] = by_r.get(r, 0) + 1
                            by_p[p] = by_p.get(p, 0) + 1
                            max_gain = max(max_gain, best - vals[0])
    return total, by_r, by_p, max_gain


def main() -> None:
    print("Order-25 first-moment example: r=12,m=13,s=7,t=5,k=1,q=4")
    print("p=1:", get_cut(12, 13, 7, 5, 1, 1, 4))
    print("p=2:", get_cut(12, 13, 7, 5, 1, 2, 4))

    print("Order-24 slices: (r,m,s,t,k,q), p=1 then p=2")
    examples = [
        (14, 10, 7, 6, 4, 8, (3, 4)),
        (16, 8, 8, 7, 4, 9, (4, 5)),
        (17, 7, 7, 6, 4, 11, (4, 5)),
    ]
    for r, m, s, t, k, q, expected in examples:
        one = get_cut(r, m, s, t, k, 1, q)[-1]
        two = get_cut(r, m, s, t, k, 2, q)[-1]
        assert (one, two) == expected, ((r, m, s, t, k, q), one, two)
        print((r, m, s, t, k, q), "L1=", one, "L2=", two)

    expected = {23: (183, {2: 176, 3: 7}, 1), 24: (246, {2: 234, 3: 12}, 1),
                25: (340, {2: 322, 3: 18}, 1), 26: (460, {2: 435, 3: 24, 4: 1}, 1),
                27: (608, {2: 572, 3: 33, 4: 3}, 2)}
    for order, (count, p_counts, gain) in expected.items():
        total, by_r, by_p, max_gain = order_n_improvements(order)
        assert (total, by_p, max_gain) == (count, p_counts, gain), (order, total, by_p, max_gain)
        print(f"full n={order}, r=10..{order-1} parameter sweep:", total, "improvements")
        print("by r:", by_r)
        print("by p:", by_p, "maximum multiplier gain:", max_gain)


if __name__ == "__main__":
    main()
