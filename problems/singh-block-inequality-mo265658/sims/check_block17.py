#!/usr/bin/env python3
"""Exact interval diagnostics for the MO 265658 sharp extremal formula.

Enumerates unordered (t,x) block profiles, not graphs; the independent
analytic realization theorem justifies the profile correspondence.
All comparisons use integer 100th roots. No floating-point arithmetic.
"""
from collections import Counter
from functools import lru_cache
from math import gcd

P, QEXP = 281, 100

def iroot(x, r):
    if x < 2: return x
    hi = 1 << ((x.bit_length() + r - 1) // r)
    lo = hi >> 1
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m**r <= x: lo = m
        else: hi = m
    return hi if hi**r <= x else lo

@lru_cache(None)
def scaled_root(x, q):
    return iroot(x**P * q**QEXP, QEXP)

def compare(coeffs):
    """sign sum_x coeffs[x] * x**(281/100), exact by norm gap."""
    coeffs = {x:a for x,a in coeffs.items() if x and a}
    if not coeffs: return 0
    W = sum(abs(a) for a in coeffs.values())
    B = 1 + sum(abs(a)*x**3 for x,a in coeffs.items())
    D = QEXP**len(coeffs)
    # The norm argument gives separation >= B**(1-D).  Avoid constructing
    # its huge exact denominator unless required: bit-length is a safe upper bound.
    sufficient_bits = W.bit_length() + D*B.bit_length()+2
    bits = 64
    while True:
        q = 1 << bits
        z = sum(a*scaled_root(x,q) for x,a in coeffs.items())
        lo = z + sum(a for a in coeffs.values() if a<0)
        hi = z + sum(a for a in coeffs.values() if a>0)
        # Closed bounds, so use strict separation.
        if lo > 0: return 1
        if hi < 0: return -1
        if bits >= sufficient_bits: return 0
        bits = min(2*bits, sufficient_bits)

def diff(a,b):
    c=Counter(a); c.subtract(b); return compare(c)

def expr(prof):
    ans=Counter()
    for t,x in prof: ans[x]+=2**t
    return ans

def optimum(n,k):
    d=n-k
    t=min(k-1,max(1,d-3))
    c=Counter({1:2*(k-1)})
    c[d+1-t] += 2**t
    return c

def enumerate_profiles(n,k):
    choices=sorted((t,x) for t in range(1,k) for x in range(n)
                   if 2 <= t+x <= n-k+1)
    def walk(i,kleft,budget,tsum,out):
        if kleft==0:
            if budget==0: yield out
            return
        if budget<kleft or tsum<kleft: return
        for j in range(i,len(choices)):
            t,x=choices[j]
            cost=t+x-1
            if cost<=budget-(kleft-1) and t<=tsum-(kleft-1):
                yield from walk(j,kleft-1,budget-cost,tsum-t,out+((t,x),))
    yield from walk(0,k,n-1,2*k-2,())

def main(limit=16):
    count=0; pairs=0; failures=0; ties=0
    thresholds=[]
    for n in range(3,limit+1):
        for k in range(2,n):
            target=optimum(n,k); found=False; ok=False
            for prof in enumerate_profiles(n,k):
                count+=1
                rel=diff(expr(prof),target)
                assert rel<=0,(n,k,prof,target)
                if rel==0:
                    found=True; ties+=1
                ok |= diff(expr(prof),{n:1})<0
            assert found and ok,(n,k)
            if diff(target,{n:1})>=0: failures+=1
            pairs+=1
    for k in range(2,31):
        n=k+1
        while diff(optimum(n,k),{n:1})<0: n+=1
        thresholds.append((k,n))
    print('profiles',count,'(n,k) pairs',pairs,'maximizer ties',ties,
          'pairs with a failing profile',failures)
    print('first failing n for each k:',thresholds)

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 16)
