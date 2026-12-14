#!/usr/bin/env python3
"""New high-anchor certificate for n=27,b=8,t=3,budget=9.

Reuses only the self-contained counting primitives of the Agent30 b7 checker.
All profile/trace filters below use global delta>=2, pair-common>=1; they
do not import the stronger t=4 hypotheses.  Spec is the full actual residual
intersection spectrum (degree,pair,triple,quadruple common counts).
"""
from functools import lru_cache as cache
from fractions import Fraction as Q
from itertools import product
from math import prod
from collections import Counter
import json,sys
import order27_high_agent30 as B

M,b,g,t,A,LG=24,8,5,3,9,(2,1)
MASKS,X,Y,UN,I,PS,ADJ,PAIRS=B.MASKS,B.X,B.Y,B.UN,B.I,B.PS,B.ADJ,B.PAIRS
C,comps,prob,lin2,cost=B.C,B.comps,B.prob,B.lin2,B.cost

def profiles(u):
    # Enumerate every bin composition, quotienting only by permutations of D.
    for a in comps(u,6):
        if any(a>tuple(a[p] for p in P) for P in PS): continue
        yield a

def valid_graphs(a):
    xs=[sum(a[j] for j in X[i]) for i in range(3)]
    for D in ADJ:
        if any(xs[i]+D[i].bit_count()<LG[0] for i in range(3)):continue
        if any(a[Y[i]]+int((D[i]&(7^(1<<i)))==(7^(1<<i)))<LG[1] for i in range(3)):continue
        valid=True
        for p,q in PAIRS:
            w=sum(c for c,k in zip(a,MASKS) if (k&p)==p or (k&q)==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1) and ((D[i]&p)==p or (D[i]&q)==q))
            if w+z+(p|q).bit_count()<b:valid=False;break
        if valid:yield D

def lows(a): return tuple(i for i in range(3) if sum(a[j] for j in X[i])<=10)

def direct(a):
    low=lows(a)
    if any(a[Y[i]]==0 for i in low):return 'empty-bin'
    if any(a[Y[i]]+a[Y[j]]<=7 for i in low for j in low if i<j):return 'bin'
    return None

@cache(None)
def lextraces(a,d,D,tmin=0):
    checks=[]
    for p,q in PAIRS:
        for p,q in ((p,q),(q,p)):
            wc=sum(c for c,k in zip(a,MASKS) if k&q==q)
            z=sum(1 for i in range(3) if not((p|q)>>i&1) and (D[i]&q)==q)
            need=b-(p|q).bit_count()-1-wc-z
            if need>0:checks.append((tuple(j for j,k in enumerate(MASKS) if k&p==p and k&q!=q),need))
    degs=[]
    for q in range(1,8):
        js=tuple(j for j,k in enumerate(MASKS) if k&q==q)
        wc=sum(a[j] for j in js)
        z=sum(1 for i in range(3) if not(q>>i&1) and (D[i]&q)==q)
        degs.append((js,b-1-q.bit_count()-wc-z))
    out=[]
    for m in product(*(range(v+1) for v in a)):
        if sum(m)<tmin:continue
        if any(m[Y[i]]==0 for i in lows(a)):continue
        if any(sum(m[j] for j in X[i])<LG[1] for i in range(3)):continue
        if any(sum(m[j] for j in js)<need for js,need in checks):continue
        dv=max(d,max(z+sum(m[j] for j in js) for js,z in degs))
        if any(m[Y[i]]==0 and sum(m[j] for j in UN[i])<dv-a[I[i]]+int(bool(D[i]))+int(dv>sum(a[j] for j in X[i])+D[i].bit_count()) for i in range(3)):continue
        out.append((m,max(0,dv-sum(m))))
    ret=[]
    for m,h in sorted(out,key=lambda a:sum(a[0])+a[1]):
        if any(k<=h and all(x<=y for x,y in zip(o,m)) for o,k in ret):continue
        ret.append((m,h))
    return tuple(ret)

def strategies(a,D):
    for Dc in product(range(3),repeat=3):
        if next((x for x in Dc if x),1)!=1:continue
        nd=sum(x!=0 for x in Dc)
        Rmask=sum(1<<i for i in range(3) if Dc[i]==1)
        Bmask=sum(1<<i for i in range(3) if Dc[i]==2)
        cross=tuple(bool(k&Rmask) and bool(k&Bmask) for k in MASKS)
        if sum(c for c,ok in zip(a,cross) if not ok)+nd>A:continue
        choices=[tuple((r,c-r) for r in range(c+1)) if not ok else tuple((r,s) for r in range(c+1) for s in range(c-r+1)) for c,ok in zip(a,cross)]
        for rb in product(*choices):
            R,S=zip(*rb);r,s=sum(R),sum(S)
            if r+s+nd>A or not(r or Rmask) or not(s or Bmask):continue
            if not nd and r>s:continue
            if any(Dc[i]==0 and ((not D[i]&Rmask and not sum(R[j] for j in X[i])) or (not D[i]&Bmask and not sum(S[j] for j in X[i]))) for i in range(3)):continue
            yield Dc,R,S

@cache(None)
def cap(L,r,s):
    return max(y for y in range(M+1-r-s) if cost(M,b,g,L,t,LG,t,t,r,s,0,y)<=A-t-r-s)

@cache(None)
def failfront(L,r,s,K,cap_sum,capx,capy):
    out=[];besty=capy+1
    for x in range(capx+1):
        hi=min(capy,cap_sum-x,besty-1)
        if hi<0:break
        for y in range(hi+1):
            if cost(M,b,g,L,t,LG,t,t,r,s,x,y)>K:
                out.append((x,y));besty=y;break
        if besty==0:break
    return tuple(out)

def solve(a,D,L):
    e=M-sum(a);d=L[0]
    ts=tuple(set(m for m,h in lextraces(a,d,D)))
    if not ts:return Q(0),None
    # Use the minimum triple-common set C, size lambda_3=3, as red seed.
    seed=L[2]
    c0,c1=cap(L,seed,0),cap(L,seed,1)
    q=e-c0-1
    if d==11 and e==12:
        # Terminal incidence closes every case where the seed meets E.
        q=0
    if q<0:return Q(0),'mono'
    good_ts=tuple(set(m for m,h in lextraces(a,d,D,d-e+c1+2)))
    if not good_ts:return Q(0),None
    ts=tuple(sorted(set(ts)|set(good_ts)))
    good=tuple(i for i,m in enumerate(ts) if m in good_ts)
    denom=tuple(prod(C(c,k) for c,k in zip(a,m)) for m in ts)
    @cache(None)
    def num(R):return tuple(prod(C(c-r,k) for c,r,k in zip(a,R,m)) for m in ts)
    for Dc,R,S in strategies(a,D):
        r,s=sum(R),sum(S);nd=sum(x!=0 for x in Dc);K=A-nd-r-s
        both=tuple(x+y for x,y in zip(R,S))
        pr,pb=num(R),num(S)
        cs=e if not any(num(both)) else 2*e
        f=failfront(L,r,s,K,cs,e if any(pr) else 0,e if any(pb) else 0)
        for al,be in lin2(f):
            den=al.denominator*be.denominator
            al0,be0=al.numerator*be.denominator,be.numerator*al.denominator
            z0=Q(0);z1=Q(0);reject=False
            for i in good:
                n,de=al0*pr[i]+be0*pb[i],den*denom[i]
                if n*e>=de:reject=True;break
                if n*z0.denominator>de*z0.numerator:z0=Q(n,de)
            if reject:continue
            if q:
                for i in range(len(ts)):
                    n,de=al0*pr[i]+be0*pb[i],den*denom[i]
                    if n*z1.denominator>de*z1.numerator:z1=Q(n,de)
            z=(e-q)*z0+q*z1
            if z<1:return z,(Dc,R,S,str(al),str(be))
    return None,None

def main():
    rows=[];fails=[]
    for L,hi in (((11,6,3,1),13),((12,6,3,1),12),((13,6,3,1),9),((13,7,3,1),9)):
        for u in range(7,hi+1):
            counts=Counter();worst=Q(0)
            for a in profiles(u):
                for D in valid_graphs(a):
                    why=direct(a)
                    if why:counts[why]+=1;continue
                    z,w=solve(a,D,L)
                    if z is None:
                        counts['unclosed']+=1;fails.append((L,u,a,D))
                    else:
                        counts['empty' if w is None else 'score']+=1;worst=max(worst,z)
            row=dict(L=L,u=u,counts=dict(counts),worst=str(worst))
            rows.append(row);print(json.dumps(row,sort_keys=True),flush=True)
            lextraces.cache_clear();prob.cache_clear();failfront.cache_clear();B.clear_repairs()
    print(json.dumps(dict(status='PASS' if not fails else 'RESIDUAL',rows=rows,fails=fails),sort_keys=True),flush=True)

if __name__=='__main__':main()
