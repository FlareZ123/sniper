#!/usr/bin/env python3
"""Search homogeneous padding of the known external weighted Dao example.

All computations after H^2 free-module projection (A76's certificate) are in
C[w,F,T], with weights 1,6,15, then C[u,F,T], u=w^3.
A nonmember here is a valid counterexample in C[x,y,z] by free-module projection.
Modular nonmembership is checked over Q before any claim.
"""
from itertools import product
from functools import lru_cache
from fractions import Fraction
import random

P=1000003
ZERO=(0,0,0)
ONE={ZERO:1}

def add(a,b):
    c=dict(a)
    for k,v in b.items():
        c[k]=c.get(k,0)+v
        if not c[k]: del c[k]
    return c

def scale(a,n): return {k:v*n for k,v in a.items() if v*n}
def mul(a,b):
    c={}
    for (i,j,k),v in a.items():
        for (r,s,t),w in b.items():
            z=(i+r,j+s,k+t)
            c[z]=c.get(z,0)+v*w
    return {k:v for k,v in c.items() if v}
def power(a,n):
    x=ONE
    while n:
        if n&1:x=mul(x,a)
        n//=2
        if n:a=mul(a,a)
    return x
def mon(i,j,k):return {(i,j,k):1}
def shift(a,m):return {tuple(i+j for i,j in zip(k,m)):v for k,v in a.items()}
@lru_cache(None)
def basis(d,weights):
    if d<0:return ()
    w,f,t=weights
    return tuple((i,j,k) for k in range(d//t+1) for j in range((d-t*k)//f+1)
                 for i in [(d-t*k-f*j)//w] if w*i+f*j+t*k==d)
def sub(a,r=0):
    assert all(i%3==r for i,j,k in a)
    return {((i-r)//3,j,k):v for (i,j,k),v in a.items()}

H3=add(scale(mon(0,5,0),1728),scale(mon(0,0,2),-1))
M=scale(add(add(scale(mon(15,0,0),3),scale(mon(9,1,0),10)),scale(mon(3,2,0),15)),9)
B=add(M,mon(0,0,1))
C=add(M,scale(mon(0,0,1),-1))
Q=add(mon(1,1,0),mon(7,0,0))

def instance(mult,degs):
    U,V,W,Z=mult
    b,c,q=mul(B,V),mul(C,W),mul(Q,Z)
    gens=[sub(mul(H3,power(U,3))),sub(power(b,3)),sub(power(c,3)),sub(power(q,3))]
    raw=power(mul(mul(U,b),mul(c,q)),2)
    dd=2*sum(degs)-20
    r=dd%3
    target=sub(raw,r)
    d=(dd-r)//3
    assert all(i+2*j+5*k==d for i,j,k in target)
    cols=[]
    for a,e in zip(gens,degs):
        assert all(i+2*j+5*k==e for i,j,k in a)
        cols.extend(shift(a,m) for m in basis(d-e,(1,2,5)))
    return cols,target,d

def eliminate(cols,target,d,mod):
    rows=basis(d,(1,2,5));loc={r:i for i,r in enumerate(rows)}
    piv={}
    def vec(a):
        if mod:return {loc[k]:v%mod for k,v in a.items() if v%mod}
        return {loc[k]:Fraction(v) for k,v in a.items() if v}
    def red(v):
        while v:
            k=min(v)
            if k not in piv:return v
            c=v[k]
            for j,w in piv[k].items():
                n=v.get(j,0)-c*w
                if mod:n%=mod
                if n:v[j]=n
                else:v.pop(j,None)
        return v
    for a in cols:
        v=red(vec(a))
        if v:
            k=min(v)
            c=pow(v[k],-1,mod) if mod else 1/v[k]
            piv[k]={i:(x*c%mod if mod else x*c) for i,x in v.items()}
    rem=red(vec(target))
    return len(piv),len(rows),rem

def check(mult,degs):
    cols,t,d=instance(mult,degs)
    rank,dim,rem=eliminate(cols,t,d,P)
    if not rem:return False,(rank,dim)
    exact,_,r=eliminate(cols,t,d,None)
    if r:
        print("EXACT NONMEMBER",degs,"multipliers",mult,"rank",exact,"dim",dim,
              "residual",[(k,str(v)) for k,v in sorted(r.items())],flush=True)
        return True,(exact,dim)
    print("modular false positive",degs,rank,dim,exact,flush=True)
    return False,(exact,dim)

def randompoly(rng,bs):
    # Include a few deliberately sparse coefficients and signs.
    support=rng.sample(bs,rng.randint(1,min(3,len(bs))))
    return {m:rng.choice([-3,-2,-1,1,2,3]) for m in support}

def main():
    ok,_=check([ONE]*4,[10,15,15,7])
    assert ok,"must reproduce known unequal-degree example"
    count=0; found=0
    for d in range(15,26):
        bs=[basis(d-i,(1,6,15)) for i in [10,15,15,7]]
        # exhaustive monomial multipliers in the low-degree range
        for ms in product(*bs):
            result,_=check([{m:1} for m in ms],[d]*4)
            count+=1
            if result:found+=1;return
        print("monomial complete",d,"cases",count,flush=True)
    rng=random.Random(1717)
    for d in range(15,33):
        bs=[basis(d-i,(1,6,15)) for i in [10,15,15,7]]
        for k in range(20):
            result,_=check([randompoly(rng,z) for z in bs],[d]*4)
            count+=1
            if result:found+=1;return
        print("random complete",d,"cases",count,flush=True)
    print("PASS search completed",count,"equal-degree cases; exact counterexamples",found,flush=True)
if __name__=="__main__":main()
