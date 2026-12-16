#!/usr/bin/env python3
"""Exact rank checks of the explicit spectrum witnesses (not a proof of coverage)."""
from itertools import product
import argparse


def length(p, supports):
    # Zero rows outside the union of support rectangles may be omitted.
    supp = set(supports)
    basis = sorted({(i, j) for a, b in supp
                    for i, j in product(range(a + 1), range(b + 1))})
    idx = {x: i for i, x in enumerate(basis)}
    pivots = {}
    for i, j in basis:
        row = {idx[(a-i, b-j)]: 1 for a, b in supp if i <= a and j <= b}
        while row:
            k = min(row)
            if k not in pivots:
                c = pow(row[k], -1, p)
                pivots[k] = {z: (c*w) % p for z, w in row.items()}
                break
            c = row[k]
            for z, w in pivots[k].items():
                d = (row.get(z, 0) - c*w) % p
                if d:
                    row[z] = d
                else:
                    row.pop(z, None)
    return len(pivots)


def witnesses(p, n, power):
    # power is allowed only at n=p+1 here; n=p uses pth-power-zero class.
    for t in range(n-p+1, n//2+1):
        s = n-t
        base = [(s, t)] + ([(p, 0)] if power else [])
        L = (s+1)*(t+1)
        yield L, base
        if t == n//2:
            continue
        gap = n-2*t-1
        for d in range(1, gap):
            v = 2*t+1+d
            if not power and v >= p:
                # n=p+1: the one remaining increment is even and is
                # attained by a mixed (not pure-pth) perturbation.
                assert n == p+1 and d == gap-1
                yield L+d, base+[(1, n//2+t)]
            else:
                yield L+d, base+[(0, v)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-prime', type=int, default=43)
    a = ap.parse_args()
    tests = 0
    for p in range(3, a.max_prime+1, 2):
        if any(p%d == 0 for d in range(2, int(p**.5)+1)):
            continue
        for n, power in [(p, False), (p+1, False), (p+1, True)]:
            lo = p*(n-p+2)
            hi = (n//2+1)*(n-n//2+1)
            ws = list(witnesses(p, n, power))
            assert [d for d, _ in ws] == list(range(lo, hi+1))
            for expected, supp in ws:
                assert all(i+j <= n and (i < p and j < p or power and (i,j) in [(p,0),(0,p)]) for i,j in supp)
                assert length(p, supp) == expected, (p,n,power,expected,supp)
                tests += 1
    print(f'PASS {tests} exact pairing ranks; every integer in each tested spectrum realized')


if __name__ == '__main__':
    main()
