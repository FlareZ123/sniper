#!/usr/bin/env python3
"""Exact necessary-profile search, q=n=2, L>=4; no graph enumeration.

Only all-leaf candidates with mandatory ramification are generated.  For each,
require a *different* admissible isolated complement mass.  If no candidates
remain, every leaf-sink core with at least one exterior transit is excluded.
For large second-order t, optionally relax the complete-support test; this
cannot manufacture an exclusion.  All computations are integer-exact.
"""
from collections import defaultdict
from functools import lru_cache
from math import gcd, isqrt
import argparse


def factor(n):
    out = {}
    d = 2
    while d*d <= n:
        if n % d == 0:
            a = 0
            while n % d == 0:
                n //= d
                a += 1
            out[d] = a
        d = 3 if d == 2 else d+2
    if n > 1:
        out[n] = 1
    return out


def divisors(fac):
    ds = [1]
    for p,a in fac.items():
        ds = [d*p**k for d in ds for k in range(a+1)]
    return sorted(ds)


@lru_cache(None)
def order2(p):
    assert p > 2
    t = p-1
    for d in factor(t):
        while t % d == 0 and pow(2,t//d,p) == 1:
            t //= d
    return t


@lru_cache(None)
def cyclo2(t):
    z = (1 << t)-1
    for d in divisors(factor(t))[:-1]:
        a = cyclo2(d)
        z, rem = divmod(z,a)
        assert rem == 0
    return z


@lru_cache(None)
def primitive_part(t):
    z = cyclo2(t)
    while True:
        d = gcd(z,t)
        if d == 1:
            return z
        z //= d


def support_in(z, M):
    while True:
        d = gcd(z,M)
        if d == 1:
            return z == 1
        z //= d


def lcm(a,b):
    return a//gcd(a,b)*b


def primes_to(N):
    sieve = bytearray(b'\x01')*(N+1)
    sieve[:2] = b'\x00\x00'
    for p in range(2,isqrt(N)+1):
        if sieve[p]:
            sieve[p*p::p] = b'\x00'*((N-p*p)//p+1)
    return [p for p in range(2,N+1) if sieve[p]]


def spectrum(M,B,max_order,ramified=True):
    fac = factor(M)
    ds = divisors(fac)
    by_t = defaultdict(list)
    for p in fac:
        if p > 2*B+1:
            t = order2(p)
            if t > 2*B:
                by_t[t].append(p)
    W = {}
    for t,ps in by_t.items():
        # For a full maximal-component isolated order, every primitive
        # prime p with V=v_p(2^t-1) requires p^(V+1)|M.  In particular
        # all listed witnesses must be squared.  Evaluate V by modular
        # exponentiation without ever materializing 2^t for large t.
        if ramified:
            if any(fac[p] < 2 or pow(2,t,p**fac[p]) == 1 for p in ps):
                continue
        if t <= max_order and not support_in(primitive_part(t),M):
            continue
        for v in ds:
            if B*v >= t:
                break
            if t < (B+1)*v and gcd(t,v) == 1:
                w = M//v*t-B*M
                assert 0 < w < M
                W[w] = (t,v,tuple(ps))
    return W


def scan(N,base,max_order,ramified=True):
    groups = defaultdict(list)
    for p in primes_to(isqrt(N//base)):
        if p >= 7:
            t = order2(p)
            if t >= 5 and t != 6:
                groups[t].append(p)
    # Every primitive prime at the all-leaf order must occur in this group;
    # it has p^2|M, so no p above the square-root bound is possible.
    raw = set()
    patterns = []
    for t,ps in sorted(groups.items()):
        P = primitive_part(t)
        D,I = base,0
        for p in ps:
            V = 0
            while P % p == 0:
                V += 1
                P //= p
            assert V >= 1
            D = lcm(D,p**(V+1))
            I = max(I,2*p**V-1)
        if P != 1 or D > N:
            continue
        for v in range(2,(t-1)//2+1):
            if gcd(t,v) != 1:
                continue
            B,rem = divmod(t,v)
            if B < 2 or rem == 0 or t <= 2*B:
                continue
            L = B+2
            D0 = lcm(D,v)
            # S=M*rem/v >= L, M-S >= I.
            need = max((L*v+rem-1)//rem,(I*v+v-rem-1)//(v-rem))
            k0 = (need+D0-1)//D0
            if k0*D0 > N:
                continue
            patterns.append((t,v,D0,k0*D0))
            for k in range(k0,N//D0+1):
                M = k*D0
                S = M//v*rem
                raw.add((M,B,S))
    kept = []
    for M,B,S in sorted(raw):
        sp = spectrum(M,B,max_order,ramified)
        assert S in sp,(M,B,S,sp)
        larger = sorted(w for w in sp if w>S)
        if larger:
            kept.append((M,B+2,S,larger[0],sp[S],sp[larger[0]],len(sp)))
    return patterns,raw,kept


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bound',type=int,default=10**6)
    p.add_argument('--base',type=int,choices=(9,27),default=9)
    p.add_argument('--max-order',type=int,default=4096)
    p.add_argument('--unramified-second',action='store_true',help='weaker comparison using only prime support at the second order')
    a=p.parse_args()
    pats,raw,kept=scan(a.bound,a.base,a.max_order,not a.unramified_second)
    print('bound',a.bound,'base',a.base,'support exact through order',a.max_order,'ramified second',not a.unramified_second)
    print('all-leaf parameter families',len(pats),'profiles',len(raw),'joint profiles',len(kept))
    for line in kept[:10]:
        print('M,L,S,W,t/v/witnesses(S),t/v/witnesses(W),spectrum_size:',line)
    if kept:
        print('certified exclusion through',kept[0][0]-1)
    else:
        print('certified exclusion through',a.bound)

if __name__=='__main__':
    main()
