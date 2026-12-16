#!/usr/bin/env python3
"""Exact certificate for all higher cubes of the fixed (m,h)=(2,8) family.
Uses the DDF root count theorem and checks 174 supplied roots, not all 2^21 elements.
No external libraries. Run from the directory containing yoshiara_cycle_spectrum_agent6.py.
"""
from functools import lru_cache
from itertools import combinations
from math import comb
from yoshiara_cycle_spectrum_agent6 import check_ddf

E=21; Q=1<<E; N=Q-1; MOD=Q+5
# Each listed even element also has its odd translate t+1 in the root set.
EVENS=[17228,28826,32172,59696,68906,73210,98238,116932,153026,188564,
207938,329666,332496,358070,376966,457000,466732,544370,549514,562848,
567002,574080,623518,655382,696596,704356,708196,745642,764848,800400,
802944,805142,812124,831212,858928,873002,896290,934500,936064,1008468,
1032832,1034154,1076162,1087662,1112724,1125454,1132114,1146214,1176236,
1198126,1229986,1286242,1320654,1328002,1367522,1386012,1400952,1404758,
1452418,1468144,1503004,1510514,1570820,1587450,1610608,1633408,1654290,
1681070,1711370,1825954,1850240,1884552,1892090,1918148,1972110,1986088,
1989604,1996580,2009588,2014362,2019568,2042238,2079546,2080402,
640052,1302948,1713552]
S={t^b for t in EVENS for b in (0,1)}

def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&Q:a^=MOD
    return z

def power(a,k):
    z=1
    while k:
        if k&1:z=mul(z,a)
        k>>=1;a=mul(a,a)
    return z

@lru_cache(None)
def inv(a):
    assert a
    return power(a,N-1)

def pgcd(a,b):
    while b:
        while a.bit_length()>=b.bit_length():
            a^=b<<(a.bit_length()-b.bit_length())
        a,b=b,a
    return a

@lru_cache(None)
def f(t):return power(t,85)
@lru_cache(None)
def fi(t):return power(t,pow(85,-1,N))
def g(t):return 1^fi(1^f(t))
@lru_cache(None)
def B(x,t):return mul(power(x,4),t)^mul(power(t,256),x)

def cube(star):
    # Vertex labels (x,y) on point side, (t,z) on block side.
    d=len(star);v=[None]*(1<<d);v[0]=(0,0)
    seen=[{v[0]},set()]
    for i,t in enumerate(star):
        v[1<<i]=(t,0)
        if v[1<<i] in seen[1]:return False
        seen[1].add(v[1<<i])
    for I in range(1,1<<d):
        if I.bit_count()<2:continue
        i=I&-I;j=(I^i)&-(I^i)
        p,q,c=v[I^i],v[I^j],v[I^i^j]
        if p[0]==q[0]:return False
        parity=I.bit_count()%2
        x=c[0]^(fi(p[0]^q[0]) if parity else f(p[0]^q[0]))
        y=p[1]^(B(p[0],x) if parity else B(x,p[0]))
        if (x,y) in seen[parity]:return False
        for k in range(d):
            if I>>k&1:
                a,b=v[I^(1<<k)]
                if y^b!=(B(a,x) if parity else B(x,a)):return False
        v[I]=(x,y);seen[parity].add(v[I])
    return True

if __name__=='__main__':
    # Rabin irreducibility: prime divisors of 21 are 3,7.
    assert power(2,1<<21)==2
    assert pgcd(MOD,power(2,1<<7)^2)==pgcd(MOD,power(2,1<<3)^2)==1
    expected=[(1,1),(4,4),(7,4),(8,3),(10,1),(16,1),(74,1)]
    check_ddf(3,2,8,[2,3],[expected,expected],True)
    # Completeness from the DDF theorem: C=6*(1+4*7)=174.
    assert len(S)==6*(1+4*7)==174 and not ({0,1}&S)
    assert all(g(g(t))==t for t in S)
    K={t for t in S if power(t,8)==t};O=S-K
    assert len(K)==6 and len(O)==168
    adj={t:set() for t in S}
    for t,u in combinations(sorted(S),2):
        if mul(u,inv(t)) in S and mul(u^1,inv(t^1)) in S:
            adj[t].add(u);adj[u].add(t)
    assert all(len(adj[t]&K)==1 and len(adj[t]&O)==8 for t in O)
    assert all(not (adj[t]&adj[u]) for t in O for u in adj[t])
    oo=sum(len(adj[t]&O) for t in O)//2
    ok=sum(len(adj[t]&K) for t in O)
    kk=sum(len(adj[t]&K) for t in K)//2
    assert (oo,ok,kk)==(672,168,15)
    assert all(cube([0,1,t]) for t in S)
    assert all(cube([0,1,t,u]) for t in S for u in adj[t] if t<u)
    # K-only stars: rank of eight lifted columns is seven, sole dependency all eight.
    # Confirm that every proper K-only star is injective by the same recurrence.
    for d in range(3,9):
        c=sum(cube([0,1,*v]) for v in combinations(K,d-2))
        assert c==(comb(6,d-2) if d<=7 else 0)
    print('PASS: C=174; OO=672 OK=168 KK=15; no triangle meeting O; all 855 Q4 stars; K-only max 7.')
