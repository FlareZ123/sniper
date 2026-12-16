#!/usr/bin/env python3
"""Exact continuous-domain certificate for the corrected KL-BL two-coordinate lemma."""
from fractions import Fraction as F
from math import factorial, comb, prod
from functools import lru_cache

one=F(1); zero=F(0); pi_low=F(223,71)
@lru_cache(None)
def T(x):
    x=min(x,F(20))
    r=1/sum(x**j/factorial(j) for j in range(17))
    assert 0<r<1
    return (1+2*r/(1-r**3))**2
def cpar(b,p): return 2/(3-b) if p==0 else min(F(16,25),2/(3+2*b))
def rpar(b,p): return one if p==0 else 1+b+F(3,5)*b*b
def ap(b): return 1-(1-b[0])*(1-b[1])

for t in range(7):
    n=2*t+1
    assert (n+1)*F(comb(n,n//2),2**n)**2 <= F(16,25)-F(1,5*(t+2))
assert 4*6**2-15*6-41>=0

def bound_box(lo,hi,par):
    bl=lo[0]+lo[1]; bh=hi[0]+hi[1]
    al=ap(lo); ah=min(one,ap(hi)+hi[2]/3)
    ql=bl+lo[2]; qh=bh+hi[2]
    rl=al/bl if bl else one
    aq=(bh*rl+lo[2]/3)/(bh+lo[2]) if bh+lo[2] else one
    if ql: aq=min(aq,ah/ql)
    V=one; D=one; D2V=one
    for i,p in enumerate(par):
        ch=cpar(hi[i] if p==0 else lo[i],p); rh=rpar(hi[i],p)
        V*=ch; D*=cpar(hi[i],p)*rh; D2V*=ch*rh*rh
    x1=aq*F(11,7)*T(F(49,10)/qh)
    x2=aq*F(11,14)*T(F(49,20)/qh)
    ratio=min(one,F(11,7)/pi_low*T(F(49,20)/qh))
    if ql:
        f1=T(2*ql); f2=T(4*ql)
        x1=min(x1,ah*f1); x2=min(x2,ah*f2)
        ratio=min(ratio,2*qh/pi_low*f2)
    g0=D*x1+(1-al)*V
    if ql:g0=min(g0,D*T(2*ql))
    g1=(1-al)*V+D2V*x2
    g2=D*(x1+(1-al)*ratio)
    return min(g0,max(g1,g2))

def certify(par):
    h=(F(1,3) if par[0]==0 else F(1,4),F(1,3) if par[1]==0 else F(1,4),F(4))
    stack=[((zero,zero,zero),h,0)]
    visited=leaves=depth=0
    mx=zero
    while stack:
        l,r,d=stack.pop()
        visited+=1; depth=max(depth,d)
        v=bound_box(l,r,par)
        if v<=1:
            leaves+=1; mx=max(mx,v); continue
        assert d<50,(par,l,r,v)
        i=max(range(3),key=lambda j:(r[j]-l[j])/h[j]*(4 if j==2 else 1))
        m=(l[i]+r[i])/2
        l2=list(l); l2[i]=m; r1=list(r); r1[i]=m
        stack.append((tuple(l2),r,d+1)); stack.append((l,tuple(r1),d+1))
    D=prod(cpar(h[i],p)*rpar(h[i],p) for i,p in enumerate(par))
    assert D*T(F(8))<1
    return visited,leaves,depth,float(mx)
for par,expect in [((0,0),(101,51,10)),((0,1),(83,42,10)),((1,1),(73,37,9))]:
    out=certify(par)
    assert out[:3]==expect,(par,out)
    print(par,out,"tail PASS")
print("ALL CORRECTED KL-BL TWO-COORDINATE CASES PASS")
