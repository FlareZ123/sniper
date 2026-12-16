#!/usr/bin/env python3
"""Exact diagnostics for rank-two spherical integral and latitude constants."""
from fractions import Fraction as F
import itertools, math, random
def df(n): return math.prod(range(n,0,-2))
def mul_linear(poly,L):
    out={}
    for ex,c in poly.items():
        for j,d in enumerate(L):
            e=list(ex)
            if j: e[j-1]+=1
            t=tuple(e);out[t]=out.get(t,F(0))+c*d
    return out
def integral(P):
    return sum(c*F(math.prod(df(k-1) for k in e),df(sum(e)+1))
               for e,c in P.items() if not any(k%2 for k in e))
def bloch(w):
    a,b=w; d=1+a*a+b*b
    return [F(2*a,d),F(2*b,d),F(1-a*a-b*b,d)]
def product_poly(ws):
    P={(0,0,0):F(1)}
    for w in ws: P=mul_linear(P,[F(1,2)]+[v/2 for v in bloch(w)])
    return P
def cycle_direct(ws):
    n=len(ws);K=[[(1+a*c+b*d,a*d-b*c) for c,d in ws] for a,b in ws]
    def mul(x,y):return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
    out=0
    for tail in itertools.permutations(range(1,n)):
        seq=(0,)+tail+(0,); prod=(1,0)
        for i,j in zip(seq,seq[1:]):prod=mul(prod,K[i][j])
        out+=prod[0]
    return F(out,math.factorial(n-1)*math.prod(1+a*a+b*b for a,b in ws))
rng=random.Random(49)
for _ in range(100):
    n=rng.randrange(1,8);ws=[(rng.randrange(-3,4),rng.randrange(-3,4)) for i in range(n)]
    P=product_poly(ws); I=integral(P)
    ir=integral({e:c*sum(e) for e,c in P.items()})
    assert cycle_direct(ws)==2*(I+ir)
    assert cycle_direct(ws)==2*(n+1)*I-sum(integral(product_poly(ws[:i]+ws[i+1:])) for i in range(n))
print("PASS 100 exact Bloch spherical-integral and radial derivative identities")
q=F(3,5)
for d in range(4,7):
    A=q+q**(d-1);B=sum(q**j for j in range(2,d-1))
    assert A+F(2,d-1)*B<=1+q**d
assert q+q**6+F(3,10)==F(29583,31250)<1
assert 1+q**6-F(6,5)*sum(q**k/F(math.comb(4,k-1)) for k in range(1,6))==F(676,15625)>0
assert 1-F(7,6)*(q+q**6+q*q/(5*(1-q)))==F(2223,62500)>0
print("PASS rational latitude bounds")
