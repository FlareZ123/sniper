#!/usr/bin/env python3
"""Exact checks of sparse-mask pure bands, symmetric-power cutoff, and reflection.
No reliance on numerical roots or external libraries. Random seed fixed.
"""
from random import Random
from math import comb, gcd
from argparse import ArgumentParser

def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                p[i+j]+=x*y
    return p

def geo(n,s=1):
    p=[0]*(s*(n-1)+1)
    for j in range(0,len(p),s):p[j]=1
    return p

def diff(n): return [1]+[0]*(n-1)+[-1]

def inverse(p,n):
    assert p[0]==1
    e=[]
    for j in range(n):e.append((j==0)-sum(p[i]*e[j-i] for i in range(1,min(j+1,len(p)))))
    return e

def first_aux(p,bound):
    e=[]
    for j in range(bound):
        e.append((j==0)-sum(p[i]*e[j-i] for i in range(1,min(j+1,len(p)))))
        if abs(e[-1])>=2:return e
    raise AssertionError('theorem violation')

def brown(r,n):
    # Independent convolution using R B=(R-S_L)/(1-z).
    b=[];h=0
    for j in range(n):
        if j<len(r):h+=r[j]-1
        b.append(h-sum(r[i]*b[j-i] for i in range(1,min(j+1,len(r)))))
    return b

def sparse(p,q):
    z=[0]*((len(p)-1)*q+1)
    z[::q]=p
    return z

def check(r,t,p,q):
    L=len(r);d=len(p)-1;a=len(t);S=d-1;M=comb(d+2,3)
    assert L+a==q*d and 1<=a<q and t[0]==1 and t[-1]>0
    assert r[0]==r[1]==1 and r[-1]>0 and min(r)>=1
    assert all(r[j]<=2*r[j-1] for j in range(1,L))
    assert mul(mul(r,[1,-2,1]),t)==sparse(p,q)
    assert sum(p)==sum(i*x for i,x in enumerate(p))==0
    rec=p==p[::-1]
    N=(M-d+2)//2 if rec else M  # ceil((M-d+1)/2)
    e=first_aux(p,N);star=len(e)-1
    F=q*star+1 if e[-1]>=2 else q*(star+d)
    b=brown(r,F)
    assert b[-1]<0
    # Verify both pure bands for every tested auxiliary coefficient whose index is present.
    for s,x in enumerate(e):
        if q*s<F: assert b[q*s]==1-x
        j=q*(s+d)-1
        if j<F:assert b[j]==1+t[-1]*x
    # Extend exact recurrence backwards independently and compare anti-reflection.
    if rec:
        m=max(d,len(e));ep=inverse(p,m);ex={i:x for i,x in enumerate(ep)}
        for n in range(d-1,-m,-1):
            ex[n-d]=-sum(p[i]*ex[n-i] for i in range(d))//p[-1]
        assert all(ex[n]==0 for n in range(-d+1,0))
        assert all(ex[-d-n]==-ep[n] for n in range(m))
    return F,len(e),rec

def product_case(rng,more=False):
    if not more:
        q=rng.randrange(3,10);a=rng.randrange(2,q);exception=[1,a]
    else:
        exception=[1,2,3,5];q=rng.randrange(sum(exception),sum(exception)+5)
    steps=rng.sample(range(1,5),rng.randrange(0,4));steps.sort()
    p=[1];r=[1]
    for i,s in enumerate(exception):
        g=(s//gcd(q,s))*rng.randrange(2,7)
        if i==0:g=max(g,max(steps,default=1)+1)
        n=q*g//s
        r=mul(r,geo(n,s));p=mul(p,diff(g))
    for h in steps:
        n=rng.randrange(2,5)
        r=mul(r,geo(n,q*h));p=mul(p,geo(n,h))
    t=geo(exception[1])
    for s in exception[2:]:t=mul(t,diff(s))
    return r,t,p,q

def nonrec_case(rng):
    q=2*rng.randrange(2,5)
    base=mul(geo(q),geo(q//2,2)) # S_q(z)^2/(1+z)
    while True:
        p0=[1]+[rng.randrange(1,5) for _ in range(rng.randrange(1,7))]
        r=mul(base,sparse(p0,q))
        if all(r[j]<=2*r[j-1] for j in range(1,len(r))):break
    return r,[1,1],mul([1,-2,1],p0),q

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--cases',type=int,default=100);args=ap.parse_args()
    rng=Random(771306);positions=0;reciprocal=0;aux=0
    for i in range(args.cases):
        case=nonrec_case(rng) if i%5==0 else product_case(rng,i%5==1)
        f,e,r=check(*case);positions+=f;aux+=e;reciprocal+=r
    print(f'PASS {args.cases} exact sparse cases ({reciprocal} reciprocal), {positions} Brown positions, {aux} auxiliary coefficients')
