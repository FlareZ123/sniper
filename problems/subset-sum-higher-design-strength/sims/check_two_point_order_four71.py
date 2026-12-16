#!/usr/bin/env python3
"""Exact incidence DP for the |2G|=2 classification, in reduced sizes."""
from itertools import combinations
from functools import reduce
from math import comb
import argparse


def expected(s, a, k, x):
    n = 4 << s
    if k == 2:
        return a in (1, 4) and x == a
    if a == 2:
        return k % 2 == 1 and (x in (0, 2) or (k == n//2-1 and x % 2 == 1))
    return s == 1 and a == 4 and k == 3 and x in (2, 6)


def check(s, a):
    n = 4 << s
    K = n//2 - 1
    U = [y for y in range(n) if y not in (0, a)]
    add = lambda x, y: ((x ^ y) & ~3) | ((x+y) & 3)
    neg = lambda x: (x & ~3) | (-x & 3)
    shifts = [[add(x, neg(y)) for x in range(n)] for y in U]
    p = [[0]*n for _ in range(K+1)]
    p[0][0] = 1
    for shift in shifts:
        for k in range(K, 0, -1):
            prev = p[k-1]
            row = p[k]
            for x, z in enumerate(shift):
                row[x] += prev[z]
    good = [[v > 0 for v in row] for row in p]
    for y, shift in zip(U, shifts):
        inc = [0]*n
        for k in range(1, K+1):
            prev = p[k-1]
            inc = [prev[z]-inc[z] for z in shift]
            assert min(inc) >= 0
            if k >= 2:
                for x in range(n):
                    good[k][x] &= (n-2)*inc[x] == k*p[k][x]
        if n == 8:
            for k in range(2, K+1):
                direct = [0]*n
                for B in combinations(U,k):
                    if y in B:
                        direct[reduce(add,B,0)] += 1
                tmp = [0]*n
                for j in range(1,k+1):
                    tmp = [p[j-1][z]-tmp[z] for z in shift]
                assert direct == tmp
    positives = 0
    for k in range(2, K+1):
        assert sum(p[k]) == comb(n-2,k)
        for x in range(n):
            assert good[k][x] == expected(s,a,k,x), (s,a,k,x,p[k][x],good[k][x])
            positives += good[k][x]
    return (K-1)*n, positives


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-s',type=int,default=5)
    args = parser.parse_args()
    total = positives = 0
    for s in range(1,args.max_s+1):
        for a in (1,2,4):
            t,p = check(s,a)
            total += t
            positives += p
        print(f's={s}, n={4<<s}: PASS',flush=True)
    print(f'PASS {total} reduced size/sum/direction parameters, {positives} positive designs')
