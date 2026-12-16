#!/usr/bin/env python3
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, factorial,prod
from functools import lru_cache
from SigmaSubcubic105 import add,mul,scale,integral,exp_upper

@lru_cache(None)
def profiles(p,B):
    # B is tuple of excluded colours in each active child list.
    # Enumerate counts of membership patterns, using indistinguishable colour labels.
    k=len(B)
    if not k:return [(F(1,p),)*p]
    pats=list(range(1,1<<k))
    weights=[prod((p-B[j]) if i>>j&1 else (p-B[j]-1) for j in range(k)) for i in range(1<<k)]
    out=set()
    def rec(i,left,remain,v):
        if i==len(pats):
            if any(remain):return
            w=sorted(v+[weights[0]]*left,reverse=True);z=sum(w);assert z>0
            out.add(tuple(F(x,z) for x in w));return
        mask=pats[i];js=[j for j in range(k) if mask>>j&1]
        for a in range(min([left]+[remain[j] for j in js])+1):
            rr=list(remain)
            for j in js:rr[j]-=a
            rec(i+1,left-a,rr,v+[weights[mask]]*a)
    rec(0,p,B,[])
    assert out
    # majorization pruning
    def prefix(v):return tuple(sum(v[:j]) for j in range(1,p))
    keep=[];ps=[]
    for v in sorted(out,key=prefix,reverse=True):
        t=prefix(v)
        if any(all(a>=b for a,b in zip(u,t)) for u in ps):continue
        keep.append(v);ps.append(t)
    return keep

@lru_cache(None)
def dot(A,B):return min(sum(x*y for x,y in zip(a,reversed(b))) for a in A for b in B)
def one_minus_t_pow(n):return tuple((-1)**i*comb(n,i) for i in range(n+1))
def bern(k,b):return (0,)*b+scale(one_minus_t_pow(k-b),comb(k,b))
def types(p,depth):
    out={}
    if depth==0:
        for b in range(4):out[((F(1,p-b),)*(p-b)+(F(0),)*b,)]=bern(3,b)
    elif depth==1:
        for k in range(4):
            for B in combinations_with_replacement(range(4),k):
                multiplicity=comb(3,k)*factorial(k)//prod(factorial(B.count(b)) for b in set(B))
                pr=scale((0,)*k+one_minus_t_pow(3-k),multiplicity)
                for b in B:pr=mul(pr,bern(3,b))
                a=tuple(profiles(p,B));out[a]=add(out.get(a,()),pr)
    else:raise ValueError(depth)
    tot=()
    for v in out.values():tot=add(tot,v)
    assert tot[0]==1 and not any(tot[1:]);return out

def calc(p,A,B):
    z=()
    for a,pa in A.items():
        for b,pb in B.items():
            L=dot(a,b);x=(F(1,p)-L)*F(p,p-1);assert x>=0
            z=add(z,scale(mul(pa,pb),x-x*x/2+x*x*x/3))
    return integral(z)

if __name__=='__main__':
 for p in range(4,12):
    A,B=types(p,0),types(p,1)
    k01,k11=calc(p,A,B),calc(p,B,B)
    f01,f11=exp_upper(k01),exp_upper(k11)
    print(p,len(B),sum(map(len,B)),float(k01),float(k11),float(f01),float(f11),flush=True)
