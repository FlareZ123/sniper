#!/usr/bin/env python3
"""All defining-characteristic line-to-layer ranks via projective monomial types.

Uses the top-to-line digit membership test from line_rank74.py. A monomial
orbit is exactly closed under cyclic digit carries; no subspace enumeration.
"""
from itertools import product
from functools import lru_cache
from collections import deque
from math import prod
import argparse
from line_rank74 import bounded,rank_line,weights


def carry_accept(p,c,A,last):
    k=0
    for c0,a in zip(c,A):
        d=c0+k-a
        if d not in (0,p):return False
        k=d//p
    return k==last


@lru_cache(None)
def local_types(i,p,c):
    f=len(c);q=p**f;m=sum(p**t*x for t,x in enumerate(c))
    if m==0:return ((0,)*f,)
    out=set()
    for A in product(range(i*(p-1)+1),repeat=f):
        if carry_accept(p,c,A,0):out.add(A)
        if m>=q and any(A):
            t0=next(t for t,x in enumerate(A) if x)
            ap=tuple(p-1 if t<t0 else x-1 if t==t0 else x for t,x in enumerate(A))
            if carry_accept(p,c,ap,1):out.add(A)
    return tuple(sorted(out))


def moves(A,n,p):
    f=len(A);cap=n*(p-1)
    for t,a in enumerate(A):
        if a<p:continue
        # Consecutive saturated digits of a destination, with a different
        # source having a positive digit at t. End when the destination
        # has room, including a possible wrap from f-1 to 0.
        B=list(A);B[t]-=p
        for length in range(1,f):
            u=(t+length)%f
            if A[u]<cap:
                C=B.copy();C[u]+=1;yield tuple(C)
            if A[u]<p-1:break
            B[u]-=p-1
        else:
            # Full cyclic carry: destination was q-1 before the move.
            # At starting digit the final wrapped carry adds one.
            B[t]+=1;yield tuple(B)


@lru_cache(None)
def type_closure(n,p,seeds):
    out=set(seeds);queue=deque(seeds)
    while queue:
        for B in moves(queue.popleft(),n,p):
            assert all(0<=a<=n*(p-1) for a in B)
            if B not in out:out.add(B);queue.append(B)
    return frozenset(out)


@lru_cache(None)
def label_rank(n,i,p,c):
    seeds=tuple(sorted({tuple(a+s*(p-1) for a in A) for A in local_types(i,p,c) for s in range(n-i+1)}))
    types=type_closure(n,p,seeds);d=bounded(n,p)
    return sum(prod(d[a] for a in A) for A in types)


def all_caps(p,f,family):
    ds=tuple(product(range(p),repeat=f))
    if family=='parabolic':yield from ds
    elif family=='symplectic':
        for a in ds:yield tuple((1 if p==2 else 2)*x for x in a)
    elif family=='elliptic':
        for a in ds:
            for b in ds:yield tuple(x+y for x,y in zip(a,b))
    elif family=='hermitian-even':
        for a in ds:yield a+a
    elif family=='hermitian-odd':
        for a in ds:
            for b in ds:
                for c in ds:yield tuple(x+y for x,y in zip(a+a,b+c))
    else:raise ValueError(family)


def rank_layers(n,i,p,f,family):
    assert 1<=i<=n
    return sum(label_rank(n,i,p,c) for c in all_caps(p,f,family))


def rho(a,q):return 0 if a==0 else 1+(a-1)%(q-1)


def monomial_types(a,p,f):return tuple(sum((x//p**t)%p for x in a) for t in range(f))


def monomial_closure(n,p,f,seeds):
    q=p**f;out=set(seeds);queue=deque(seeds)
    while queue:
        A=queue.popleft()
        for j in range(n):
            for t in range(f):
                b=p**t
                if not A[j]//b%p:continue
                for l in range(n):
                    if l==j:continue
                    B=list(A);B[j]-=b;B[l]=rho(B[l]+b,q);B=tuple(B)
                    if B not in out:out.add(B);queue.append(B)
    return out


def tests():
    checks=0
    for n in range(2,5):
        for i in range(1,n+1):
            for p,f in ((2,1),(2,2),(2,3),(3,1),(3,2)):
                q=p**f
                for c in product(range(2*p-1),repeat=f):
                    if q**n>20000:continue
                    seed={tuple(rho(a,q) for a in w)+tail for w in weights(i,p,c) for tail in product((0,q-1),repeat=n-i)}
                    true=monomial_closure(n,p,f,seed)
                    got=label_rank(n,i,p,c)
                    assert got==len(true),(n,i,p,c,got,len(true))
                    assert set(local_types(i,p,c))=={monomial_types(tuple(rho(a,q) for a in w),p,f) for w in weights(i,p,c)}
                    checks+=1
    for n in (2,3,4):
        for p,f in ((2,1),(2,2),(3,1),(3,2)):
            for fam in ('symplectic','parabolic','elliptic','hermitian-even','hermitian-odd'):
                if fam=='hermitian-odd' and n==4 and f==2:continue
                rows=[rank_layers(n,i,p,f,fam) for i in range(1,n+1)]
                assert rows[-1]==rank_line(n,p,f,fam),(n,p,f,fam,rows)
                q=p**(2*f if 'hermitian' in fam else f)
                E={'symplectic':q,'parabolic':q,'elliptic':q*q,'hermitian-even':p**f,'hermitian-odd':p**(3*f)}[fam]
                assert rows[0]==E*(q**n-1)//(q-1),(n,p,f,fam,rows)
                assert all(a>=b for a,b in zip(rows,rows[1:]))
                print(n,p,f,fam,rows,flush=True);checks+=1
    print('PASS',checks,'type-orbit and rank checks')


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--tests',action='store_true');ap.add_argument('--n',type=int,default=3);ap.add_argument('--i',type=int,default=2);ap.add_argument('--p',type=int,default=3);ap.add_argument('--f',type=int,default=2);ap.add_argument('--family',default='symplectic');a=ap.parse_args()
    if a.tests:tests()
    else:print(rank_layers(a.n,a.i,a.p,a.f,a.family))
