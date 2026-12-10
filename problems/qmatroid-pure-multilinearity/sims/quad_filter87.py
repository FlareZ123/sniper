#!/usr/bin/env python3
"""Filter exact local witness lines to bottom spaces other than GF(16)."""
import collections
import sys


def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & 256:
            a ^= 283
    return z


def power(a, n):
    z = 1
    while n:
        if n & 1:
            z = mul(z, a)
        n >>= 1
        a = mul(a, a)
    return z


def span(basis):
    s = [0]
    for b in basis:
        s += [x ^ b for x in s]
    return s


f16 = {x for x in range(256) if power(x, 16) == x}
assert len(f16) == 16
count = collections.Counter()
for filename in sys.argv[1:]:
    with open(filename) as f:
        for line in f:
            w = line.split()
            assert len(w) == 11 and w[0] == 'WIT' and w[2] == 'P' and w[7] == 'F'
            a = int(w[1])
            b = tuple(map(int, w[3:7]))
            assert b[0] == 1 and len(set(span(b))) == 16
            is16 = set(b) <= f16
            count[a, is16, b] += 1
            if not is16:
                print(line.rstrip())
for k, n in sorted(count.items()):
    print(k, n, file=sys.stderr)
