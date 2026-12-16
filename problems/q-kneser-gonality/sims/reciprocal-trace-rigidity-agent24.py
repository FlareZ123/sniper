#!/usr/bin/env python3
"""Exact diagnostics for reciprocal-trace moment rigidity (Agent 24).
No computational assumption enters the d>=6 theorem.
"""
from itertools import product

def field(d, poly):
    A=1<<d
    def mul(a,b):
        z=0
        while b:
            if b&1: z^=a
            b>>=1; a<<=1
            if a&A: a^=poly
        return z
    def pw(a,e):
        z=1
        while e:
            if e&1: z=mul(z,a)
            a=mul(a,a); e>>=1
        return z
    def tr(a):
        z=0
        for _ in range(d): z^=a; a=mul(a,a)
        assert z in (0,1)
        return z
    assert all(mul(x,pw(x,A-2))==1 for x in range(1,A))
    return A,mul,pw,tr

for d,poly in [(5,37),(6,67),(7,131),(8,283),(9,529)]:
    A,mul,pw,tr=field(d,poly)
    S=[x for x in range(1,A) if tr(pw(x,A-2))]
    bs=[1<<i for i in range(d)]
    masks={a:[tr(mul(a,x)) for x in S] for a in bs}
    for a,b in product(bs,repeat=2):
        assert sum(x*y for x,y in zip(masks[a],masks[b]))%2==tr(mul(a,b))
    for a,b,c in product(bs,repeat=3):
        z=mul(mul(a,b),mul(c,c))^mul(mul(a,c),mul(b,b))^mul(mul(b,c),mul(a,a))
        assert sum(x*y*z0 for x,y,z0 in zip(masks[a],masks[b],masks[c]))%2==tr(z)
    print("moment checks PASS",d,len(S))

for d,poly,expected in [(3,11,6),(4,19,8),(5,37,10),(6,67,6),(7,131,7)]:
    A,mul,pw,tr=field(d,poly)
    f=[tr(pw(x,A-2)) for x in range(A)]
    out=[]; nodes=[0]*(d+1)
    def dfs(v,cols):
        j=len(cols); nodes[j]+=1
        if j==d:
            out.append(tuple(cols)); return
        used=set(v)
        for x in range(1,A):
            if x in used: continue
            if all(f[x^y]==f[(1<<j)^i] for i,y in enumerate(v)):
                dfs(v+[x^y for y in v],cols+[x])
    dfs([0],[])
    # Every independent basis prefix extends by a vector outside its span.
    # Test all new coset points, hence retain exactly the preserving maps.
    assert len(out)==expected
    frob={tuple(pw(1<<j,1<<i) for j in range(d)) for i in range(d)}
    assert frob<=set(out)
    if d>=6: assert set(out)==frob
    print("stabilizer checks PASS",d,"order",len(out),"prefix counts",nodes)
