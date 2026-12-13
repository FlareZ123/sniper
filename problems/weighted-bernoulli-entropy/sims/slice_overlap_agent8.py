#!/usr/bin/env python3
"""Exact pointwise and aggregated checks of the overlap budget (small diagnostics).
The unbounded theorem is analytic; these do not replace the proof.
"""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb, lcm
import random

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0
def relation_list(weights):
    n=len(weights); fibers=defaultdict(list)
    for mask in range(1<<n):
        fibers[mask.bit_count(),sum(weights[j] for j in range(n) if mask>>j&1)].append(mask)
    R=set()
    for fiber in fibers.values():
        for a,b in combinations(fiber,2):
            v,w=a&~b,b&~a
            R.add(tuple(sorted((v,w))))
    return sorted(R),fibers
def rank(R,n):
    basis={}
    for a,b in R:
        v=[F((a>>j&1)-(b>>j&1)) for j in range(n)]
        for i in sorted(basis):
            c=v[i]
            if c:v=[x-c*y for x,y in zip(v,basis[i])]
        if any(v):
            i=next(i for i,x in enumerate(v) if x); c=v[i];basis[i]=[x/c for x in v]
    return len(basis)
def exact_slice(fibers,n):
    Q=[1]*(n+1); d=[C(n,k) for k in range(n+1)]
    for (k,_),fiber in fibers.items():
        a=len(fiber);Q[k]*=a**a
    for k in range(1,n):
        L=lcm(d[k-1],d[k],d[k+1]); a,b,c=(d[i] for i in (k-1,k,k+1))
        lhs=b**(2*L)*Q[k-1]**(L//a)*Q[k+1]**(L//c)
        rhs=a**L*c**L*Q[k]**(2*L//b)
        assert lhs>=rhs
        if len([1 for (l,_) in fibers if l==1])>1: assert lhs>rhs
def active(mask,r):
    a,b=r; s=mask&(a|b);return int(s==a or s==b)
def verify(weights):
    n=len(weights);R,fibers=relation_list(weights);N=len(R)
    r=rank(R,n);assert N<=(3**r-1)//2
    for (k,_),fs in fibers.items():
        for m in fs: assert len(fs)==1+sum(active(m,v) for v in R)
    if r<=2:exact_slice(fibers,n)
    bsum=[0]*n;csum=[0]*n;checks=0
    for i in range(n):
      I=1<<i
      for j in range(n):
        if i==j:continue
        J=1<<j;others=[h for h in range(n) if h not in (i,j)]
        B=[v for v in R if (v[0]|v[1])&I and (v[0]|v[1])&J]
        U=[v for v in R if (v[0]|v[1])&I and not (v[0]|v[1])&J]
        V=[v for v in R if (v[0]|v[1])&J and not (v[0]|v[1])&I]
        for local in range(1<<(n-2)):
            S=sum((local>>h&1)<<a for h,a in enumerate(others));k=S.bit_count()+1
            corners=(S,S|I,S|J,S|I|J); m=[1+sum(active(s,v) for v in R) for s in corners]
            b=sum(active(S|I,v)+active(S|J,v) for v in B)
            u=Counter(active(S|I,v)-active(S,v) for v in U)
            v=Counter(active(S|J,w)-active(S,w) for w in V)
            c=u[1]*v[1]+u[-1]*v[-1]
            assert m[1]*m[2]*3**c <= m[0]*m[3]*2**b*4**c
            bsum[k]+=b;csum[k]+=c;checks+=1
    for k in range(1,n):
        B=0;D=0
        for a,b in R:
            t=a.bit_count();B+=4*t*t*C(n-2*t,k-t)
        for v in R:
          for w in R:
            if v==w:continue
            for a,b in (v,v[::-1]):
              for c,d in (w,w[::-1]):
                if a&d or b&c:continue
                P=a|c;M=b|d;H=(P|M).bit_count();A=P.bit_count()
                U=a|b;V=c|d
                pp=(a&~V).bit_count()*(c&~U).bit_count()
                nn=(b&~V).bit_count()*(d&~U).bit_count()
                D+=pp*C(n-H,k-1-(A-2))+nn*C(n-H,k-1-A)
        assert B==bsum[k] and D==csum[k]
    return r,N,checks
def scalar_checks():
    for t in range(1,101):
        assert F(t*t,C(2*t-2,t-1)) <= 2
        assert F(t*t,C(2*t-1,t-1)) <= F(4,3)
    for r in range(1,51):
        t=2*r;N=(3**r-1)//2
        A=F(14,5)*N*t*t/C(2*t-2,t-1)+F(12,5)*N*(N-1)*t*t/C(2*t-1,t-1)
        assert A < F(4*(4*r)*(4*r-1),4*r+2)
    for n in range(8,201):
        assert F(7,5)*(n+1)+8 < F(4*n*(n-1),n+2)
if __name__=='__main__':
    scalar_checks()
    cases=[(1,2,10,11,100,101), (1,999,10,990,100,900),
           (1,10,100,109,1000,10000,10999), (1,1,10,100,109),
           (1,10,100,-89,1000,991), (1,1,1), (1,2,3,4,100,200,300,400),
           (1,1,100,100), (1,1,10,100,109,100000,1000000,10000000),
           (1,2,10,11,100,101,1000000,10000000)]
    rng=random.Random(813)
    cases += [tuple(rng.sample(range(80),rng.randrange(4,9))) for _ in range(50)]
    total=Counter();count=0
    for w in cases:
        r,N,t=verify(w);total[r]+=1;count+=t
    print('PASS exact overlap charges:',len(cases),'lists, rank counts',dict(sorted(total.items())),count,'ordered corners')
