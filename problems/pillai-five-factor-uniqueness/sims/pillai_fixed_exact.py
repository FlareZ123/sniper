#!/usr/bin/env python3
"""Exhaustive integer-only Pillai quotient enumeration for 2 <= omega(n) <= 5.
No external libraries, floating point, product cutoff, or probable-prime test.
"""
from collections import Counter
from math import gcd, isqrt, prod


def prime_sieve(n):
    s = bytearray(b'\x01') * (n + 1)
    s[:2] = b'\x00\x00'
    for p in range(2, isqrt(n) + 1):
        if s[p]:
            s[p*p:n+1:p] = b'\x00' * ((n-p*p)//p+1)
    return [p for p in range(2, n+1) if s[p]]


def trial_prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    return all(n % d for d in range(3, isqrt(n)+1, 2))


def positive_divisors(n, primes):
    # The prime table covers sqrt(n), so remaining t > 1 is prime.
    t, ds = n, [1]
    for p in primes:
        if p*p > t: break
        if t % p: continue
        old, power = ds[:], 1
        while t % p == 0:
            t //= p
            power *= p
            ds += [power*d for d in old]
    if t > 1:
        ds += [t*d for d in ds[:]]
    return ds


def tasks(k):
    counts = Counter()
    records = []
    def dfs(A, B, r, prefix):
        counts['prefix', r] += 1
        m = prefix[-1]+1 if prefix else 2
        # All quotients even; for odd n, quotient = 2 mod 4.
        step, res = (4, 2) if prefix and prefix[0] > 2 else (2, 0)
        U = (B*2**r - 1)//A
        U -= (U-res)%step
        L = B*(2*m-1)**r//(A*m**r)+1
        L += (res-L)%step
        if L > U: return
        if r == 2:
            for c in range(L, U+1, step):
                D = 4*B-c*A
                assert D > 0
                K = 4*B*B-D*(B+1)
                if K > 0:
                    records.append((prefix,A,B,c,D,K))
            return
        # From Bernoulli: q < r*2^(r-1)*B/(2^r*B-c*A).
        cap = (r*2**(r-1)*B-1)//(2**r*B-U*A)
        for q in range(m,cap+1):
            # Exact monotone tightening; stop once even the largest c fails.
            if B*(2*q-1)**r >= U*A*q**r: break
            if B%q == 0 or gcd(A,2*q-1)>1 or not trial_prime(q): continue
            dfs(A*q,B*(2*q-1),r-1,prefix+(q,))
    dfs(1,1,k,())
    return counts, records


def solve():
    groups = {k: tasks(k) for k in range(2,6)}
    # A single sieve bounds every factorization, including the final primality tests.
    M = max(K+2*B for _,rs in groups.values() for _,_,B,_,_,K in rs)
    primes = prime_sieve(isqrt(M))
    def prime(n):
        if n < 2: return False
        for p in primes:
            if p*p > n: return True
            if n%p == 0: return n == p
        return True
    allhits = []
    for k,(counts,rs) in groups.items():
        hits, factor_pairs, integral_pairs = [], 0, 0
        for prefix,A,B,c,D,K in rs:
            for u in positive_divisors(K,primes):
                if u*u >= K: continue
                v = K//u
                factor_pairs += 1
                x,rx = divmod(u+2*B,D)
                y,ry = divmod(v+2*B,D)
                if rx or ry or x < (prefix[-1]+1 if prefix else 2): continue
                assert x < y
                integral_pairs += 1
                if not prime(x) or not prime(y): continue
                ps = prefix+(x,y)
                n = prod(ps)
                assert len(ps)==k and len(set(ps))==k
                assert prod(2*p-1 for p in ps)+1 == c*n
                hits.append((n,ps,c))
        print(f'k={k} prefixes={[counts["prefix",r] for r in range(k,1,-1)]} '
              f'factor_tasks={len(rs)} factor_pairs={factor_pairs} integral_pairs={integral_pairs} hits={hits}')
        allhits += hits
    assert allhits == [(23492890653051,(3,37,43,42307,116341),26)]
    print('PASS: global classification for 2 <= omega(n) <= 5')

if __name__ == '__main__':
    solve()
