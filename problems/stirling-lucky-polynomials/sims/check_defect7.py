#!/usr/bin/env python3
"""Exact row checks and optional CRT reconstruction for defect7.cpp."""
import argparse
import math
from pathlib import Path


def rows(path):
    for line in Path(path).read_text().splitlines():
        tag, values = line.split(":")
        yield tuple(map(int, tag.split())), list(map(int, values.split()))


def check(n, a):
    assert len(a) == n + 1 and all(v >= 0 for v in a)
    assert sum(a) == math.prod(range(1, 2*n, 2))
    assert a[n] == math.comb(2*n, n)//(n+1)
    if n:
        assert a[0] == 0 and a[1] == math.factorial(n-1)
        assert all(v > 0 for v in a[1:])
    for k in range(2, n):
        assert a[k]**2*(k-1)*(n-k) > a[k-1]*a[k+1]*k*(n-k+1), (n,k)
    print(f"n={n}: exact identities and strict ULC after q PASS", file=__import__('sys').stderr)


def reconstruct(path):
    data = list(rows(path))
    assert data
    n = data[0][0][0]
    result = [0]*(n+1)
    modulus = 1
    for (m,p), a in data:
        assert m == n and len(a) == n+1 and all(0 <= v < p for v in a)
        assert math.gcd(modulus, p) == 1
        inv = pow(modulus, -1, p)
        result = [x+modulus*((v-x)*inv%p) for x,v in zip(result,a)]
        modulus *= p
    bound = math.prod(range(1,2*n,2))
    assert modulus > bound and max(result) <= bound
    for (_,p), a in data:
        assert [x%p for x in result] == a
    check(n,result)
    print(f"{n}:",*result)


if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('paths',nargs='+')
    parser.add_argument('--crt',action='store_true')
    args=parser.parse_args()
    for path in args.paths:
        if args.crt:
            reconstruct(path)
        else:
            for (n,), a in rows(path): check(n,a)
