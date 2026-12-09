#!/usr/bin/env python3
"""Exact divisor/cyclotomic sieve for the ten-generator-class theorem.
Requires Python 3 and SymPy. Writes all residual label multisets, in
lexicographic (modulus, length, labels) order, for sun10_cycle99.cpp.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement
from functools import lru_cache
from math import gcd, prod
from pathlib import Path
import sys
import sympy as sp

N = 10
SMALL = (13, 17, 19, 23)

@lru_cache(None)
def factor(x):
    f = tuple(sorted((int(p), int(e)) for p, e in sp.factorint(x).items()))
    assert prod(p**e for p, e in f) == x
    assert all(sp.isprime(p) and e > 0 for p, e in f)
    return f

@lru_cache(None)
def allowed_divisors(x):
    ds = [1]
    for p, e in factor(x):
        if p > N + 1:
            ds = [d*p**j for d in ds for j in range(e+1)]
    return tuple(d for d in ds if d != 1)

def permanent(B):
    # Exact permanent of (b_i^j), j=0,...,k-1, by subset DP.
    k = len(B)
    dp = [0] * (1 << k)
    dp[0] = 1
    for mask in range(1, 1 << k):
        j = mask.bit_count()-1
        dp[mask] = sum(dp[mask ^ (1 << i)] * b**j
                       for i, b in enumerate(B) if mask >> i & 1)
    return dp[-1]

def qprojection(m):
    """Return a prime q>N with distinct q-primary images of [1,N], or None."""
    pp = [(p**a, p**(a-1)*(p-1)) for p, a in factor(m)]
    Q = sorted({q for _, ph in pp for q, _ in factor(ph) if q > N})
    for q in Q:
        factors = []
        for P, ph in pp:
            z = ph
            while z % q == 0:
                z //= q
            factors.append((P, z))
        images = {tuple(pow(b, z, P) for P, z in factors)
                  for b in range(1, N+1)}
        if len(images) == N:
            return q
    return None

def main(path):
    B = tuple(range(1, N+1))
    V = permanent(B)
    print('permanent', V, flush=True)
    assert V == 107372634058167343575121983395332766269440
    # Every counterexample contains a simple directed cycle. Keep its length
    # and label product, independent of the order of its labels.
    M = defaultdict(set)
    for l in range(2, N+1):
        products = {prod(T) for T in combinations_with_replacement(range(1, N), l)}
        for P in sorted(products):
            for m in allowed_divisors(N**l-P):
                M[m].add((l, P))
        print('length', l, 'products', len(products), 'orders', len(M), flush=True)
    assert len(M) == 11285
    primes = {m for m in M if len(factor(m)) == 1 and factor(m)[0][1] == 1}
    exceptional_primes = {m for m in primes if V % m == 0}
    print('prime orders', len(primes), 'exceptional primes', sorted(exceptional_primes))
    assert exceptional_primes == {13, 1663}
    residual = set()
    count = Counter()
    qcert = Counter()
    for m in sorted(M):
        if m in primes and m not in exceptional_primes:
            count['permanent'] += 1
        elif any(m % p == 0 for p in SMALL):
            count['small_multiset'] += 1
        elif (q := qprojection(m)) is not None:
            count['qprojection'] += 1
            qcert[q] += 1
        else:
            residual.add(m)
            count['residual'] += 1
    print('sieve', dict(count), 'q-certificates', dict(sorted(qcert.items())))
    print('residual shortest-cycle lengths', sorted(Counter(min(l for l,P in M[m]) for m in residual).items()))
    assert len(residual) == 1103 and not residual & primes
    assert min(min(l for l,P in M[m]) for m in residual) >= 4
    index = defaultdict(list)
    for m in sorted(residual):
        for l,P in M[m]:
            index[l,P].append(m)
    rows = []
    for l in range(2, N+1):
        for T in combinations_with_replacement(range(1, N), l):
            for m in index[l,prod(T)]:
                rows.append((m,l,*T))
    rows.sort()
    assert len(rows) == 21499 and len(set(rows)) == len(rows)
    assert {r[0] for r in rows} == residual
    print('rows', len(rows), 'by length', sorted(Counter(r[1] for r in rows).items()))
    Path(path).write_text(''.join(' '.join(map(str,row))+'\n' for row in rows))
    for block in (tuple(range(2,10)), tuple(range(6,11)), tuple(range(7,11))):
        v = permanent(block)
        print('block', block, 'permanent', v, 'small prime divisors',
              [p for p in sp.primerange(13,102) if v%p==0])
    assert all(permanent(tuple(range(2,10))) % p for p in sp.primerange(13,102))
    assert all(permanent(tuple(range(6,11))) % p for p in sp.primerange(13,102))
    assert {p for p in sp.primerange(13,102) if permanent(tuple(range(7,11))) % p==0} == {13,73}

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv)>1 else 'sun10_cycle_cases99.txt')
