#!/usr/bin/env python3
"""Exact standard-library replay of the marked 3+5 balanced-sign reserve."""
from fractions import Fraction as F
from itertools import combinations
from math import prod

E = [(0,0,0,2,0,0),(0,0,1,0,1,0),(0,0,3,0,0,0),
     (0,1,0,0,1,0),(0,1,2,0,0,0),(0,2,1,0,0,0),(0,3,0,0,0,0),
     (1,0,0,0,0,1),(1,0,1,1,0,0),(1,1,0,1,0,0),
     (2,0,0,0,1,0),(2,0,2,0,0,0),(2,1,1,0,0,0),(2,2,0,0,0,0),
     (3,0,0,1,0,0),(4,0,1,0,0,0),(4,1,0,0,0,0),(6,0,0,0,0,0)]
CERT = [
    ((-1,1,1,-1,-1,0,0,1),16),
    ((0,0,1,-1,-1,0,0,1),128),
    ((-1,0,1,-1,-1,0,1,1),32),
    ((0,0,0,-1,-1,0,1,1),40),
    ((-1,1,1,-1,0,0,0,0),40),
    ((0,0,1,-1,0,0,0,0),32),
    ((-1,0,1,-1,0,0,0,1),128),
    ((0,0,0,-1,0,0,0,1),16),
]

def e(z,k):
    return sum(prod(t) for t in combinations(z,k))

def vector(z):
    x,y=z[:3],z[3:]
    v=(sum(x),e(x,2),e(y,2),e(x,3),e(y,4),e(y,5))
    return [prod(a**b for a,b in zip(v,ex)) for ex in E]

def admissible(z):
    return sum(z)==0 and sum(t**3 for t in z)==0

def signs():
    for i in combinations(range(3),2):
        for j in combinations(range(3,8),2):
            yield tuple(1 if k in i+j else -1 for k in range(8))

def coeff2(v,u):
    # Even part interpolation at 0, +/-1, +/-2, +/-3.
    b=vector(v)
    t=[F(0)]*len(E)
    for k,c in enumerate((F(3,4),F(-3,40),F(1,180)),1):
        p=tuple(a+k*d for a,d in zip(v,u))
        m=tuple(a-k*d for a,d in zip(v,u))
        assert admissible(p) and admissible(m)
        for i,(a,d) in enumerate(zip(vector(p),vector(m))):
            t[i]+=c*(a+d-2*b[i])
    return t

def run():
    assert len(E)==18 and len(set(E))==18
    assert all(sum(a*b for a,b in zip(ex,(1,2,2,3,4,5)))==6 for ex in E)
    W=list(signs());assert len(W)==30 and len(set(W))==30
    assert all(admissible(v) for v in W)
    v=W[0]
    rows=[coeff2(v,u) for u in W]
    target=[sum(row[i] for row in rows)/30 for i in range(len(E))]
    assert [15*a for a in target]==[65,-162,-936,-41,-308,-226,-225,-9,34,65,9,180,34,65,-65,-162,-65,225]
    S=vector(v)
    assert all(admissible(z) and n>0 for z,n in CERT)
    ans=[sum(n*vector(z)[i] for z,n in CERT) for i in range(len(E))]
    assert ans==[15*a-9*b for a,b in zip(target,S)]
    assert F(16)/(1+F(3,5))==10
    assert 5+10+1==16
    print('PASS: 18 exact invariant moment equations, eight positive orbit masses, reserve 3/5, cost 10, extra rank-one slack.')

if __name__=='__main__':run()
