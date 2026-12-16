#!/usr/bin/env python3
"""Exact degree enumeration: rational sphere search, integer Bernstein subdivision.
Python 3 + SymPy, no floating-point decisions. SymPy Sturm fallback only for
strict polynomial positivity when dyadic subdivision has not decided.
"""
from fractions import Fraction as F
from math import isqrt, comb, prod, lcm
import sympy as s
from collections import Counter
from functools import lru_cache
from time import monotonic
x=s.symbols('x')

def dot(a,b):return sum(u*v for u,v in zip(a,b))
def ceilq(a,b):return -((-a)//b)

def lattice_candidates(m,eps,L=None):
    L=L or 2*m+1
    basis=s.Matrix([[k**(i+1)*(L-k)*L**(m-i-2) for k in range(1,L)] for i in range(m-1)])
    B,T=basis.lll_transform();assert B==T*basis and abs(T.det())==1
    B=[list(map(int,B.row(i))) for i in range(m-1)];T=[list(map(int,T.row(i))) for i in range(m-1)]
    star=[];mu=[];norm=[]
    for i,b in enumerate(B):
        c=[F(dot(b,v),n) for v,n in zip(star,norm)];w=[F(a)-sum(cj*v[k] for cj,v in zip(c,star)) for k,a in enumerate(b)]
        star.append(w);mu.append(c);norm.append(dot(w,w))
    Q=L**m;center=[F(Q,2)-eps*k*L**(m-1) for k in range(1,L)]
    target=[dot(center,w)/n for w,n in zip(star,norm)]
    rem=F((L-1)*Q**2,4)-dot(center,center)+sum(t*t*n for t,n in zip(target,norm))
    z=[0]*(m-1);stats=Counter()
    def walk(i,R):
        stats['nodes']+=1
        if i<0:
            vals=[eps*k*L**(m-1)+sum(zi*b[k-1] for zi,b in zip(z,B)) for k in range(1,L)]
            if any(not 0<=v<=Q for v in vals):return
            stats['box']+=1
            g=[sum(zi*t[k] for zi,t in zip(z,T)) for k in range(m-1)]
            a=[0]*(m+1);a[1]=eps
            for k,v in enumerate(g):a[k+1]+=v;a[k+2]-=v
            yield tuple(a)
            return
        c=target[i]-sum(mu[j][i]*z[j] for j in range(i+1,m-1));a,b=c.numerator,c.denominator
        u=R/norm[i]*b*b
        if u<0:return
        d=isqrt(u.numerator//u.denominator)
        lo,hi=ceilq(a-d,b),(a+d)//b
        if i==0:
            for k in range(1,L):
                v=eps*k*L**(m-1)+sum(z[j]*B[j][k-1] for j in range(1,m-1));w=B[0][k-1]
                if w>0:lo=max(lo,ceilq(-v,w));hi=min(hi,(Q-v)//w)
                elif w<0:lo=max(lo,ceilq(v-Q,-w));hi=min(hi,v//(-w))
                elif not 0<=v<=Q:return
        for zi in range(lo,hi+1):
            z[i]=zi
            yield from walk(i-1,R-norm[i]*(F(zi)-c)**2)
    yield from walk(m-2,rem)
    print('enumeration stats',m,eps,L,dict(stats),flush=True)

def endpoint_factor(a):
    a=list(a)
    while a and a[-1]==0:a.pop()
    if not a:return (),0,0
    l=r=0
    while a[0]==0:a=a[1:];l+=1
    while sum(a)==0:
        a=[sum(a[:i+1]) for i in range(len(a)-1)];r+=1
    return tuple(a),l,r

def complement(a):return (1-a[0],)+tuple(-i for i in a[1:])

@lru_cache(None)
def control_matrix(d):
    D=lcm(*(comb(d,i) for i in range(d+1)))
    return [[comb(k,i)*(D//comb(d,i)) if i<=k else 0 for i in range(d+1)] for k in range(d+1)]
def controls(a):return tuple(dot(row,a) for row in control_matrix(len(a)-1))
def split(c):
    d=len(c)-1;l=[];r=[]
    for i in range(d+1):
        l.append(c[0]<<(d-i));r.append(c[-1]<<(d-i));c=tuple(a+b for a,b in zip(c,c[1:]))
    return tuple(l),tuple(r[::-1])

def strict_positive(q):
    if not q or q[0]<=0 or sum(q)<=0:return False
    stack=[(controls(q),0)]
    while stack:
        c,d=stack.pop()
        if min(c)>0:continue
        if c[0]<=0 or c[-1]<=0:return False
        if d>=20:
            return s.Poly.from_list(q[::-1],x,domain=s.ZZ).count_roots(0,1)==0
        stack.extend((v,d+1) for v in split(c))
    return True

def factors(a):return endpoint_factor(a),endpoint_factor(complement(a))
def admissible(fs):return all(strict_positive(q) for q,l,r in fs)

def falling(n,k):return prod(range(n-k+1,n+1)) if n>=k else 0

@lru_cache(maxsize=2048)
def elevated_control_matrix(d,n):
    P=[1];columns=[]
    for i in range(d+1):
        a=tuple(v*falling(n-i,d-i) for v in P)+(0,)*(d-i)
        columns.append(controls(a))
        Q=[0]*(len(P)+1)
        for j,v in enumerate(P):Q[j]-=i*v;Q[j+1]+=n*v
        P=Q
    return tuple(zip(*columns))

def discrete_nonnegative(q,n):
    if n<len(q)-1:return False
    if len(q)==1:return q[0]>=0
    c=tuple(dot(row,q) for row in elevated_control_matrix(len(q)-1,n))
    h=tuple(v*falling(n-i,len(q)-1-i) for i,v in enumerate(q))
    def at(j):return sum(v*falling(j,i) for i,v in enumerate(h))
    stack=[(c,0,1)]
    while stack:
        c,k,D=stack.pop()
        if min(c)>=0:continue
        lo=ceilq(k*n,D);hi=(k+1)*n//D
        if lo>hi:continue
        if max(c)<0:return False
        if hi-lo<=2:
            if any(at(j)<0 for j in range(lo,hi+1)):return False
            continue
        L,R=split(c);stack.append((L,2*k,2*D));stack.append((R,2*k+1,2*D))
    return True

def bern_ok(fs,n):
    return all(q and n>=l+r+len(q)-1 and discrete_nonnegative(q,n-l-r) for q,l,r in fs)

def degree(fs,lower=0):
    lo=max(max(l+r+len(q)-1 for q,l,r in fs)-1,lower-1);hi=lo+1
    while not bern_ok(fs,hi):lo,hi=hi,2*hi
    while hi-lo>1:
        mid=(hi+lo)//2
        if bern_ok(fs,mid):hi=mid
        else:lo=mid
    return hi

def run(m):
    maxn=0;ext=[];counts=[];t=monotonic()
    for eps in (0,1):
        total=valid=0
        for a in lattice_candidates(m,eps):
            total+=1;fs=factors(a)
            if not admissible(fs):continue
            valid+=1
            if maxn and bern_ok(fs,maxn-1):continue
            n=degree(fs,maxn)
            if n>maxn:
                maxn=n;ext=[a];print('new max',m,n,a,flush=True)
            elif n==maxn:ext.append(a)
        counts.append((total,valid));print('eps done',m,eps,total,valid,flush=True)
    print('RESULT',m,maxn,ext,'counts',counts,'seconds',monotonic()-t,flush=True)
    return maxn,ext,counts
if __name__=='__main__':
    import sys
    for m in map(int,sys.argv[1:] or [2,3,4,5]):run(m)
