#!/usr/bin/env python3
"""Exact diagnostics for mixed dual-rank normalization via raw Newton paths."""
from functools import lru_cache
from fractions import Fraction as F
from math import comb
from random import Random

def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return tuple(p)
def add(p,q):
    a=[0]*max(len(p),len(q))
    for i,x in enumerate(p):a[i]+=x
    for i,x in enumerate(q):a[i]+=x
    return trim(a)
def shift(p,k):return (0,)*k+p if p else ()
def mul(p,q):
    if not p or not q:return ()
    a=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        if x:
            for j,y in enumerate(q):a[i+j]+=x*y
    return trim(a)
def neg(p):return tuple(-x for x in p)
def det(M):
    m=len(M);dp={0:(1,)}
    for i in range(m):
        nd={}
        for mask,p in dp.items():
            for j,q in enumerate(M[i]):
                if mask>>j&1 or not q:continue
                z=mul(p,q)
                if (mask>>(j+1)).bit_count()%2:z=neg(z)
                h=mask|1<<j;nd[h]=add(nd.get(h,()),z)
        dp=nd
    return dp.get((1<<m)-1,())
@lru_cache(None)
def raw(n,l):
    row=[()]*n+[(1,)]
    for j in [None]*l+list(range(l,n)):
        out=[()]*(len(row)+1)
        for u,p in enumerate(row):
            out[u]=add(out[u],shift(p,u))
            if j is not None:out[u]=add(out[u],shift(p,j))
            out[u+1]=add(out[u+1],p)
        row=out
    return row
def entry(u,c):
    n,l=c;p=raw(n,l)
    return p[u] if u<len(p) else ()
def val(p):return next(i for i,x in enumerate(p) if x)
def C2(n):return n*(n-1)//2
def divide_monic(p,d):
    p=list(p);a=[0]*max(0,len(p)-len(d)+1)
    while len(p)>=len(d):
        j=len(p)-len(d);x=p[-1];a[j]=x
        for i,y in enumerate(d):p[i+j]-=x*y
        p=list(trim(p))
    assert not p
    return trim(a)
@lru_cache(None)
def qfac(n):
    p=(1,)
    for h in range(1,n+1):p=mul(p,(1,)*h)
    return p
def gram(C,U,V):
    a=det([[entry(u,c) for c in C] for u in U]);b=det([[entry(v,c) for c in C] for v in V])
    if not a or not b:return ()
    E=sum(C2(u)+C2(v)-(n-l)*(n-l-1)+l-2*l*l-4*l*(n-l) for (n,l),u,v in zip(C,U,V))
    p=mul(a,b)
    if E<0:assert not any(p[:-E]);p=p[-E:]
    else:p=shift(p,E)
    A=sum(n*(n-1)+l for n,l in C)
    assert val(p)>=A and min(p)>=0
    D=(1,)
    for (n,l),u,v in zip(C,U,V):
        k=n-l
        f=divide_monic(qfac(min(u,v)),mul(qfac(l),qfac(k)))
        den=(1,)
        for h in range(1,min(k,max(u,v)//2)+1):den=mul(den,(1,)+(0,)*(h-1)+(1,))
        g=divide_monic(qfac(max(u,v)),den)
        assert min(f)>=0 and min(g)>=0
        p=mul(p,mul(f,g))
        for h in range(max(u,v)//2+1,k+1):D=mul(D,(1,)+(0,)*(h-1)+(1,))
    ans=divide_monic(p,D)
    hs=[h for (n,l),u,v in zip(C,U,V) for h in range(max(u,v)//2+1,n-l+1)]
    s=len(hs);d=sum(hs);V2=sum(F(h*h,4) for h in hs);R=max(F(1),F(max(hs,default=0),3));m=max(0,s-3)
    ok=s<=2 or (F(A)-F(d,2)-m*(1+R)>=0 and (F(A)-F(d,2)-m*(1+R))**2>=4*V2*m)
    if ok:
        assert all(sum(x*comb(j,h) for j,x in enumerate(ans) if j>=h)>=0 for h in range(len(ans)))
    return ans,ok
def main():
    count=0
    for n in range(1,10):
        for l in range(n+1):
            for a in range(n+1):
                p=entry(n+a,(n,l));lower=l*(n-a)+C2(n-a)-C2(max(l-a,0))
                assert val(p)>=lower and min(p)>=0;count+=1
    print('PASS raw entry valuations',count)
    rng=Random(701303)
    rawcount=gramcount=certcount=0
    for L in range(1,4):
        allc=[(n,l) for n in range(L,9) for l in range(L+1)]
        for _ in range(180):
            C=sorted(rng.sample(allc,rng.choice([2,3,4])))
            ranks=sorted(set(n for n,l in C))
            if any(b-a<L for a,b in zip(ranks,ranks[1:])):continue
            U=sorted(rng.sample(range(ranks[0],2*ranks[-1]+1),len(C)))
            V=sorted(rng.sample(range(ranks[0],2*ranks[-1]+1),len(C)))
            for W in [U,V]:
                p=det([[entry(u,c) for c in C] for u in W]);assert not p or min(p)>=0;rawcount+=1
            if not all(n<=u<=2*n and n<=v<=2*n for (n,l),u,v in zip(C,U,V)):continue
            if gramcount>=100:continue
            x=gram(C,U,V)
            if x:gramcount+=1;certcount+=x[1]
    print('PASS raw mixed minors',rawcount,'nonzero normalized Gram polynomials',gramcount,'certified',certcount)
    assert F(3,16)+F(1,160)+F(1,16*1600)<F(97,500)
    assert F(41,80)*(F(1,40)+F(2,3))<F(71,200)
    v=F(7,96)+F(1,320)+F(5,96*1600)
    assert 4*v*F(41,80)*F(9,8)<F(21,50)**2
    assert F(97,500)+F(71,200)+F(21,50)<F(39,40)
    print('PASS four exact uniform threshold inequalities')
if __name__=='__main__':main()
