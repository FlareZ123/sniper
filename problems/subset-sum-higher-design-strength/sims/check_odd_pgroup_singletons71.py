#!/usr/bin/env python3
"""Independent literal group-ring DP; no character formula used in design test."""
from itertools import product
from math import comb
import argparse


def partitions(n, lower=1):
    if n == 0:
        yield ()
    for first in range(lower, n + 1):
        for tail in partitions(n - first, first):
            yield (first,) + tail


def literal_group(p, exponents):
    moduli = [p**a for a in exponents]
    points = list(product(*(range(d) for d in moduli)))
    ids = {x: i for i, x in enumerate(points)}
    n = len(points)
    half = (n - 1)//2
    shifts = [[ids[tuple((a-b) % d for a, b, d in zip(x, u, moduli))]
               for x in points] for u in points[1:]]
    # D[k][x] counts literal k-subsets of the punctured group of sum x.
    D = [[0]*n for _ in range(half+1)]
    D[0][0] = 1
    for step, sh in enumerate(shifts, 1):
        for k in range(min(step, half), 0, -1):
            row, prev = D[k], D[k-1]
            for i, j in enumerate(sh):
                row[i] += prev[j]
    # Divide the literal group-ring polynomial by (1+z X^u), then
    # multiply by z X^u.  R_u[k](x) = D[k-1](x-u)-R_u[k-1](x-u).
    same = [[True]*n for _ in range(half+1)]
    base = None
    for sh in shifts:
        prev = [0]*n
        cur = [[0]*n]
        for k in range(1, half+1):
            row = [D[k-1][j]-prev[j] for j in sh]
            assert min(row) >= 0
            cur.append(row)
            if base is not None:
                for i in range(n):
                    same[k][i] &= (row[i] == base[k][i])
            prev = row
        if base is None:
            base = cur
    tested = positives = nonempty = 0
    for k in range(2, half+1):
        size_good = max(exponents) == 1 or k < p or k % ((n-1)//(p-1)) == 0
        for x in range(n):
            is_design = D[k][x] > 0 and same[k][x]
            expected = x == 0 and size_good
            assert is_design == expected, (p, exponents, k, points[x], D[k][x], is_design, expected)
            tested += 1
            nonempty += D[k][x] > 0
            positives += is_design
    return tested, positives, nonempty


def dominance():
    count = 0
    for p in (3,5,7,11,13,17,19,23,29,31):
        m = p*p
        while m <= 5000:
            for s in range(p, (m-1)//2+1):
                if p == 3 and s < 7:
                    continue
                if p == 3 and m < 27:
                    continue
                A, u = m//p, s//p
                B, v = m-1-A, s-u
                # The only comparison used for the large-s proof, via one
                # Vandermonde summand.  No binomial ratio cancellation.
                assert comb(B,v)*(p-1) > p*m*(m-1), (p,m,s)
                count += 1
            m *= p
    for m in (27,81,243,729,2187):
        for s in range(3,7):
            assert 4*s < m-1
            lower = 2*comb(m-2,s-1)
            if s == 3:
                upper = 4*m + 11*max(1,m//3-2)
            else:
                upper = 2*m*max(1,m//3-2) + 2*m + 20*max(1,comb(m//3-2,2))
            assert lower > upper,(m,s)
            count += 1
    return count


if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-order',type=int,default=125)
    args=ap.parse_args()
    tested=positives=nonempty=types=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        ell=2
        while p**ell <= args.max_order:
            for exponents in partitions(ell):
                if len(exponents)<2:
                    continue
                t,b,c=literal_group(p,exponents)
                tested+=t;positives+=b;nonempty+=c;types+=1
            ell+=1
    print(f'PASS {types} noncyclic types, {tested} literal (k,x) parameters, {nonempty} nonempty, {positives} positive 1-designs; {dominance()} dominance checks')
