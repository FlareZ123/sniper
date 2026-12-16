#!/usr/bin/env python3
"""Exact low-luck Stirling coefficients, via lazily exposed Pólya urns.
Python stdlib; no floats in the count or transitions.
"""
from collections import defaultdict
from functools import lru_cache
from math import comb, prod
import argparse

# A tail record (0,h,0) is a known singleton high-bin of size h>0.
# (1,z,r) is z initially empty bins containing r inserted pairs in total.
S = lambda h: (0,h,0)
Z = lambda z,r: (1,z,r)

@lru_cache(None)
def rise2(a,r):
    return prod(a+2*i for i in range(r))

@lru_cache(None)
def reveal(z,r):
    """(number of removed bins, number of pairs exposed, numerator, denominator)."""
    assert z>=1 and r>=1
    den=rise2(z,r)
    result=[]
    for d in range(1,z+1):
        for s in range(1,r+1):
            num=comb(r,s)*rise2(1,s)*rise2(z-d,r-s)
            if num:
                result.append((d,s,num,den))
    assert sum(x[2] for x in result)==den
    return tuple(result)

def size_and_mass(tail):
    z=sum(a if typ else 1 for typ,a,b in tail)
    mass=sum(2*b if typ else a for typ,a,b in tail)
    return z,mass

def expose(tail,weight):
    """Front bin was exhausted. Expose earliest surviving nonempty tail bin."""
    for i,(typ,a,b) in enumerate(tail):
        if typ==0:
            yield tail[i+1:],weight
            return
        if b==0:
            continue
        for d,s,num,den in reveal(a,b):
            q,rem=divmod(weight*num,den)
            assert rem==0,(tail,weight,d,s,num,den)
            if q:
                rest=((Z(a-d,b-s),) if a>d else ())+tail[i+1:]
                yield rest,q
        return
    raise AssertionError('no surviving high')

def urn_rows(N,K):
    if N==0:
        return [[1]+[0]*K], [1]
    dp={(1,()):1} if K else {}
    rows=[[1]+[0]*K,[0,1]+[0]*(K-1) if K else [0]]
    states=[1,len(dp)]
    for m in range(1,N):
        nxt=defaultdict(int)
        for (k,tail),w in dp.items():
            z,mass=size_and_mass(tail)
            ell=m-z
            h=m-mass
            assert ell>=1 and h>=1
            # Boundary A and all B gaps within the front high run coincide.
            if k<K:
                nxt[k+1,tail]+=w
                for d in range(ell): # d = number of empty bins born between fronts
                    new=((Z(d,0),) if d else ())+ (S(h),)+tail
                    nxt[k+1,new]+=w
            nxt[k,tail]+=w*h
            # A B to a later bin consumes one front high and inserts two later highs.
            for i,(typ,a,b) in enumerate(tail):
                choices=(a+2*b) if typ else (a+1)
                update=Z(a,b+1) if typ else S(a+2)
                new=tail[:i]+(update,)+tail[i+1:]
                w2=w*choices
                if h>1:
                    nxt[k,new]+=w2
                else:
                    for newtail,count in expose(new,w2):
                        nxt[k,newtail]+=count
        dp=nxt
        row=[0]*(K+1)
        for (k,tail),w in dp.items():
            row[k]+=w
            assert sum(t==0 for t,_,_ in tail)<=k-1
            assert sum(t==1 for t,_,_ in tail)<=k-1
        rows.append(row)
        states.append(len(dp))
    return rows,states

def binary_rows(N,K):
    dp={(0,''):1}
    rows=[[1]+[0]*K]
    for m in range(N):
        nxt=defaultdict(int)
        for (k,w),c in dp.items():
            first=w.find('1') if w else 0
            for g in range(2*m+1):
                lucky=int(g<=first)
                if k+lucky>K: continue
                v=w[:g]+'11'+w[g:]
                i=v.index('1')
                v=v[:i]+'0'+v[i+1:]
                nxt[k+lucky,v]+=c
        dp=nxt
        row=[0]*(K+1)
        for (k,_),w in dp.items(): row[k]+=w
        rows.append(row)
    return rows

def literal_rows(N):
    words=[()]
    rows=[[1]]
    for m in range(1,N+1):
        words=[w[:g]+(m,m)+w[g:] for w in words for g in range(2*m-1)]
        row=[0]*(m+1)
        for w in words:
            occupied=set(); k=0
            for a in w:
                x=a
                while x in occupied: x+=1
                occupied.add(x)
                k+=x==a
            row[k]+=1
        rows.append(row)
    return rows

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=30);ap.add_argument('--k',type=int,default=2);ap.add_argument('--check',type=int,default=10);a=ap.parse_args()
    if a.n<1 or a.k<1: ap.error('n,k must be positive')
    check=min(a.check,a.n)
    if check:
        u,_=urn_rows(check,check)
        b=binary_rows(check,check)
        assert u==b
        l=literal_rows(min(7,check))
        assert all(u[i][:len(row)]==row for i,row in enumerate(l))
        print(f'PASS every coefficient through n={check} against binary; literal parking through n={len(l)-1}')
    rows,states=urn_rows(a.n,a.k)
    for m,(row,sz) in enumerate(zip(rows,states)):
        print(m,*row,'states',sz)

if __name__=='__main__':main()
