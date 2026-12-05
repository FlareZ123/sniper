#!/usr/bin/env python3
"""Independent exact fixed-quotient enumeration using monotonicity on distinct integer completions.
No divisor factoring, no n cap, no floating point or probabilistic primality.
"""
from math import gcd, isqrt, prod
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    return all(n % d for d in range(3, isqrt(n)+1, 2))

def search(k):
    cnt = Counter()
    hits = []
    # F(q,q+1,...,q+r-1) <= F(actual ordered factors) by coordinate monotonicity.
    def too_large(q, A, B, r, c):
        seq = range(q, q+r)
        return B*prod(2*x-1 for x in seq)+1 > c*A*prod(seq)
    def rec(A, B, lo, r, c, prefix):
        cnt[r] += 1
        D = (B << r)-c*A
        if D <= 0 or gcd(B, c) != 1 or gcd(A,B) != 1:
            return
        if r == 1:
            q, rem = divmod(B-1, D)
            if rem or q < lo: return
            cnt['integral'] += 1
            if prime(q):
                ps = prefix+(q,)
                n = prod(ps)
                if prod(2*p-1 for p in ps)+1 != c*n:
                    raise ArithmeticError('equation failed')
                hits.append((n,ps,c))
            return
        # All later coordinates are finite: F < (B/A)(2-1/q)2^(r-1).
        lo = max(lo, (B << (r-1))//D+1)
        if too_large(lo,A,B,r,c): return
        # Exponential bracketing then exact integer binary search, never a fixed n cutoff.
        hi = lo+1
        while not too_large(hi,A,B,r,c):
            hi *= 2
        low = lo
        while low+1 < hi:
            mid = (low+hi)//2
            if too_large(mid,A,B,r,c): hi = mid
            else: low = mid
        for q in range(lo,hi):
            if not prefix and q != 2 and c % 4 != 2: continue
            if gcd(B,q) != 1 or gcd(A*c,2*q-1) != 1 or not prime(q): continue
            cnt['extend'] += 1
            rec(A*q,B*(2*q-1),q+1,r-1,c,prefix+(q,))
    for c in range(2,1<<k,2):
        rec(1,1,2,k,c,())
    return cnt, sorted(hits)

if __name__ == '__main__':
    allhits = []
    for k in range(2,6):
        counts, hits = search(k)
        print(k, 'states_by_r', [counts[r] for r in range(k,0,-1)], 'extensions', counts['extend'], 'integral_last',counts['integral'],'hits',hits,flush=True)
        allhits.extend(hits)
    if allhits != [(23492890653051,(3,37,43,42307,116341),26)]:
        raise ArithmeticError(allhits)
    print('PASS: exact global five-factor uniqueness')
