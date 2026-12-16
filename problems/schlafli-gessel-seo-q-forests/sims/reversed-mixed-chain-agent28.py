#!/usr/bin/env python3
"""Exact diagnostics for reversed mixed marks; proof in adjacent manuscript."""
from pathlib import Path
exec(Path(__file__).with_name('ordered_dual_marks_agent28.py').read_text().split('# 1. Shifted Gaussian')[0])
from math import prod as intprod, factorial
import random

@lru_cache(None)
def det2(U,J):
    if not U:return ONE
    z=ZERO
    for h,j in enumerate(J):
        p=Rbar(U[0],*j)
        if p:z=add(z,mul(p,det2(U[1:],J[:h]+J[h+1:])),(-1)**h)
    return z

# Integer recurrence evaluation, with exact Bareiss elimination.
@lru_cache(None)
def QI(n,q):return n if q==1 else (q**n-1)//(q-1)
@lru_cache(None)
def QG(n,k,q):
    if k<0 or k>n or n<0:return 0
    if q==1:return comb(n,k)
    if k==0 or k==n:return 1
    return q**k*QG(n-1,k,q)+QG(n-1,k-1,q)
@lru_cache(None)
def H(u,k,q):
    d=u-k
    if d<0 or u<2*d:return 0
    return q**(d*d)*QG(u,2*d,q)*intprod(QI(2*i-1,q) for i in range(1,d+1))
@lru_cache(None)
def DH(l,t,k,q):
    if t<0:return 0
    if l==0:return H(t,k,q)
    return q**t*DH(l-1,t,k,q)+(q**(t-1)*QI(t,q)*DH(l-1,t-1,k,q) if t else 0)
@lru_cache(None)
def R(u,n,l,q):return QG(u,l,q)*DH(l,u-l,n-l,q) if u>=l else 0

def idet(U,J,q):
    a=[[R(u,n,l,q) for n,l in J] for u in U];n=len(a);sign=1;prev=1
    for k in range(n-1):
        if a[k][k]==0:
            for i in range(k+1,n):
                if a[i][k]:a[k],a[i]=a[i],a[k];sign=-sign;break
            else:return 0
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=p*a[i][j]-a[i][k]*a[k][j]
                assert num%prev==0
                a[i][j]=num//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def O(n,q):return intprod(QI(2*i-1,q) for i in range(1,n+1))
def Dv(n,q):return intprod(QI(2*i,q) for i in range(1,n+1))
def A(n,l,j,q):
    if l==1:return Fraction(q**(n+j-1)*O(j+1,q)*O(n-j,q), Dv(j,q)*Dv(n-1-j,q))
    if l==2:return Fraction(q**(3*n-j-5)*O(j+1,q)*O(n-j,q), Dv(j-1,q)*Dv(n-1-j,q))

def chain(n,t,j,q):
    return intprod(q**(2*j+1)*QI(2*a-2*j-1,q) for a in range(n+1,t+1))

def diff(j,k,q):
    if j<=k:return q**(2*j+1)*QI(2*(k-j),q)
    return -diff(k,j,q)

def exact_chain(n,m,t,q):
    return sum(A(n,2,j,q)*A(m,1,k,q)*chain(n,t,j,q)*chain(m,t,k,q)*diff(j,k,q) for j in range(1,n) for k in range(m))

def jrows(n,m,t):
    J=tuple(sorted([(n,2),(m,1)]+[(s,0) for s in range(n,t+1)]))
    return J,tuple(range(n,t+3))

count=0
for n in range(2,8):
    for m in range(n+1,n+5):
        for t in range(m,m+7):
            J,U=jrows(n,m,t)
            for q in (1,2,3):
                assert idet(U,J,q)==exact_chain(n,m,t,q),(n,m,t,q)
                count+=1
print('complete-chain signed moment identities:',count)

# Direct polynomial determinant signs when at least one bridge H-rank is absent.
rng=random.Random(7362400477);count=0
for _ in range(900):
    n=rng.randrange(2,8);m=rng.randrange(n+1,10)
    S=set(rng.sample(range(0,m+3),rng.randrange(0,6)))
    if all(a in S for a in range(n+1,m+1)):continue
    J=tuple(sorted([(n,2),(m,1)]+[(s,0) for s in S]));U=[]
    for a,l in J:
        lo=max(a,U[-1]+1 if U else a);hi=2*a
        if lo>hi:break
        U.append(rng.randint(lo,min(hi,lo+2)))
    if len(U)!=len(J):continue
    d=mul(mul(D(n-2),D(m-1)),det2(tuple(U),J))
    assert nonneg(d),(U,J,d)
    count+=1
print('incomplete-bridge weighted determinant signs:',count)

for t in range(3,24):
    J,U=jrows(2,3,t)
    f=Fraction(45,4)*intprod(2*a-3 for a in range(3,t+1))*(intprod(2*a-5 for a in range(4,t+1))-intprod(2*a-1 for a in range(4,t+1)))
    assert idet(U,J,1)==f
    assert (f<0)==(t>=4)
print('small reversed pair sharp chain signs:',21)
J,U=jrows(2,3,4);V=(2,3,4,6,7)
a,b,c=idet(U,J,1),idet(V,J,1),idet(U,J,2)
assert (a,b,c)==(-675,14175,37466268672)
val=sum(U)+sum(V)-sum(n for n,l in J)
w=intprod(factorial(l)*2**(n-l)*factorial(n-l) for n,l in J)
assert (val,w,a*b*w)==(28,2359296,-22574039040000)
print('explicit C^3 cross term:', val,a*b*w,'principal normalized q=1,2:',a,c)
