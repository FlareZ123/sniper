"""Exact independent check of the affine-subspace sum classification."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import comb
import sys

def flats(k):
    n = 1 << k
    spaces = {frozenset({0})}
    frontier = spaces.copy()
    while frontier:
        new = set()
        for w in frontier:
            for v in range(n):
                if v not in w:
                    new.add(w | frozenset(x ^ v for x in w))
        frontier = new - spaces
        spaces |= new
    return sorted({frozenset(x ^ v for x in w) for w in spaces for v in range(n)},
                  key=lambda a: (len(a), tuple(sorted(a))))

def direction(s):
    a = min(s)
    return frozenset(x ^ a for x in s)

def prediction(s, t):
    p, q = len(s), len(t)
    assert p <= q
    if s == t:
        return p == 1
    if p == q:
        i = len(s & t)
        if i:
            return 2 * i != p
        return 2 * len(direction(s) & direction(t)) < p
    if s & t:
        return True
    return not (q == 2*p and direction(s) <= direction(t))

def gaussian(k, a):
    if not 0 <= a <= k:
        return 0
    f = Fraction(1)
    for i in range(a):
        f *= Fraction((1 << (k-i))-1, (1 << (a-i))-1)
    assert f.denominator == 1
    return f.numerator

def N(k, a):
    return gaussian(k,a) * (1 << (k-a)) if 0 <= a <= k else 0

def predicted_count(k):
    m = sum(N(k,a) for a in range(k+1))
    par = sum(gaussian(k,a)*comb(1 << (k-a),2) for a in range(k+1))
    h = sum(N(k,a-1)*comb((1 << (k-a+1))-1,2) for a in range(1,k+1))
    c = sum(3*gaussian(k,a-1)*(comb(1 << (k-a+1),4)-N(k-a+1,2))
            for a in range(1,k+1))
    return m, 1 << k, comb(m,2)-par-2*h-c

def check(k):
    a = flats(k)
    n = 1 << k
    measures = [bytes(n//len(s) if x in s else 0 for x in range(n)) for s in a]
    signatures = Counter(bytes(x+y for x,y in zip(measures[i], measures[j]))
                         for i,j in combinations_with_replacement(range(len(a)),2))
    d = e = 0
    for i,j in combinations_with_replacement(range(len(a)),2):
        sig = bytes(x+y for x,y in zip(measures[i],measures[j]))
        unique = signatures[sig] == 1
        assert unique == prediction(a[i],a[j]), (k,a[i],a[j],unique)
        if unique:
            d += i == j
            e += i != j
    assert (len(a),d,e) == predicted_count(k)
    print(f"k={k}: m={len(a)}, D={d}, E={e}; all pairs and count match",flush=True)

if __name__ == "__main__":
    for k in range(1, int(sys.argv[1]) + 1 if len(sys.argv)>1 else 5):
        check(k)
