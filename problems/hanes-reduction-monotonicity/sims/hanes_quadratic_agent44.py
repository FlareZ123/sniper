#!/usr/bin/env python3
"""Finite diagnostics only; analytic proof covers arbitrary nonmonomial branches."""
from heapq import heappop, heappush
from itertools import combinations
from math import gcd


def apery(gens):
    e = min(gens)
    a = [None] * e
    a[0] = 0
    heap = [(0, 0)]
    while heap:
        val, i = heappop(heap)
        if a[i] != val:
            continue
        for g in gens:
            u = val + g
            j = u % e
            if a[j] is None or u < a[j]:
                a[j] = u
                heappush(heap, (u, j))
    assert all(v is not None for v in a)
    return tuple(a)


def reduction(gens):
    e = min(gens)
    a = apery(gens)
    for q in range(e):
        b = tuple(min(a[(j-g) % e]+g for g in gens) for j in range(e))
        if b == tuple(x+e for x in a):
            return q
        a = b
    raise AssertionError(gens)


def main():
    nr = nt = 0
    for e in range(1, 5):
        seen = set()
        for k in range(e):
            for tail in combinations(range(e+1, 25), k):
                gens = (e,) + tail
                if gcd(*gens) != 1:
                    continue
                a = apery(gens)
                if a in seen:
                    continue
                seen.add(a)
                nr += 1
                rr = reduction(gens)
                for d in range(e + (e % 2 == 0), 41, 2):
                    if d < a[d % e]:
                        continue
                    target = (d,) + tuple(2*g for g in gens)
                    rs = reduction(target)
                    assert min(target) == min(d, 2*e)
                    assert rr <= rs, (gens, d, rr, rs)
                    nt += 1
    witness = (5, 6, 13)
    target = (5, 12, 26)
    assert reduction(witness) == 4 and reduction(target) == 2
    old = (4, 5, 11)
    old_lift = (4, 15, 33)
    assert reduction(old) == 3 and reduction(old_lift) == 2
    print(f"PASS: {nr} distinct semigroups of multiplicity 1..4; {nt} admissible odd-root cases; witnesses 4->2 and prior 3->2")


if __name__ == '__main__':
    main()
