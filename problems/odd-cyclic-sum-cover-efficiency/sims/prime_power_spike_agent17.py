#!/usr/bin/env python3
"""Exact diagnostics for the prime-power projection theorem (not cover existence tests)."""
from collections import Counter
from itertools import combinations
from math import gcd
from random import Random

PRIMES = (5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43)

def root_of_order(p, e, k):
    n = p**e
    # The subgroup of units of order dividing k has k elements (k | p-1).
    for r in range(2, n):
        if pow(r, k, n) == 1 and all(pow(r, j, p) != 1 for j in range(1, k)):
            return r
    raise AssertionError((p, e, k))

def root_precision():
    cases = residues = 0
    for p in PRIMES:
        for k in range(2, p):
            if (p-1) % k:
                continue
            for e in range(1, 8):
                n = p**e
                if n > 100_000:
                    break
                h = (e+k-1)//k
                P = p**h
                r = root_of_order(p, e, k)
                roots = tuple(pow(r, j, P) for j in range(k))
                seen = {}
                for x in range(n):
                    value = pow(x, k, n)
                    orbit = min(x*z % P for z in roots)
                    old = seen.setdefault(value, orbit)
                    assert old == orbit, (p, e, k, x, old, orbit)
                cases += 1
                residues += n
    return cases, residues

def conv(a, b, q, P):
    out = Counter()
    for (x, y), c in a.items():
        for (u, v), d in b.items():
            out[((x+u)%q, (y+v)%P)] += c*d
    return out

def strict_counts(a, q, P):
    ordered = conv(a, a, q, P)
    for (x, y), n in a.items():
        ordered[(2*x%q, 2*y%P)] -= n
    assert all(n % 2 == 0 and n >= 0 for n in ordered.values())
    return Counter({g:n//2 for g,n in ordered.items() if n})

def multiset_projection():
    rng = Random(173819)
    cases = pairs = 0
    for q, p, e, h in ((7,5,3,2),(11,7,3,1),(13,5,2,1),(5,11,2,1)):
        n, P = q*p**e, p**h
        for trial in range(100):
            A = rng.sample(range(n), rng.randrange(3, 42))
            a = Counter((b%q,b%P) for b in A)
            expected = Counter(((b+c)%q,(b+c)%P) for b,c in combinations(A,2))
            assert strict_counts(a,q,P) == expected
            v = rng.randrange(1,P)
            while gcd(v,P) != 1:
                v = rng.randrange(1,P)
            z = lambda t: (t[0]*pow(2,-1,q)%q,t[1]*v%P)
            az = Counter({z(g):k for g,k in a.items()})
            assert strict_counts(az,q,P) == Counter({z(g):k for g,k in expected.items()})
            cases += 1
            pairs += len(A)*(len(A)-1)//2
    return cases, pairs

def inverse_by_elimination(matrix,p):
    a = [row[:] for row in matrix]
    n = len(a)
    for j in range(n):
        pivot = next((i for i in range(j,n) if a[i][j]%p),None)
        if pivot is None: return False
        a[j],a[pivot] = a[pivot],a[j]
        z = pow(a[j][j]%p,-1,p)
        a[j] = [v*z%p for v in a[j]]
        for i in range(j+1,n):
            z = a[i][j]%p
            if z:
                a[i] = [(u-z*v)%p for u,v in zip(a[i],a[j])]
    return True

def convolution_units():
    rng = Random(1717)
    cases = 0
    for p,h in ((5,1),(5,2),(7,1),(7,2),(11,1)):
        n=p**h
        for total in range(1,2*p+1):
            for _ in range(5):
                b=Counter(rng.randrange(n) for _ in range(total))
                mat=[[b[(i-j)%n]%p for j in range(n)] for i in range(n)]
                assert inverse_by_elimination(mat,p)==(total%p!=0)
                cases+=1
    return cases

if __name__ == '__main__':
    print('root precision (parameter sets, residues):',root_precision())
    print('strict multiset projection (sets, pairs):',multiset_projection())
    print('cyclic convolution unit tests:',convolution_units())
    print('PASS (diagnostics only)')
