#!/usr/bin/env python3
"""Exact endpoint derivative diagnostics for arbitrary straight lower shapes."""
from math import comb, factorial
from fractions import Fraction
from itertools import combinations
from collections import Counter
from functools import lru_cache
from random import Random
import sys

def bc(n,j):
    if j<0:return 0
    if n>=0:return comb(n,j) if j<=n else 0
    return (-1)**j*comb(j-n-1,j)

def db(n,j):
    if j<=0:return Fraction(0)
    factors=[n-i for i in range(j)]
    if 0 in factors:
        v=1
        for x in factors:
            if x:v*=x
        return Fraction(v,factorial(j))
    v=1
    for x in factors:v*=x
    return Fraction(v,factorial(j))*sum((Fraction(1,x) for x in factors),Fraction(0))

def det(A):
    n=len(A)
    if not n:return 1
    A=[list(map(Fraction,row)) for row in A];sign=1;v=Fraction(1)
    for i in range(n):
        if not A[i][i]:
            j=next((j for j in range(i+1,n) if A[j][i]),None)
            if j is None:return 0
            A[i],A[j]=A[j],A[i];sign=-sign
        p=A[i][i];v*=p
        for j in range(i+1,n):
            z=A[j][i]/p
            if z:
                for h in range(i+1,n):A[j][h]-=z*A[i][h]
            A[j][i]=0
    return v*sign

def derivative(lam,mu,t):
    n=len(lam);mu=tuple(mu)+(0,)*(n-len(mu))
    A=[[bc(t-1+lam[i]-mu[j],lam[i]-mu[j]-i+j) for j in range(n)] for i in range(n)]
    D=[[db(t-1+lam[i]-mu[j],lam[i]-mu[j]-i+j) for j in range(n)] for i in range(n)]
    return sum(det(A[:i]+[D[i]]+A[i+1:]) for i in range(n))

def minors(nu,k):
    l=len(nu);A=[[bc(k-a,b-a+q) for q in range(l+1)] for a,b in enumerate(nu,1)]
    return [det([row[:q]+row[q+1:] for row in A]) for q in range(l+1)]

def beta(a,b):
    # integral x^a (1-x)^b
    return Fraction(factorial(a)*factorial(b),factorial(a+b+1))

def integral(M,a,b):return sum(m*beta(a,b+q) for q,m in enumerate(M))

def strict_straight(lam,k):
    return det([[bc(k-i,v-i+j) for j in range(len(lam))] for i,v in enumerate(lam)])

def height(nu):return max((a+i for i,a in enumerate(nu)),default=0)

def parts(h,prev=None,a=1):
    if prev is None:prev=h
    yield ()
    for i in range(1,min(prev,h+1-a)+1):
        for r in parts(h,i,a+1):yield (i,)+r

def check(r,c,nu):
    m=sum(nu);b=max(c+1,height(nu)+1);k=max(r,b)-1;N=r+c+1+m
    if k!=c and k!=r-1:return False
    M=minors(nu,k);assert min(M)>=0 and M[-1]>0
    d=derivative((r+c,c+1)+nu,(c,),-k)
    if k==r-1:
        S=strict_straight((c+1,)+nu,k)
        I=integral(M,k+1,c)
        predicted=(-1)**(N-1)*(S/Fraction(r)+(-1)**(c+1)*I)
        if r>b:
            assert S>=M[0]>0
            assert all(v<=M[0]*comb(c+q,q) for q,v in enumerate(M))
            assert I<=M[0]*beta(k-c,c)<S/Fraction(r)
        else:assert S==0
    else:
        assert k==c and r<=c
        I0=integral(M,c,0);I1=integral(M,c+1,r-1)
        assert 0<I1<I0
        predicted=(-1)**(c+m)*((-1)**r*comb(c,r)*I0+I1)
    assert d==predicted,(r,c,nu,d,predicted)
    assert d!=0 and ((-1)**(N-1)*d<0)==(r==b and c%2==0),(r,c,nu,d)
    return True

@lru_cache(None)
def paths(a,v,e,k):
    """x-coordinate at levels a..k, east=+1, north=0."""
    x=a-v;n=k-a;ne=e-x
    if ne<0 or ne>n:return ()
    out=[]
    for es in combinations(range(n),ne):
        es=set(es);p=[x]
        for j in range(n):p.append(p[-1]+(j in es))
        out.append(tuple(p))
    return tuple(out)

def families(nu,k,q):
    def walk(a,prev,allp):
        if a>len(nu):yield tuple(allp);return
        e=a-1 if a<=q else a
        for p in paths(a,nu[a-1],e,k):
            if prev is not None and not all(x<y for x,y in zip(prev[1:],p)):continue
            yield from walk(a+1,p,allp+[p])
    yield from walk(1,None,[])

def inject(nu,k,q,F):
    out=[];P=[]
    for a,p in enumerate(F,1):
        if a<=q:
            j=max(i for i in range(len(p)-1) if p[i]==p[i+1])
            P.append(p[j]);p=p[:j+1]+tuple(x+1 for x in p[j+1:])
        assert p[-1]==a
        if out:assert all(x<y for x,y in zip(out[-1][1:],p))
        out.append(p)
    assert all(x<y for x,y in zip(P,P[1:]))
    assert all(1-nu[0]<=x<=q-1 for x in P)
    return tuple(out),tuple(P)

def run(h=5):
    count=bad=inj=0;R=Random(16)
    for c in range(1,h+1):
        for nu in parts(c+1,prev=c+1):
            if not nu:continue
            b=max(c+1,height(nu)+1)
            for r in sorted(set([1,2,c,c+1,b,b+1,b+3])):
                if check(r,c,nu):count+=1;bad+=r==b and c%2==0
    # independent finite path enumerations check LGV minors and injection codes
    for k in range(2,min(h+2,7)):
        for nu in parts(k-1):
            if not nu or sum(nu)>8:continue
            M=minors(nu,k)
            for q,v in enumerate(M):
                seen=set()
                for F in families(nu,k,q):
                    code=inject(nu,k,q,F);assert code not in seen;seen.add(code)
                assert len(seen)==v,(nu,k,q,len(seen),v)
                inj+=len(seen)
    # larger random straight lower shapes, including lower-dominant top ties
    for _ in range(100):
        c=R.randrange(2,30);l=R.randrange(1,12)
        nu=tuple(sorted((R.randrange(1,c+2) for _ in range(l)),reverse=True));b=max(c+1,height(nu)+1)
        r=b+R.randrange(0,9);assert check(r,c,nu);count+=1;bad+=r==b and c%2==0
    print(dict(derivatives=count,wrong_sign=bad,enumerated_path_families=inj),flush=True)
if __name__=='__main__':run(int(sys.argv[1]) if len(sys.argv)>1 else 5)
