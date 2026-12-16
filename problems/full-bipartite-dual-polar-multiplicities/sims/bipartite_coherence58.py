#!/usr/bin/env python3
"""Finite diagnostics for the full-bipartite Terwilliger/Schur/orbital theorem.
Exact integer pair colors and intersection numbers, not a proof.
Run from sims directory; dependencies: numpy and existing chart_restriction58.
"""
from chart_restriction58 import Charts
from flat_kernel58 import diff,det
from collections import defaultdict, Counter
from itertools import product
from math import comb
import numpy as np
import sys


def inv(C,a,b):
    """Orbital invariant in the restriction-compatible additive chart model."""
    w,m=diff(C,a,b);f=C.f;h=len(m);q=C.q
    if C.family=='S' and q%2==0:
        sqrti={f.mul(x,x):x for x in range(q)}
        w=tuple((f.sub(sqrti[a[1][k][k]],sqrti[b[1][k][k]]),) for k in range(h))
    def mulrow(v,A):return tuple(f.sum(f.mul(x,y[j]) for x,y in zip(v,A)) for j in range(len(A[0]) if A else 0))
    H=f.rref([v for v in product(range(q),repeat=h) if not any(mulrow(v,w))],h)
    s=h-len(H)
    M=tuple(tuple(f.sum(f.mul(x,C.bar(y)) for x,y in zip(mulrow(v,m),z)) for z in H) for v in H)
    r=len(f.rref(M,len(H)))
    t=0
    if C.family=='S' and q%2 and r and r%2==0:
        # choose any complement to the radical, for discriminant sign
        rad=f.rref([v for v in product(range(q),repeat=h) if not any(mulrow(v,m))],h)
        V=[];span=rad
        for v in f.spaces(h,[1]):
            v=v[0];b0=f.rref(span+(v,),h)
            if len(b0)>len(span):V.append(v);span=b0
        A=tuple(tuple(f.sum(f.mul(x,y) for x,y in zip(mulrow(v,m),z)) for z in V) for v in V)
        d=det(C,A)
        if r//2%2:d=f.neg(d)
        t=1 if d in {f.mul(x,x) for x in range(1,q)} else -1
    return s,r,t


def expected(D,C):
    B=comb(D+4,4); J=sum(comb(D-k+3,3) for k in range(2,D+1,2))
    if C.family=='Q' and not C.wdim:
        n=sum(comb(D-k+3,3) for k in range(0,D+1,2));return n,n,n
    if C.family=='H' and C.wdim:
        return B,B+comb(D+2,4),B+(comb(D+3,4) if D>=2 else 0)
    if C.family=='Q' and C.wdim==2 or C.family=='S' and C.q%2:return B,B+J,B+J
    return B,B,B


def classes(C):
    n=len(C.vertices);cache={};L={};O={};a=np.empty((n,n),dtype=np.int16);b=a.copy()
    Rs={(i,I):C.restrict(S,x,I) for i,(S,x) in enumerate(C.vertices) for I in C.sub[S]}
    for i,(S,x) in enumerate(C.vertices):
        for j,(T,y) in enumerate(C.vertices):
            I=C.inter[S,T];u,v=Rs[i,I],Rs[j,I]
            # In symmetric characteristic 2 the derived w difference is sqrt(diagonal difference).
            key=I,diff(C,u,v)
            if key not in cache:
                agr=Counter(len(J) for J in C.sub[I] if C.restrict(I,u,J)==C.restrict(I,v,J))
                cache[key]=tuple(agr[k] for k in range(len(I)+1)),inv(C,u,v)
            z,o=cache[key];p=len(S),len(T),len(I)
            sig=p+(z,);orb=p+(o,)
            if C.D==1 and C.family=='H' and C.wdim:orb=sig
            if sig not in L:L[sig]=len(L)
            if orb not in O:O[orb]=len(O)
            a[i,j]=L[sig];b[i,j]=O[orb]
    return a,L,b,O,len(cache)


def counts_test(a,src):
    n=len(a);k=int(a.max())+1;first={};split=set();checks=0
    for i in src:
        u=a[i,:].astype(np.int32)*k
        for j in range(n):
            col=int(a[i,j]);v=np.bincount(u+a[:,j],minlength=k*k).astype(np.int32)
            if col not in first:first[col]=v
            elif not np.array_equal(first[col],v):split.add(col)
            checks+=1
    return split,checks


def wl(a,src):
    # Full matrix small-size refinement. Every source is used so all pairs
    # of each original/refined class are checked independently of transitivity.
    n=len(a);k=int(a.max())+1;L={};out=np.empty_like(a)
    for i in range(n):
        u=a[i,:].astype(np.int32)*k
        for j in range(n):
            v=np.bincount(u+a[:,j],minlength=k*k).astype(np.int32)
            sig=int(a[i,j]),v.tobytes()
            if sig not in L:L[sig]=len(L)
            out[i,j]=L[sig]
    return out,len(L)


def check(case):
    C=Charts(*case);n=len(C.vertices);a,L,b,O,caches=classes(C);t,s,c=expected(C.D,C)
    assert len(L)==s,(case,len(L),s)
    assert len(O)==c,(case,len(O),c)
    assert len(set(zip(b.ravel(),a.ravel())))==c
    if n<=350:src=range(n)
    else:src=[C.index[S,C.charts[S][0]] for i in range(C.D+1) for S in [next(S for S in C.spaces if len(S)==i)]]
    split,checks=counts_test(b,src);assert not split,(case,split)
    split2,checks2=counts_test(a,src);assert bool(split2)==(s!=c),(case,split2,s,c)
    if s!=c and n<=350:
        out,k=wl(a,src)
        steps=[k]
        while k<c:
            nxt,kk=wl(out,src);assert kk>k,(case,k,c);out,k=nxt,kk;steps.append(k)
        assert k==c and len(set(zip(out.ravel(),b.ravel())))==c,(case,k,c)
        print('WL ranks',s,steps,flush=True)
    print(case,'vertices',n,'pair difference signatures',caches,'ranks T,S,C',t,s,c,'intersection number checks',checks+checks2,'split classes',len(split2),flush=True)
    return n*n,caches,checks+checks2


if __name__=='__main__':
    cases=[('Q',2,1,0),('H',4,1,1),('S',2,2,0),('S',3,2,0),('S',4,2,0),('Q',2,2,0),('Q',2,2,1),('Q',3,2,1),('Q',2,2,2),('Q',3,2,2),('H',4,2,0),('H',4,2,1),('S',2,3,0),('Q',2,3,0),('Q',2,3,1),('Q',2,3,2)]
    if len(sys.argv)>1:cases=[cases[int(sys.argv[1])]]
    sums=[0,0,0]
    for case in cases:
        v=check(case);sums=[a+b for a,b in zip(sums,v)]
    print('PASS',len(cases),'cases; pair count, cached differences, intersection-number checks:',*sums)
