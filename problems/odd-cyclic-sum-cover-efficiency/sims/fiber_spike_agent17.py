#!/usr/bin/env python3
"""Exact necessary-condition census for the square-spectrum spike.

Usage: python fiber_spike_agent17.py [max_a] [max_lambda]
Requires sympy. No floating-point cutoffs: 3**s <= m**4 means
s <= 4 log_3(m). Does not enumerate covers or establish their existence.
"""
from collections import Counter
from functools import lru_cache
from math import gcd, lcm
from sympy import factorint, divisors
import sys

@lru_cache(maxsize=16384)
def totient(n):
    z = n
    for p in factorint(n):
        z = z // int(p) * (int(p) - 1)
    return z

@lru_cache(maxsize=16384)
def order(a, n):
    assert gcd(a, n) == 1
    z = totient(n)
    for pp in factorint(z):
        p = int(pp)
        while z % p == 0 and pow(a, z // p, n) == 1:
            z //= p
    return z


def signed_order(n):
    z = order(3,n)
    if z % 2 == 0 and pow(3,z//2,n) == n-1:
        return z//2
    return z


def signed_cycle_hist(n):
    h = Counter()
    for t0 in divisors(n):
        t = int(t0)
        if t > 1:
            u = signed_order(t)
            h[u] += totient(t)//(2*u)
    return h


def orbit_size(t, multipliers, cap):
    seen = {1}
    todo = [1]
    for x in todo:
        for g in multipliers:
            y = x*g % t
            if y not in seen:
                seen.add(y)
                todo.append(y)
                if len(seen) > cap:
                    return cap + 1
    return len(seen)


def orbit_feasible(d, multipliers, s):
    """Can integral nonnegative invariant R on H minus zero have mass s
    and support generating H? Exact finite DP, no cover assumed."""
    pps = [int(p**e) for p,e in factorint(d).items()]
    full = (1 << len(pps)) - 1
    weights = set()
    for tt in divisors(d):
        t = int(tt)
        if t == 1:
            continue
        h = orbit_size(t, multipliers, s)
        if h <= s:
            mask = sum(1 << j for j,z in enumerate(pps) if t % z == 0)
            weights.add((h, mask))
    dp = [set() for _ in range(s+1)]
    dp[0].add(0)
    for mass in range(s+1):
        for mask in dp[mass]:
            for h, bits in weights:
                if mass+h <= s:
                    dp[mass+h].add(mask|bits)
    return full in dp[s]


def census(max_a, max_lambda):
    cnt = {L: Counter() for L in range(1,max_lambda+1)}
    survivors = []
    P = [1]+[lcm(*range(1,L+1)) for L in range(1,max_lambda+1)]
    # m < a^2 for s>=4, so use a^8 as a safe exact loop bound.
    for a in range(2,max_a+1):
        upper = 4
        while 3**upper <= a**8:
            upper += 2
        for eps in (0,1):
            for s in range(4,upper,2):
                m = a*a-a+eps+2-2*s
                if m <= 84*s*s or 3**s > m**4:
                    continue
                for L in range(1,max_lambda+1):
                    if (m-a) % L or L*(m+a-1) % 2:
                        continue
                    q = (m-a)//L
                    d = L*(m+a-1)//2
                    if q <= 1 or d <= 1 or q%2==0 or d%2==0 or q%3==0 or d%3==0:
                        continue
                    if 2*d-1 > 3**(s//2) or 4*d <= 5*L*(a+L):
                        continue
                    n=d*q
                    c=cnt[L]; c['basic']+=1
                    # B generates G. For lambda=1 first moment gives h=(1-q)/2.
                    if L==1:
                        h=(1-q)//2
                        if gcd(h,n)!=1:
                            continue
                    c['unit']+=1
                    ph=totient(q)
                    if pow(3,ph*P[L],n)!=1:
                        continue
                    c['phi3']+=1
                    if L==1 and pow(h,ph,n)!=1:
                        continue
                    c['phih']+=1
                    o3=order(3,q)
                    if pow(3,o3*P[L],n)!=1:
                        continue
                    c['ord3']+=1
                    if L==1 and pow(h,order(2,q),n)!=1:
                        continue
                    c['ordh']+=1
                    # In lambda=2 a nontrivial kernel involution forces CRT split.
                    if L==2 and 4*d <= 9*q and q>=10 and pow(3,o3,n)!=1:
                        r=pow(3,o3,n)
                        if gcd(r+1,n)!=d:
                            continue
                    c['involution']+=1
                    if L>=2 and pow(3,signed_order(d),q) not in (1,q-1):
                        continue
                    c['difference_order']+=1
                    if L==2:
                        hq,hd=signed_cycle_hist(q),signed_cycle_hist(d)
                        if any(hq[u]>hd[u] for u in hq):
                            continue
                    c['difference_cycles']+=1
                    if not orbit_feasible(d,(-1,3,a) if L==1 else (-1,3),s):
                        continue
                    c['orbit']+=1
                    survivors.append((L,a,eps,s,m,d,q))
    for L in cnt:
        print('lambda', L, dict(cnt[L]), flush=True)
    print('survivors',len(survivors),survivors[:100],flush=True)
    return survivors

if __name__=='__main__':
    census(int(sys.argv[1]) if len(sys.argv)>1 else 10000,
           int(sys.argv[2]) if len(sys.argv)>2 else 2)
