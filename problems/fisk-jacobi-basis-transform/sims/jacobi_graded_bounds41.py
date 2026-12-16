#!/usr/bin/env python3
"""Exact Bernstein error bounds from sorted jacobi_finite_41.cpp polynomial dumps.
Usage: python3 jacobi_graded_bounds41.py /tmp/jacobi41-order- 3 10
Run the C++ checker with this output prefix first. No numerical evaluation.
"""
import ast
import math
import sys
from fractions import Fraction


def threshold(n, path):
    d = n * (n - 1) // 2
    c = math.prod(math.factorial(i) for i in range(n))
    coeff = [[0] * (d + 1) for _ in range(d + 1)]
    leading = {}
    seen = set()
    with open(path, encoding='ascii') as f:
        for line in f:
            exps, v = line.split(':')
            i, j, k, l = ast.literal_eval(exps)
            v = int(v)
            assert all(x >= 0 for x in (i, j, k, l))
            assert (i, j, k, l) not in seen and v != 0
            seen.add((i, j, k, l))
            assert i >= k and j >= l and i+j <= d
            s = d-k-l
            if s == 0:
                assert i == k and j == l
                leading[k] = v
            else:
                for h in range(d-i-j+1):
                    coeff[s][i+h] += abs(v)*math.comb(d-i-j, h)
    assert leading == {k: c*math.comb(d, k) for k in range(d+1)}
    C = [max(Fraction(x, math.comb(d, r)) for r, x in enumerate(row))
         for row in coeff]
    def good(M):
        return sum(x/M**s for s, x in enumerate(C)) < c
    lo, hi = 0, 1
    while not good(hi):
        hi *= 2
    while hi-lo > 1:
        m = (lo+hi)//2
        if good(m):
            hi = m
        else:
            lo = m
    return hi, C[1]/c, C[2]/c if d >= 2 else 0


if __name__ == '__main__':
    prefix, first, last = sys.argv[1:]
    for n in range(int(first), int(last)+1):
        M, C1, C2 = threshold(n, prefix+str(n)+'.txt')
        print(f'order={n} M={M} C1/c={C1} C2/c={C2}')
