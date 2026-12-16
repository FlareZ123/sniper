#!/usr/bin/env python3
"""Exhaustive exact check of fixed-defect-agent31.md (default n<=7).
No external dependencies. Usage: python check_fixed_defect.py [max_n].
"""
import math
import itertools
from collections import Counter, defaultdict
from fractions import Fraction
import sys


def partitions(n, minimum=1):
    if n == 0:
        yield ()
    else:
        for i in range(minimum, n+1):
            for q in partitions(n-i, i):
                yield (i,) + q


def cycle_type(p):
    seen = set()
    ls = []
    for i in range(len(p)):
        if i not in seen:
            j, k = i, 0
            while j not in seen:
                seen.add(j)
                k += 1
                j = p[j]
            ls.append(k)
    return tuple(sorted(ls))


def cycle_labels(p):
    g = [-1] * len(p)
    for i in range(len(p)):
        if g[i] < 0:
            j = i
            while g[j] < 0:
                g[j] = i
                j = p[j]
    return g


def conv(a, b):
    c = [0] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def hook(lam):
    p = [1]
    for b in lam:
        p = conv(p, [1] + [0]*(b-1) + [-(-1)**b])
    h = []
    for v in p[:-1]:
        h.append(v - (h[-1] if h else 0))
    assert p[-1] == h[-1]
    return h


def coeffs(alpha):
    c = [1]
    for b in alpha:
        c = conv(c, [1] + [0]*(b-1) + [-1])
    return c


def bc(n, k):
    return math.comb(n, k) if 0 <= k <= n else 0


def falling(n, k):
    return math.prod(n-i for i in range(k))


def gb(n, k):
    return falling(n, k)//math.factorial(k) if k >= 0 else 0


def probability(n, lam, alpha):
    a, K, s = sum(lam), sum(alpha), len(alpha)
    assert 1 <= a < n and 1 <= K <= n
    eps = (-1)**(n+len(lam)-s)
    P = math.prod(math.factorial(b-1) for b in alpha)
    c = coeffs(alpha)
    Q = Fraction(0)
    for j, H in enumerate(hook(lam)):
        U = V = 0
        for B in range(min(K, j)+1):
            for h in range(j-B+1):
                U += c[B]*(-1)**h*gb(1-B, h)*bc(n-B-h, K-B)
                if K-B >= 2:
                    V += c[B]*math.comb(B+h, h)*bc(n-B-h-2, K-B-2)
        Q += Fraction(H, math.comb(n-1, j))*(U+eps*V)
    return Fraction(P, falling(n, K))*Q


def permutation_histogram(n):
    perm = list(itertools.permutations(range(n)))
    sigma = tuple(range(1, n)) + (0,)
    types = {p: cycle_type(p) for p in perm}
    hist = defaultdict(Counter)
    classsize = Counter(types.values())
    for tau in perm:
        pi = tuple(sigma[tau[i]] for i in range(n))
        hist[types[tau]][types[pi]] += 1
    marks = [alpha for K in range(1, n+1) for alpha in partitions(K)]
    events = defaultdict(Counter)
    for p, ty in types.items():
        g = cycle_labels(p)
        for alpha in marks:
            j = 0
            ids = []
            for b in alpha:
                block = g[j:j+b]
                j += b
                if len(set(block)) > 1:
                    break
                ids.append(block[0])
            else:
                if len(set(ids)) == len(ids):
                    events[ty][alpha] += 1
    return hist, classsize, marks, events


def check(max_n=7):
    total = 0
    for n in range(2, max_n+1):
        hist, cs, marks, events = permutation_histogram(n)
        for a in range(1, n):
            for lam in partitions(a):
                mu = tuple(sorted((n-a,) + lam))
                for alpha in marks:
                    expected = sum(Fraction(v, cs[mu])*Fraction(events[ty][alpha], cs[ty])
                                   for ty, v in hist[mu].items())
                    got = probability(n, lam, alpha)
                    assert got == expected, (n, lam, alpha, got, expected)
                    total += 1
        print(n, total)
    return total


if __name__ == "__main__":
    check(int(sys.argv[1]) if len(sys.argv)>1 else 7)
