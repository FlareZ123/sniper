#!/usr/bin/env python3
"""Independent exact recurrence and Sturm checks for small complete graphs."""
import argparse
import math

def polys(nmax):
    p = [None, [1]]
    for n in range(2,nmax+1):
        a=[1]+[0]*math.comb(n,2)
        for k in range(1,n):
            c=math.comb(n-1,k-1); d=k*(n-k)
            for i,b in enumerate(p[k]): a[d+i]-=c*b
        p.append(a)
    return p

def hpoly(p,n):
    a=p[:]
    for _ in range(n-1):
        b=[]; carry=0
        for x in a[:-1]:
            carry=x+carry; b.append(carry)
        assert a[-1]+carry==0
        a=b
    return a

def exact_checks(nmax):
    import sympy as sp
    q=sp.symbols('q')
    ps=polys(nmax)
    for n in range(2,nmax+1):
        a=ps[n]; h=hpoly(a,n)
        assert sum(a)==0
        sign=(-1)**(math.comb(n,2)+n-1)
        assert sign*sum(c*(-1)**k for k,c in enumerate(a))>0
        P=sp.Poly.from_list(h[::-1],q,domain=sp.ZZ)
        num=P.count_roots(-1,0)
        want=int(n%4 in (0,3))
        print(n,P.degree(),num,want,flush=True)
        assert num==want, (n,num,want)

def recurrence(n,t,mp):
    q=-mp.exp(-t)
    a=[mp.mpf(0),mp.mpf(1)]
    for m in range(2,n+1):
        a.append(1-mp.fsum(math.comb(m-1,k-1)*q**(k*(m-k))*a[k] for k in range(1,m)))
    return a[n]

def numerical(nmax):
    import mpmath as mp
    mp.mp.dps=70
    for n in range(3,nmax+1):
        if n%4 not in (0,3): continue
        m=math.comb(n,2)
        lo=mp.mpf(0); hi=mp.mpf(3)*mp.log(n)/n
        assert recurrence(n,lo,mp)<0 and recurrence(n,hi,mp)>0
        for _ in range(42):
            mid=(lo+hi)/2
            if recurrence(n,mid,mp)>0: hi=mid
            else: lo=mid
        t=(lo+hi)/2; t0=(mp.loggamma(n)-n*mp.log(mp.pi/4))/m
        print(n,mp.nstr(t,12),mp.nstr(t0,12),mp.nstr((t-t0)*m,8),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--exact',type=int,default=12)
    ap.add_argument('--numerical',type=int,default=0)
    ns=ap.parse_args()
    if ns.exact: exact_checks(ns.exact)
    if ns.numerical: numerical(ns.numerical)
