#!/usr/bin/env python3
"""Exact independent verification of the 36-vertex 5-regular counterexample."""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations

missing = {(0,1),(0,2),(3,4),(5,6)}
edges = [(1+7*i+u,1+7*i+v) for i in range(5)
         for u,v in combinations(range(7),2) if (u,v) not in missing]
edges += [(0,1+7*i) for i in range(5)]
assert len(edges)==len(set(edges))==90
adj=[0]*36
for u,v in edges:
    assert 0<=u<v<36
    adj[u]|=1<<v
    adj[v]|=1<<u
assert all(a.bit_count()==5 for a in adj)
seen=1
while True:
    reach=seen
    for v in range(36):
        if seen>>v&1: reach|=adj[v]
    if reach==seen: break
    seen=reach
assert seen==(1<<36)-1

def coefficients(adj):
    @lru_cache(None)
    def rec(mask):
        if not mask: return (1,)
        bit=mask&-mask
        v=bit.bit_length()-1
        rest=mask^bit
        out=list(rec(rest))
        nbr=rest&adj[v]
        while nbr:
            u=nbr&-nbr
            nbr^=u
            p=rec(rest^u)
            if len(out)<len(p)+1:
                out.extend([0]*(len(p)+1-len(out)))
            for i,c in enumerate(p): out[i+1]+=c
        return tuple(out)
    return rec((1<<len(adj))-1)

g=coefficients(adj)
def clique(n): return coefficients([((1<<n)-1)^(1<<i) for i in range(n)])
def ev(p,z): return sum(c*z**i for i,c in enumerate(p))
q=[clique(n) for n in range(8)]
h=tuple(sum((1<<v) for v in range(7) if u!=v and tuple(sorted((u,v))) not in missing) for u in range(7))
a=coefficients(h)
b=coefficients([h[i]>>1 for i in range(1,7)])
assert a==(1,17,70,58) and b==(1,13,34,10)
z=Fraction(13,10)
Z=ev(g,z)
K=ev(q[6],z)
assert Z==ev(a,z)**4*(ev(a,z)+5*z*ev(b,z))
Q=ev(q[5],z)*ev(q[3],z)-ev(q[4],z)**2
assert Q==Fraction(4381,10000)>0
assert K**6-Z==Fraction(76601632227451953979287957,8000000000000000)>0
print("n=36, connected, simple, all degrees 5")
print("matching coefficients:",g)
print("A:",a,"B:",b,"q6:",q[6])
print("Q5(13/10) =",Q)
print("Z_K6^6 - Z_G =",K**6-Z)
print("PASS: exact counterexample to Conjecture 1.1(b)")
