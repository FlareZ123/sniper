#!/usr/bin/env python3
"""Finite-dimensional exact transfer for terminal polynomials of bounded Dyck height."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import groupby
from math import comb, factorial, prod
from shallow_height106 import add,mul,scale,trim,literal,deficit


def valid(a,t,J):
    return all(0 <= j <= a-2*t+i for i,j in enumerate(J))


@lru_cache(None)
def walk(a,r,t,J):
    """High phase; exactly r lower-pair deletions, t already done."""
    if not J:return (int(t==r),)
    assert valid(a,t,J) and t<=r
    b=len(J);M=J[-1];upper=a-2*t+b-2
    out=mul((0,1),walk(a,r,t,J[:-1]))
    for v,c in Counter(J).items():
        if c<2:continue
        K=list(J);K.remove(v);K.remove(v);K=tuple(K)
        for u in range(M,upper+1):
            T=K+(u,)
            if valid(a,t,T):out=add(out,scale(walk(a,r,t,T),c-1))
    if t<r:
        for u in range(M,upper+1):
            T=J+(u,)
            if valid(a,t+1,T):out=add(out,walk(a,r,t+1,T))
    return trim(out)


@lru_cache(None)
def K(a,c,r):
    assert a>=0 and c>=1 and 0<=2*r<=a
    return walk(a,r,0,(0,)*c)


def W(c,d):return prod(c-2*j-1 for j in range(d))


@lru_cache(None)
def matrix(h,a,c):
    assert 0<=a<=a+c-1<h
    d=(h-1)//2
    T=[[(0,) for k in range(d+1)] for s in range(d+1)]
    for s in range(d+1):
        for j in range(min(s,c//2)+1):
            t=s-j;b=c-2*j;w=comb(s,j)*W(c,j)
            if b==0:T[s][t]=add(T[s][t],(w,));continue
            ap=a-2*t
            if ap<0:continue
            for r in range(ap//2+1):
                k=t+r;assert k<=d
                T[s][k]=add(T[s][k],scale(K(ap,b,r),w))
    return tuple(tuple(trim(p) for p in row) for row in T)


def matvec(T,V):
    return tuple(trim(sum_poly(mul(p,v) for p,v in zip(row,V))) for row in T)


def sum_poly(ps):
    a=(0,)
    for p in ps:a=add(a,p)
    return trim(a)


def transfer(H,h=None):
    if h is None:h=1+max((i+1-v for i,v in enumerate(H)),default=0)
    d=(h-1)//2;V=((1,),)+((0,),)*d;i=0
    for v,it in groupby(H):
        c=len(list(it));a=i+1-v
        V=matvec(matrix(h,a,c),V);i+=c
    return V


def aggregate(N,h):
    d=(h-1)//2;zero=((0,),)*(d+1)
    layers=[defaultdict(lambda:zero) for _ in range(N+1)]
    layers[0][0]=((1,),)+((0,),)*d;out=[]
    for n in range(N+1):
        out.append(sum_poly(V[0] for V in layers[n].values()))
        for r,V in layers[n].items():
            for a in range(r+1):
                for c in range(1,min(h-a,N-n)+1):
                    T=matvec(matrix(h,a,c),V);s=a+c-1
                    layers[n+c][s]=tuple(trim(add(x,y)) for x,y in zip(layers[n+c][s],T))
    return out


def direct_D(H,s,F):
    groups=list(Counter(H).items());out=(0,)
    def rec(i,left,weight,den,P):
        nonlocal out
        if i==len(groups):
            if left==0 and all(1<=x<=j+1 for j,x in enumerate(P)):
                assert factorial(s)%den==0
                out=add(out,scale(F[P],weight*(factorial(s)//den)))
            return
        v,c=groups[i]
        for j in range(min(left,c//2)+1):
            rec(i+1,left-j,weight*W(c,j),den*factorial(j),P+(v,)*(c-2*j))
    rec(0,s,1,1,())
    return trim(out)


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=10);a=p.parse_args();N=a.n
    F={(): (1,)};rows={h:[(1,)] for h in range(1,N+1)};checked=0
    for n,D in literal(N):
        states={deficit(S):tuple(p) for S,p in D.items()};F.update(states)
        vals={h:[] for h in range(1,N+1)}
        for H,p in states.items():
            h=1+max(i+1-v for i,v in enumerate(H))
            V=transfer(H,N)
            assert V[0]==p,(H,V[0],p)
            for s,x in enumerate(V):
                assert x==direct_D(H,s,F),(H,s,x,direct_D(H,s,F));checked+=1
            for hh in range(h,N+1):vals[hh].append(p)
        for h in rows:rows[h].append(sum_poly(vals[h]))
        print(n,len(states),'auxiliary entries checked',checked,flush=True)
    for h in rows:
        assert aggregate(N,h)==rows[h],(h,aggregate(N,h),rows[h])
    print('PASS all terminal vectors and all bounded-height aggregates; high-phase cache',walk.cache_info(),flush=True)


if __name__=='__main__':main()
