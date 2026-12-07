#!/usr/bin/env python3
"""Exact off-axis histograms and rational limiting polynomials (prime-field diagnostic)."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from math import comb, factorial, gcd
from random import Random
import numpy as np


def prime_factors(n):
    p=2;out=[]
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:out.append(n)
    return out

def primitive(p):
    fs=prime_factors(p-1)
    return next(g for g in range(2,p) if all(pow(g,(p-1)//l,p)!=1 for l in fs))

def mul(A,B):
    out=[F(0)]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):out[i+j]+=a*b
    return out

def factor(s,m,good):
    # Coefficients in z, obtained from powers of (z-1).
    out=[F(0)]*(s+1)
    for k in range(s+1):
        c=F(1,factorial(k)*m**k) if k<s else F(int(good),factorial(s)*m**(s-1))
        for j in range(k+1):out[j]+=c*comb(k,j)*(-1)**(k-j)
    return out

def predict(p,m,polys):
    """polys indexed by actual input cyclotomic class, ascending coefficients."""
    g=primitive(p);e=(p-1)//m;zeta=pow(g,e,p)
    cl={pow(zeta,i,p):i for i in range(m)}
    blocks=defaultdict(list);S=0
    for i,c in enumerate(polys):
        s=len(c)-1;S+=s-1
        w=(s*i+cl[pow(c[-1]%p,e,p)]-cl[pow((-1)**(s+1)%p,e,p)])%m
        blocks[c[0]%p].append((s,w))
    out=[F(1)]
    for block in blocks.values():
        S+=max(Counter(w for s,w in block).values())
        part=[F(0)]*(sum(s for s,w in block)+1)
        for t in range(m):
            v=[F(1)]
            for s,w in block:v=mul(v,factor(s,m,t==w))
            for j,a in enumerate(v):part[j]+=a/m
        out=mul(out,part)
    assert all(c>=0 for c in out) and sum(out)==1
    assert max(i for i,v in enumerate(out) if v)==S
    return out,S

def histogram(p,m,polys):
    e=(p-1)//m;g=primitive(p);zeta=pow(g,e,p)
    cl={pow(zeta,i,p):i for i in range(m)}
    f=np.zeros(p,dtype=np.int64)
    for x in range(1,p):
        v=0
        for c in reversed(polys[cl[pow(x,e,p)]]):v=(v*x+c)%p
        f[x]=v
    x=np.arange(p,dtype=np.int64)
    result=np.zeros(sum(len(c)-1 for c in polys)+1,dtype=np.int64)
    for a in range(1,p):
        counts=np.bincount((f-a*x)%p,minlength=p)[1:]
        h=np.bincount(counts,minlength=len(result))
        result+=h
    assert result.sum()==(p-1)**2
    return result

def run(p,m,s,kind):
    e=(p-1)//m;zeta=pow(primitive(p),e,p)
    if kind=='plus':polys=[[0]*s+[pow(zeta,i,p)] for i in range(m)]
    elif kind=='minus':polys=[[0]*s+[pow(zeta,-i,p)] for i in range(m)]
    else:
        rng=Random(5207+m*10+s);polys=[]
        for i in range(m):
            d=s-(i%2) if s>=3 else s
            polys.append([i%2]+[rng.randrange(p) for _ in range(d-1)]+[i+1])
    pred,M=predict(p,m,polys);obs=histogram(p,m,polys)
    actual=max(i for i,v in enumerate(obs) if v)
    assert actual<=M
    tv=sum(abs(float(t)-n/(p-1)**2) for t,n in zip(pred,obs))/2
    if kind=='plus':assert M==m*(s-1)+gcd(m,e+s)
    if kind=='minus':assert M==m*(s-1)+gcd(m,e-s)
    print(f'p={p:5d} m={m} s={s} {kind:5s} maximum {actual}/{M}, TV={tv:.6f}')

if __name__=='__main__':
    for p,m in [(101,2),(103,2),(1009,2),(1019,2),(4001,2),(4003,2),(1009,3),(1021,3),(4003,3),(1009,4),(4001,4),(1009,7)]:
        assert (p-1)%m==0
        for s in (2,3,4):
            for kind in ('plus','minus','mixed'):
                run(p,m,s,kind)
