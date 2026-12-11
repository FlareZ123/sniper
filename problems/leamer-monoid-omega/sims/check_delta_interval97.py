#!/usr/bin/env python3
"""Exact finite certificate for A97's Delta={1,3} counterexample.
Unbounded-target exclusion is the replacement-identity proof in the manuscript.
"""
from math import inf
gen = [49,51,52,53,54,56,57,61,97]
s,c,m = 48,243,49
E = [49,52,53,54,56,57,61,100,146,148,243]
g = [True] + [False]*(c+m-1)
for x in range(1,len(g)):
    g[x] = any(x>=a and g[x-a] for a in gen)
assert not g[48] and not g[c-1] and all(g[c:])
def member(x): return x>=0 and (x>=c or g[x])
def P(x): return x>0 and member(x) and member(x+s)
def h(x):
    if not P(x): return 0
    q=0
    while x+q*s<c:
        if not member(x+q*s): return q-1
        q+=1
    return inf
assert [(x,h(x)) for x in range(1,c) if 0<h(x)<inf] == [(49,1),(98,2),(146,1)]
ap = [next(x for x in range(r,c+m,m) if member(x)) for r in range(m)]
assert ap == [0,148,51,52,53,54,104,56,57,107,108,109,61,111,112,113,114,115,165,117,118,168,169,170,122,172,173,174,175,176,226,178,179,229,230,231,183,233,234,235,236,237,287,239,240,290,291,194,97]
pgen=[True]+[False]*(c+m-1)
for x in range(1,len(pgen)):
    pgen[x]=any(x>=a and pgen[x-a] for a in E)
    assert pgen[x]==P(x),(x,pgen[x],P(x))
assert all(P(x) for x in E)
A=[]
for x in range(1,c+m):
    hx=h(x)
    if hx<=1: continue
    D=max([1]+[h(a)+h(x-a) for a in range(1,x) if P(a) and P(x-a)])
    if hx>D:
        assert hx==inf
        A.append((x,D+1))
assert A==[(52,2),(53,2),(54,2),(56,2),(57,2),(61,2),(100,2),(147,4),(148,2),(195,3),(243,2)]
assert set(E)-{49,146}=={p for p,q in A if q==2}
for x in (196,245):
    assert [(p,q) for p,q in A if P(x-p)]==[(147,4)]
assert 2*146==243+49 and 146+2*49==4*61 and 6*49==3*61+57+54
assert 5*49==147+98 and 3*52==52+104
assert P(49) and P(98) and P(52) and P(104)
# Independent direct finite-box length recursion for the two witnesses.
def atom(x,n):
    if n==1: return P(x)
    return any(x==p and n>=q for p,q in A)
dp=[[set() for _ in range(6)] for _ in range(246)]
dp[0][0]={0}
for x in range(1,246):
    for n in range(1,6):
        for p in range(49,x+1):
            for q in range(1,n+1):
                if atom(p,q): dp[x][n].update(k+1 for k in dp[x-p][n-q])
assert dp[245][5]=={2,5}
assert dp[156][3]=={2,3}
print("PASS: conductor, Apéry, finite columns, start generators, full vertical atom rays, exceptional divisors, replacement identities and witness lengths")
