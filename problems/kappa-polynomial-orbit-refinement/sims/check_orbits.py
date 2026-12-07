#!/usr/bin/env python3
"""Independent finite diagnostic for the weighted orbit-polynomial identity.
Run: python3 check_orbits.py [max_n] (default 6).
No external packages. The proof is unrestricted; these checks are examples only.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import comb, factorial
import sys

PARAMS = [(1, 1), (3, 2), (1, 2), (4, 3)]
def prod(xs):
    ans = 1
    for x in xs:
        ans *= x
    return ans

def cycles(p):
    seen = set()
    k = 0
    for x in range(len(p)):
        if x not in seen:
            k += 1
            while x not in seen:
                seen.add(x)
                x = p[x]
    return k

def orbit_type(p, q):
    n = len(p)
    unseen = set(range(n))
    sizes = []
    while unseen:
        x = unseen.pop()
        queue = [x]
        for v in queue:
            for w in (p[v], q[v]):
                if w in unseen:
                    unseen.remove(w)
                    queue.append(w)
        sizes.append(len(queue))
    return tuple(sorted(sizes))

def literal(n):
    ps = list(permutations(range(n)))
    cy = [cycles(q) for q in ps]
    # First count by orbit sizes and cycles of second permutation; then specialize.
    tally = Counter()
    for p in ps:
        for q, c in zip(ps, cy):
            typ = orbit_type(p, q)
            tally[(typ, c)] += 1
    return tally

def signed_series(n, a, b):
    # F(t)=sum_j (-1)^j product_{i<j}(a+b*i) t^j.
    f = [(-1)**j * prod(a+b*i for i in range(j)) for j in range(n+1)]
    # S=-log F via F S'=-F'; exact rational coefficients.
    s = [Fraction(0)] * (n+1)
    for k in range(1, n+1):
        s[k] = Fraction(-k*f[k] - sum(j*s[j]*f[k-j] for j in range(1,k)), k)
    return s

def partitions(n, least=1):
    if n == 0:
        yield ()
    else:
        for k in range(least, n+1):
            for rest in partitions(n-k, k):
                yield (k,) + rest

def via_series(n,a,b):
    # Multivariate expansion exp(sum_i s_i*kappa_i*t^i).
    s = signed_series(n,a,b)
    out = {}
    for typ in partitions(n):
        mult = Counter(typ)
        val = factorial(n)*prod(s[i]**m / factorial(m) for i,m in mult.items())
        assert val.denominator == 1
        out[typ] = int(val)
    return out

def via_connected(n,a,b):
    all_counts = [factorial(j)*prod(a+b*i for i in range(j)) for j in range(n+1)]
    t = [0]*(n+1)
    for j in range(1,n+1):
        t[j] = all_counts[j] - sum(comb(j-1,k-1)*t[k]*all_counts[j-k]
                                  for k in range(1,j))
    return t

def main(N):
    pair_count=0
    checks=0
    for n in range(N+1):
        tally=literal(n)
        assert sum(tally.values()) == factorial(n)**2
        pair_count += factorial(n)**2
        for a,b in PARAMS:
            got=Counter()
            for (typ,c),v in tally.items():
                got[typ] += (-1)**(n-len(typ))*v*a**c*b**(n-c)
            want=via_series(n,a,b)
            assert dict(got)==want, (n,a,b,got,want)
            if n:
                assert (-1)**(n-1)*got[(n,)]==via_connected(n,a,b)[n]
            checks += len(want)
    for a,b in PARAMS:
        print((a,b), "connected counts through 7:", via_connected(7,a,b)[1:])
    print("PASS:", pair_count, "literal ordered pairs;", checks, "signed coefficient checks")

if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 6)
