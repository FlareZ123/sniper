#!/usr/bin/env python3
"""Literal group-ring DP and exact integer checks for the mixed-prime theorem.

The classification check uses only counts of subsets and forced singletons;
no Fourier moment formula is used. Complements cover the unreduced sizes.
The binomial audit is corroborative, not a finite premise of the proof.
"""
from itertools import product
from math import gcd, comb
from functools import reduce
import argparse
from check_odd_pgroup_singletons71 import partitions


def prime_factors(n):
    p = 3
    out = []
    while p*p <= n:
        a = 0
        while n % p == 0:
            n //= p
            a += 1
        if a:
            out.append((p, a))
        p += 2
    if n > 1:
        out.append((n, 1))
    return out


def groups(n):
    factors = prime_factors(n)
    if len(factors) < 2:
        return
    for parts in product(*(list(partitions(a)) for p, a in factors)):
        if all(len(pt) == 1 for pt in parts):
            continue  # cyclic group, handled by a separate theorem
        yield tuple(p**a for (p, _), pt in zip(factors, parts) for a in pt)


def literal_group(moduli):
    points = list(product(*(range(d) for d in moduli)))
    ids = {x: i for i, x in enumerate(points)}
    n = len(points)
    half = (n-1)//2
    shifts = [[ids[tuple((a-b) % d for a, b, d in zip(x, u, moduli))]
               for x in points] for u in points[1:]]
    D = [[0]*n for _ in range(half+1)]
    D[0][0] = 1
    for step, sh in enumerate(shifts, 1):
        for k in range(min(step, half), 0, -1):
            row, prev = D[k], D[k-1]
            for i, j in enumerate(sh):
                row[i] += prev[j]
    # The forced singleton count obeys R_u[k](x)=D[k-1](x-u)-R_u[k-1](x-u),
    # by cancellation of the summands in which u is used twice.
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
                    same[k][i] &= row[i] == base[k][i]
            prev = row
        if base is None:
            base = cur
    primes = [q for q, _ in prime_factors(n)]
    p = min(primes)
    d = reduce(gcd, (q-1 for q in primes))
    found = tested = nonempty = 0
    for k in range(2, half+1):
        good_size = k < p or k % ((n-1)//d) == 0
        for x in range(n):
            actual = D[k][x] > 0 and same[k][x]
            predicted = x == 0 and good_size
            assert actual == predicted, (moduli, k, points[x], D[k][x], actual, predicted)
            found += actual
            tested += 1
            nonempty += D[k][x] > 0
    return tested, nonempty, found


def arithmetic(limit=301):
    count = 0
    for p in (3, 5, 7, 11, 13, 17):
        for m in range(p*p, limit+1, 2):
            A = m//p
            B = m-1-A
            for s in range(p, (m-1)//2+1):
                u = s//p
                v = s-u
                V = comb(B, v)
                if s >= m//p:
                    assert V > m, (9,p,m,s)
                    count += 1
                if p >= 5:
                    assert V > m*m > 2*(p-1)*m, (10,p,m,s)
                    count += 1
                    if m >= p*(p+2):
                        assert V > p*m*m, (11,p,m,s)
                        count += 1
                if p == 3 and m >= 33 and s >= 7:
                    assert V > 3*m*m, (12,p,m,s)
                    count += 1
            if m >= p*(p+2):
                assert (p-1)*(m-2) > m-1+(p-1)*(2*p-2), (14,p,m)
                count += 1
                for s in range(2,p):
                    L = comb(m-1,s)
                    T = min(abs(r*(m-1)-(p-1)*s)*L for r in range(p))
                    if s >= 3:
                        assert T > (m-1)*(s*m+p*s+p-1), (13,p,m,s)
                    elif p >= 5:
                        assert T > (m-1)*(2*m+3*p-1), (13,p,m,s)
                    else:
                        assert T > (m-1)*(m+8), (13,p,m,s)
                    count += 1
            if p == 3 and m >= 33:
                assert (m-2)*(m-3) > 3*m+11
                assert comb(m-2,2)>m+11
                assert 2*comb(m-2,3)>m*m+4*m
                assert 5*comb(m-2,3)>m*m+20*m
                count += 4
    for m, M in ((15,16),(21,24),(25,168)):
        assert 2*comb(m-1,3)>M*(m-1)
        assert comb(m-1,3)>2*M
        assert comb(m-2,2)>M
        count += 3
    return count


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--max-order', type=int, default=301)
    ap.add_argument('--arithmetic-limit', type=int, default=301)
    args = ap.parse_args()
    tested = nonempty = found = types = 0
    for n in range(3,args.max_order+1,2):
        for group in groups(n):
            t,c,f = literal_group(group)
            tested += t
            nonempty += c
            found += f
            types += 1
    print(f'PASS {types} noncyclic mixed-prime types, {tested} literal (k,x) parameters, '
          f'{nonempty} nonempty, {found} positive designs; {arithmetic(args.arithmetic_limit)} arithmetic checks')
