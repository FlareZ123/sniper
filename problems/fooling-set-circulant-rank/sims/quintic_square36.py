#!/usr/bin/env python3
"""Exact universal rank certificate for (1,5,2), no prime sampling."""
from fixed_exponent_rank36 import requirements, weights, power, rank, positive, subst, reduce_power
from square_square36 import con, var, add, sub, mul
from math import comb
from functools import lru_cache
from subprocess import run
from itertools import product
import sys

EX=(1,5,2)
B,R=requirements(EX)
data=f'{len(B)} {len(R)}\n'+''.join(f'{len(r)} '+' '.join(map(str,r))+'\n' for r in R)
M=list(map(int,run([sys.argv[1]],input=data,text=True,capture_output=True,check=True).stdout.split()))
assert len(B)==36 and len(R)==380 and len(M)==len(set(M))==51414
p,q,d=map(var,range(3));E=power(p,5);F=power(q,2)
count=0

@lru_cache(None)
def mon(i,j,D,lo,hi):
    L=dict(lo);U=dict(hi);P={}
    for h in range(j+1):
        coeff=mul(con(comb(j,h)),power(L,j-h),power(U,h),power(p,i))
        for k in range(D-j+1):
            for e,c in coeff.items():
                ex=(e[0],h+k,0)
                P[ex]=P.get(ex,0)+c*comb(D-j,k)
    return P

def bern(P,D,lo,hi,pmin):
    assert all(k==0 for i,j,k in P)
    Q=add(*(mul(con(c),mon(i,j,D,tuple(sorted(lo.items())),tuple(sorted(hi.items()))))
            for (i,j,k),c in P.items()))
    return subst(Q,[add(p,con(pmin)),q,d])

def tests(V,W,middle=True):
    def ts(r):return add(mul(r,V),W,con(-1))
    def tl(r):return add(mul(V,W),r,con(-1))
    out=[('midlo',add(p,con(2)),ts(add(p,con(2)))),
         ('midhi',add(q,con(-2)),ts(add(q,con(-2))))] if middle else []
    return out+[('rlo',add(q if middle else p,con(2)),ts(add(q if middle else p,con(2)))),
                ('rmi',add(W,con(-2)),ts(add(W,con(-2)))),
                ('rhi',add(W,con(2)),tl(add(W,con(2)))),
                ('slope',con(0),con(1))]

def wp(label,rr):
    if label!='slope':return weights(B,[rr,p,q])
    return [sub(a,b) for a,b in zip(weights(B,[con(2),p,q]),weights(B,[con(1),p,q]))]

# q<p. Middle order direct and largest-r endpoints.
q0=add(p,con(3));r0=add(q0,q,con(2));p0=add(r0,d,con(2))
w=weights(B,[r0,p0,q0]);t=add(mul(r0,power(q0,2)),power(p0,5),con(-1))
for s in M:assert positive(sub(rank(s,w),t)),('q<r<p',s)
count+=len(M)
p0=add(q0,q,con(2))
for label,rr,t in tests(F,E,False):
    w=[subst(P,[p0,q0,d]) for P in wp(label,rr)]
    t=subst(t,[p0,q0,d])
    for s in M:assert positive(sub(rank(s,w),t)),('q<p',label,s)
    count+=len(M)
# p<q<p^2. The quartic homogeneous interval argument applies verbatim.
for label,rr,t in tests(F,E):
    w=wp(label,rr);D=max(j for P in w+[t] for i,j,k in P)
    transform=lambda P:bern(P,D,add(p,con(2)),add(power(p,2),con(-2)),3)
    w=[transform(P) for P in w];t=transform(t)
    for s in M:assert positive(sub(rank(s,w),t)),('smallq',label,s)
    count+=len(M)
print('11 checks per mask for q<p or p<q<p^2 PASS',flush=True)

# q>=p^2+2: split by the order of p^5 and q^2. Three exact
# substitutions use d=U-V>=0, not approximations.
bad=[]
for region in ['largeF','largeE']:
    V,W,wi,vi,wd,vd=(E,F,1,0,2,5) if region=='largeF' else (F,E,0,1,5,2)
    p0=add(p,con(3));q0=add(power(p0,2),q,con(2))
    for label,rr,t in tests(V,W):
        w=wp(label,rr)
        def tr(P,i):
            if i==1:P=reduce_power(P,wi,wd,add(V,d))
            if i==2:P=reduce_power(P,vi,vd,sub(W,d))
            return subst(P,[p0,q0,d])
        ws=[[tr(v,i) for v in w] for i in range(3)];ts=[tr(t,i) for i in range(3)]
        fail=[]
        for s in M:
            if not any(positive(sub(rank(s,w0),t0)) for w0,t0 in zip(ws,ts)):
                fail.append(s)
        print(region,label,len(fail),'exceptions',flush=True)
        bad.extend((region,label,s) for s in fail)
        count+=len(M)
assert count==1182522
assert len(bad)==306
assert { (region,label):sum((r,l)==(region,label) for r,l,s in bad)
        for region,label,_ in bad }=={('largeF','rhi'):15,('largeE','rmi'):138,('largeE','rhi'):153}

# The shared top-top + r-p-top pair gives the analytic inequality
# in the manuscript for E>=F at r=E+-2.
pair=(1<<B.index((0,5,2)))|(1<<B.index((1,5,0)))
remaining=[]
for region,label,s in bad:
    if region=='largeE' and s&pair==pair:continue
    assert label=='rhi'
    remaining.append((region,s))
assert len(remaining)==30

# Refine q>=p^2+2 using p=3 separately, then p>=5 and the
# interval q<=2p^2 or the unbounded region q>=2p^2.
def variants(P,region):
    W,V,wi,vi,wd,vd=(F,E,1,0,2,5) if region=='largeF' else (E,F,0,1,5,2)
    pols=[P,reduce_power(P,wi,wd,add(V,d)),reduce_power(P,vi,vd,sub(W,d))]
    p0=add(p,con(5));q0=add(mul(con(2),power(p0,2)),q)
    high=any(positive(subst(T,[p0,q0,d])) for T in pols)
    # For p>=5 and q<=2p^2, F<=4p^4<p^5, so largeF is empty.
    low=(region=='largeF' or
         positive(bern(P,max(j for i,j,k in P),add(power(p,2),con(2)),mul(con(2),power(p,2)),5)))
    # p=3: E=243; q odd prime>=11; if F>=E then q>=17, otherwise q=11,13.
    small=(positive(subst(P,[con(3),add(q,con(17)),d])) if region=='largeF'
           else all(positive(subst(P,[con(3),con(v),d])) for v in [11,13]))
    return high and low and small

direct=0;architecture=0;extra=0
for region,s in remaining:
    S={b for i,b in enumerate(B) if s>>i&1}
    W=F if region=='largeF' else E;r=add(W,con(2))
    w=weights(B,[r,p,q]);T=add(mul(E,F),r,con(-1));gap=sub(rank(s,w),T)
    if variants(gap,region):
        direct+=1
        continue
    J=max(j for i,j,k in S if i==1);K=max(k for i,j,k in S if i==1)
    assert 1<=J<5 and K==1
    allowed_r={(1,J,0),(1,0,1)}
    assert all(i==0 or (i,j,k) in allowed_r for i,j,k in S)
    forbidden=[(i,j,k) for i,j,k in B if (i==1 and (i,j,k) not in allowed_r)
               or (i==0 and (j,k) in [(5,1),(J,2)])]
    assert not S.intersection(forbidden)
    # Selective conductor coset lemma forces any realizable extension of S
    # to contain at least one forbidden block. At the endpoint each alone
    # suffices to reach T. The checked nonnegative slope extends beyond it.
    for b in forbidden:
        assert variants(add(gap,w[B.index(b)]),region),(region,s,b)
        extra+=1
    architecture+=1
assert (direct,architecture,extra)==(16,14,252)
print('PASS: 1182522 coefficient tests; 276 forced-pair exclusions; 16 refined direct and 14 selective-coset exceptions; 252 added-orbit checks')
