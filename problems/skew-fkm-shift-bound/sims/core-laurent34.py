#!/usr/bin/env python3
"""Finite falling-moment Laurent extraction of the polynomial part for any fixed central geometry.
All arithmetic exact. The determinant size and truncation length depend only on core size,
not arm lengths. Run the separate four-cell checker for a proof application.
"""
from fractions import Fraction as F
from math import comb,factorial,prod
from itertools import combinations,product
from pathlib import Path
import runpy
fork=runpy.run_path(str(Path(__file__).with_name("three-cell-forks34.py")))
Rat,Poly=fork["Rat"],fork["Poly"]

def power_sums(z,m):
    z=F(z) if isinstance(z,int) else z
    out=[z]
    for q in range(1,m+1):
        out.append((z**(q+1)-sum(comb(q+1,i)*out[i] for i in range(q)))/(q+1))
    return out

def elem(ps,m):
    e=[F(1)]
    for h in range(1,m+1): e.append(sum((-1)**(q-1)*e[h-q]*ps[q] for q in range(1,h+1))/h)
    return e

def interval(a,b,m):
    return elem([y-x for x,y in zip(power_sums(a,m),power_sums(b,m))],m)

def mul(a,b,m):return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(m+1)]

def inverse(a,m):
    v=[F(1)]
    for j in range(1,m+1): v.append(-sum(a[i]*v[j-i] for i in range(1,j+1)))
    return v

def detseries(A,m):
    p=len(A);D={0:[F(1)]+[F(0)]*m}
    for i in range(p):
        E={}
        for mask,a in D.items():
            for j in range(p):
                if mask>>j&1:continue
                b=mul(a,A[i][j],m);sgn=(-1)**((mask>>(j+1)).bit_count());q=mask|(1<<j)
                E[q]=[x+sgn*y for x,y in zip(E.get(q,[F(0)]*(m+1)),b)]
        D=E
    return D[(1<<p)-1]

def polynomial_part(G,r,s,s_fixed=None):
    r=F(r) if isinstance(r,int) else r;s=F(s) if isinstance(s,int) else s
    a,b,e,u=G;l=len(a);p=l+1;m=sum(a)-sum(b);c=l-e;T=s-c
    if s_fixed is None and isinstance(s,F):s_fixed=int(s)
    mu=[u]+[x+1 if j<e else 0 for j,x in enumerate(b)]
    lam=[r+u]+[x+1 for x in a]
    ir=inverse(interval(0,r,m),m);is_=inverse(interval(0,s,m),m)
    A=[]
    for i in range(p):
        row=[]
        for j in range(p-1):
            aa=lam[i]-mu[j];k=aa-i+j
            if i==0:
                ext=u-mu[j]+j
                E=interval(i-j,aa,m);scale=F(1)
                for h in range(1,ext+1):scale/=r+h
                row.append([scale*x for x in mul(E,ir,m)])
            else:
                if k<0:row.append([F(0)]*(m+1));continue
                row.append([x/factorial(k) for x in interval(i-j,aa,m)])
        d=lam[i]-i+p-1;M=d+T
        # W coefficient: falling moments of elementary symmetric polynomials
        vals=[]
        for k in range(m+1):
            v=power_sums(lam[i],m);w=power_sums(lam[i]-M+k,m);z=power_sums(k,m)
            vals.append(elem([x-y+z0 for x,y,z0 in zip(v,w,z)],m))
        scale=F(1)
        if i==0:
            for h in range(1,u+l):scale/=r+h
        else:scale/=factorial(d-1)
        weights=[]
        for q in range(m+1):
            if s_fixed is not None and q>s_fixed-c:weights.append(F(0));continue
            v=scale
            for j in range(c+q):v*=s-j
            weights.append(v/(M-q))
        W=[]
        for h in range(m+1):
            W.append(sum(weights[q]*sum((-1)**(q-k)*comb(q,k)*vals[k][h] for k in range(q+1))/factorial(q) for q in range(h+1)))
        W=mul(W,is_,m)
        if i==0:W=mul(W,ir,m)
        row.append(W);A.append(row)
    return detseries(A,m)[::-1]

def geometries(m):
    out=[]
    for l in range(1,m+1):
        for cuts in combinations(range(1,m),l-1):
            a=[y-x for x,y in zip((0,)+cuts,cuts+(m,))]
            for dif in product(*(range(max(0,a[i+1]-a[i]),a[i+1]) for i in range(l-1))):
                beta=[sum(dif[i:]) for i in range(l)];alpha=[a[i]+beta[i] for i in range(l)]
                for e in range(sum(x>0 for x in beta),l):
                    for u in range(max(1,beta[0]+1 if e else 0),alpha[0]+1):out.append((tuple(alpha),tuple(beta),e,u))
    return out
