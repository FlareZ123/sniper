#!/usr/bin/env python3
"""Exact rational Sturm checks for the sixth-to-fourth Bregman transfer."""
from fractions import Fraction as F

def trim(p):
    p=list(p)
    while p and not p[-1]:
        p.pop()
    return p

def rem(p,q):
    p=trim(p)
    q=trim(q)
    assert q
    while len(p)>=len(q):
        c=p[-1]/q[-1]
        k=len(p)-len(q)
        for i,v in enumerate(q):
            p[i+k]-=c*v
        p=trim(p)
    return p

def signs(xs):
    return [int(x>0)-int(x<0) for x in xs]

def variations(xs):
    xs=[x for x in xs if x]
    return sum(a!=b for a,b in zip(xs,xs[1:]))

def sturm(terms, at0, inf):
    p=[F(terms.get(i,0)) for i in range(13)]
    seq=[p,[F(i)*p[i] for i in range(1,len(p))]]
    while True:
        t=[-v for v in rem(seq[-2],seq[-1])]
        if not t:
            break
        seq.append(t)
    assert [len(x)-1 for x in seq]==[12,11,3,2,1,0]
    s0=signs(x[0] for x in seq)
    si=signs(x[-1] for x in seq)
    assert s0==at0 and si==inf
    assert variations(s0)==variations(si)==2
    assert p[0]>0
    print(s0,si, "no nonnegative roots")

sturm({12:7,3:-15972,2:24000,0:8021},
      [1,0,-1,-1,1,1],[1,1,1,1,-1,1])
sturm({12:43,3:372,2:-300,0:29},
      [1,0,-1,1,1,1],[1,1,-1,-1,-1,1])
assert F(1331,2000)<F(2,3) and F(31,25)>F(10,9)
assert F(31,25)/F(1331,2000)==F(2480,1331)
assert F(2480,1331)*F(18339,12500)==F(2274036,831875)<F(2734,1000)
print("PASS: exact sixth-to-fourth transfer factor <= 2480/1331")
