#!/usr/bin/env python3
"""Diagnostics for the analytic all-dyadic rank formula (not proof by enumeration)."""
import itertools
import random
import numpy as np

P = 1000003  # prime; modular ranks give rigorous lower bounds for integer matrices

def rank(a):
    a = np.array(a, dtype=np.int64, copy=True) % P
    r = 0
    for j in range(a.shape[1]):
        rows = np.flatnonzero(a[r:,j])
        if not len(rows):
            continue
        i = r + int(rows[0])
        a[[r,i]] = a[[i,r]]
        a[r,j:] = a[r,j:]*pow(int(a[r,j]),-1,P)%P
        a[r+1:,j:] = (a[r+1:,j:]-a[r+1:,j,None]*a[r,j:])%P
        r += 1
        if r == a.shape[0]: break
    return r

def normalized_rank(g):
    g=np.asarray(g,dtype=np.int64)
    n=len(g)
    A=np.zeros((2*n-1,n//2-1),dtype=np.int64)
    for i in range(1,n//2):
        j=n-1-i
        A[i:i+n,i-1] += g[i]-g
        A[j:j+n,i-1] += g[j]-g
    return rank(A)

def pencil(f,y):
    f=np.asarray(f,dtype=np.int64)
    m=len(f)
    c=f-np.r_[0,f[:-1]]
    A=np.diag((1-y)*f)
    for i in range(m):
        j=(np.arange(m)+i)%m
        A[j,i] -= c*np.where(np.arange(m)+i>=m,y,1)
    return A

def upper(n):
    return n//4+min((k+n//(4*k)+1)//2-1 for k in (1<<i for i in range(n.bit_length()-2)) if 4*k<=n)

def folded(m):
    k=m//4
    return (0,1)*k+(1,0)*k

rng=random.Random(1102026)
profiles=0
for m in (4,8,16,32,64,128):
    if m<=16:
        halfs=(v for v in itertools.product((-1,0,1),repeat=m//2-1) if any(v) and next(x for x in v if x)!=-1)
    else:
        halfs=[tuple(rng.choice((0,0,1,-1,2,-2,3)) for _ in range(m//2-1)) for _ in range(60)]
    for v in halfs:
        if not any(v): continue
        f=(0,)+v+v[::-1]+(0,)
        if f==f[:m//2]*2: continue  # least dyadic period m
        a=next(i for i,x in enumerate(f) if x)
        s=sum(x!=0 for x in f)
        Z=sum(f[i]==f[i-a]==0 for i in range(a,m))
        W=sum(f[i]!=0 and f[i-a]!=0 for i in range(a,m))
        assert Z==m-a-2*s+W
        A=rank(pencil(f,0))
        assert A>=s+Z
        R2=normalized_rank(f*2)
        assert R2>=A+a
        if m>=16: assert R2>=m//2+m//16+1
        g=max(rank(pencil(f,y)) for y in (2,3,7))-m//2
        assert g>=1 and g+m//2>=A+a
        if g==1:
            scale=f[1]
            assert f==tuple(scale*x for x in folded(m))
        profiles+=1
    print('m',m,'checked cumulative',profiles,flush=True)

witnesses=0
for h in range(2,11):
    n=2**h
    for e in range(h-1):
        k=2**e; q=n//(4*k)
        if q<1: continue
        r=normalized_rank(folded(4*k)*q)
        assert r==n//4+(k+q+1)//2-1
        assert r>=upper(n)
        witnesses+=1
    print(n,upper(n),flush=True)
print('PASS',profiles,'least-period profiles;',witnesses,'folded witnesses; all modular rank checks')
