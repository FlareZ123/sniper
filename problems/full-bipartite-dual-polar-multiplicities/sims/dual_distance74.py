#!/usr/bin/env python3
"""Exact layer-pair distance enumerator and modular-power diagnostics."""
from collections import Counter
from functools import lru_cache
from math import isqrt, prod
import numpy as np
from scipy.sparse.csgraph import shortest_path
from dual_modular_chart74 import graph

@lru_cache(None)
def G(q,n,k):
    if n<0 or k<0 or k>n:return 0
    if k==0 or k==n:return 1
    return G(q,n-1,k-1)+q**k*G(q,n-1,k)

def gl(q,s):return prod(q**s-q**j for j in range(s))

def all_forms(q,n,kind):
    if kind=='S':return q**(n*(n+1)//2)
    if kind=='O':return q**(n*(n-1)//2)
    return isqrt(q)**(n*n)

@lru_cache(None)
def ns(q,n,kind):
    if n<0:return 0
    if n==0:return 1
    if kind=='S':a=q-1;b=1
    elif kind=='O':a=0;b=0
    else:a=isqrt(q)-1;b=isqrt(q)
    if n==1:return a
    return a*q**(n-1)*ns(q,n-1,kind)+(q**(n-1)-1)*(q**(n-1) if kind=='S' else (b or 1)*q**(n-2))*ns(q,n-2,kind)

@lru_cache(None)
def signed(q,n):
    assert q%2 and n%2==0
    if n==0:return 1
    return (q**(n-1)-1)*q**(n-1)*signed(q,n-2)

def witt_hist(q,n,kind):
    """Histogram (maximal isotropic dim, even split nonsingular quotient mark)."""
    out=Counter()
    for r in range(n+1):
        T=ns(q,r,kind)*G(q,n,r);u=n-r
        if not T:continue
        w=u+r//2
        if kind=='S' and q%2 and r and r%2==0:
            sign=signed(q,r)*G(q,n,r)
            assert (T+sign)%2==0 and 0<=sign<=T
            out[w,True]+=(T+sign)//2
            out[w-1,False]+=(T-sign)//2
        else:out[w,False]+=T
    assert sum(out.values())==all_forms(q,n,kind),(q,n,kind,out)
    return out

def distance_hist(q,D,i,j,kind,d,marked=False):
    """Number of target vertices in layer j by distance from one source in layer i."""
    out=Counter()
    for n in range(max(0,i+j-D),min(i,j)+1):
        W=G(q,i,n)*G(q,D-i,j-n)*q**((i-n)*(j-n))
        for s in range(min(n,d)+1):
            c=G(q,n,s)*G(q,d,s)*gl(q,s)*q**(d*(j-n))
            t=n-s
            lifts=all_forms(q,j,kind)//all_forms(q,t,kind)
            for (w,mark),mult in witt_hist(q,t,kind).items():
                out[(i+j-2*w,mark) if marked else i+j-2*w]+=W*c*lifts*mult
    E=q if kind=='S' else q**d if kind=='O' else isqrt(q)*q**d
    assert sum(out.values())==G(q,D,j)*E**j*q**(j*(j-1)//2)
    return +out

def check(q,D,kind,d):
    F,ls,R=graph(q,D,kind,d);A=R+R.T;N=len(ls)
    dist=shortest_path(A,directed=False,unweighted=True).astype(np.int64)
    k0=D if (kind=='S' and F.p==2) or (kind=='O' and d==1) or (kind=='H' and d==0) else D+1
    exceptional=k0>D
    assert dist.max()==min(2*D,k0+1)
    for i in range(D+1):
        ids=np.flatnonzero(ls==i)
        ecc=D if i==0 else D+2 if exceptional and i>=2 else D+1
        assert np.all(dist[ids].max(axis=1)==ecc)
        for j in range(D+1):
            want=distance_hist(q,D,i,j,kind,d)
            for v in ids:
                got=Counter(dist[v,ls==j]);assert got==want,(q,D,kind,d,i,j,got,want)
    S=ls[:,None]+ls[None,:];P=np.eye(N,dtype=np.int64)
    for k in range(2*D+1):
        mask=(dist<=k)&(k<=S)&((S-k)%2==0)
        assert np.array_equal(P!=0,mask)
        if kind=='S' and q%2:
            assert np.all((P==0)|(P==1)|(P==2))
            assert np.all((P!=2)|((dist==k)&(S>k)))
            for i in range(D+1):
                for j in range(D+1):
                    want=distance_hist(q,D,i,j,kind,d,True).get((k,True),0)
                    got=np.sum(P[np.ix_(ls==i,ls==j)]==2,axis=1)
                    assert np.all(got==want),(q,D,i,j,k,got,want)
        else:assert np.array_equal(P,mask)
        P=(A@P)%F.p
    print('PASS',q,D,kind,d,N,'diam',dist.max(),flush=True)

if __name__=='__main__':
    for q in (2,3,4,5,7,9,16):
        for kind in ('S','O','H'):
            if kind=='H' and isqrt(q)**2!=q:continue
            for n in range(13):witt_hist(q,n,kind)
    for q,D,kind,d in [(2,1,'S',0),(2,2,'S',0),(2,3,'S',0),(2,4,'S',0),
                       (3,2,'S',0),(3,3,'S',0),(4,2,'S',0),
                       (2,2,'O',1),(3,2,'O',1),(3,3,'O',1),
                       (2,2,'O',2),(2,3,'O',2),(3,2,'O',2),
                       (4,2,'H',0),(4,3,'H',0),(4,2,'H',1)]:
        check(q,D,kind,d)
