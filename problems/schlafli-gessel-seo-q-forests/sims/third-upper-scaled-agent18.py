#!/usr/bin/env python3
"""All-index six-pattern certificate for the scaled upper third-excess lemma."""
import itertools, math
import sympy as sp
from functools import lru_cache

N=sp.symbols('n')
Y,z=sp.symbols('Y z')
patterns=[((0,1),(1,2)),((0,1),(2,2)),((0,1),(2,3)),
          ((0,1),(3,2)),((0,2),(1,4)),((0,1,2),(1,2,2))]
found=[]
for m in (2,3):
    for gaps in itertools.product((1,2),repeat=m-1):
        us=[0]
        for gap in gaps: us.append(us[-1]+gap)
        for ds in itertools.product(range(6),repeat=m):
            if sum(ds)>5: continue
            vs=[2*u-d for u,d in zip(us,ds)]
            if any(v>=w for v,w in zip(vs,vs[1:])): continue
            if any(vs[i+1]>2*us[i] for i in range(m-1)): continue
            found.append((tuple(us),ds))
assert set(found)==set(patterns) and len(found)==6

P=5+7*Y+Y**2
P1=4+Y
A={0:[(0,1)],
   1:[(1,1),(2,(P+z*P1+2*z*z)/2)],
   2:[(2,sp.Rational(15,2)+5*Y+3*z),
      (3,13+sp.Rational(139,6)*Y+sp.Rational(49,6)*Y**2+Y**3/2+
         z*(sp.Rational(27,2)+sp.Rational(59,6)*Y+sp.Rational(2,3)*Y**2)),
      (4,P**2/8+z*P*P1/4)]}

@lru_cache(None)
def ff(u,k):
    return sp.prod(u-i for i in range(k))

@lru_cache(None)
def entry(u,d,j,k):
    if d<0: return 0
    e=0
    for a,p in A[j]:
        for (m,t),coef in sp.Poly(p,Y,z).terms():
            h=d-a+m
            if h<0 or t>k or h<k-t: continue
            e+=coef*ff(u,d+m)*math.comb(h,k-t)/math.factorial(h)
    return sp.expand(e)

def coeff(us,ds,j,k):
    vs=[2*u-d for u,d in zip(us,ds)]
    result=0
    m=len(us)
    for perm in itertools.permutations(range(m)):
        sign=(-1)**sum(perm[i]>perm[l] for i in range(m) for l in range(i+1,m))
        x={(0,0):sp.S.One}
        for u,v in zip(us,[vs[p] for p in perm]):
            nxt={}
            for (a,b),c in x.items():
                for i in range(j-a+1):
                    for l in range(k-b+1):
                        e=entry(N+u,2*u-v,i,l)
                        if e: nxt[a+i,b+l]=nxt.get((a+i,b+l),0)+c*e
            x={key:sp.expand(v) for key,v in nxt.items()}
        result+=sign*x.get((j,k),0)
    return sp.expand(result)

count=0
for us,ds in patterns:
    n0=max(d-u for d,u in zip(ds,us))
    for j,k in [(0,3),(1,2),(2,1)]:
        p=coeff(us,ds,j,k)
        pp=sp.Poly(p.subs(N,N+n0),N)
        assert all(c>=0 for c in pp.coeffs()),(us,ds,j,k,pp)
        print(us,ds,(j,k),sp.factor(p))
        count+=1
print('PASS',count,'shifted-power rational polynomial signs; six exhaustive patterns')
