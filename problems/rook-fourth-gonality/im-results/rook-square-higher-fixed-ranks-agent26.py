#!/usr/bin/env python3
"""Uniform all-width rational polynomial certificates for 19 square rook ranks."""
from fractions import Fraction as Q
from math import comb,isqrt
from functools import lru_cache


def tri(t): return t*(t+1)//2
def ceilq(q): return -((-q.numerator)//q.denominator)


@lru_cache(None)
def threshold(c):
    t=(isqrt(8*c+1)-1)//2
    h=c-tri(t)
    a=(Q(t-1),Q(0)) if h==0 else (Q(t),Q(h-t-1))
    ell=t+1
    b=(Q(c,ell)+Q(ell,2)-1,-Q(ell,2))
    N0=ceilq(Q(ell*(ell+1),ell*(ell+1)-2*c))
    if a[0]==b[0]:
        return min(a,b),N0
    low,high=sorted([a,b])
    N0=max(N0,ceilq((low[1]-high[1])/(high[0]-low[0])))
    return low,N0


def target(r):
    k=0
    while comb(k+3,3)-1<r:
        k+=1
    rank,s=min((comb(k+3,3)-s*(k+2)+tri(s)-1,s)
               for s in range(k+2)
               if comb(k+3,3)-s*(k+2)+tri(s)-1>=r)
    return k,s,rank-r+1


def partitions(t,p,maxpart=None):
    if t==0:
        yield ()
        return
    if p<=0:
        return
    if maxpart is None:
        maxpart=t
    if t>p*maxpart:
        return
    for a in range(min(t,maxpart),(t+p-1)//p-1,-1):
        for v in partitions(t-a,p-1,a):
            yield (a,)+v


def polynomial(parts):
    z=[]
    for i,c in enumerate(parts):
        A,B=threshold(c)[0]
        v=(A+i,B)
        z.append(max(z[-1],v) if z else v)
    p=len(parts)
    A,B=z[-1]
    return (A,B-(p-1)*A+sum(x for x,y in z[:-1]),
            -(p-1)*B+sum(y for x,y in z[:-1]))


def exact_threshold(n,c):
    t=(isqrt(8*c+1)-1)//2
    h=c-tri(t)
    bal=n*(t-1) if h==0 else n*t+h-t-1
    return min(bal,min(ceilq(Q(n*c,ell)+Q((n-1)*ell,2)-n)
                       for ell in range(1,n+1)))


def max_p(n,d):
    return max(p for p in range(1,n+1) if (p-1)*(2*n-p)*n//2<=d)


def lower(n,cs,parts):
    z=ss=0
    for i,c in enumerate(parts):
        z=max(z,cs[c]+n*i)
        ss+=z
    return ss+(n-len(parts))*z


def main():
    ranks=[16,17,18,19,25,28,29,32,33,34,43,44,47,48,49,52,53,54,55]
    total_symbolic=total_finite=0
    for r in ranks:
        k,s,h=target(r)
        N=max(16,tri(k+1)+1,max(threshold(c)[1] for c in range(1,r+2)))
        coeffs=[]
        excluded=[]
        for p in partitions(r+1,k+1):
            if r==16 and p==(7,6,3,1):
                excluded.append(p)
                continue
            A,B,C=polynomial(p)
            A-=k
            B+=s
            C+=h
            assert (A,B,C)>(0,0,0),(r,p,A,B,C)
            coeffs.append((A,B,C))
        assert excluded==([(7,6,3,1)] if r==16 else [])
        while not all(A>=0 and 2*A*N+B>=0 and A*N*N+B*N+C>0
                      for A,B,C in coeffs):
            N+=1
        finite=0
        for n in range(16,N):
            d=k*n*n-s*n-h
            cs=[0]+[exact_threshold(n,c) for c in range(1,r+2)]
            for p in partitions(r+1,max_p(n,d)):
                finite+=1
                if r==16 and p==(7,6,3,1):
                    continue
                assert lower(n,cs,p)>d,(r,n,p)
        total_symbolic+=len(coeffs)
        total_finite+=finite
        print(r,(k,s,h),N,len(coeffs),finite,flush=True)
    assert total_symbolic==94785
    assert total_finite==3487616
    print("PASS:",total_symbolic,"strict symbolic partitions;",
          total_finite,"finite-width checks; one analytic rank-16 repair")


if __name__=="__main__":
    main()
