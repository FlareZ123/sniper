#!/usr/bin/env python3
"""Exact order lower bounds: A25 test + Agent79 two-sided test.
Python standard library; all thresholds and roots integer-exact.
"""
from bisect import bisect_right
from argparse import ArgumentParser

def iroot(x, d):
    if d == 1:
        return x
    lo, hi = 0, 1 << ((x.bit_length()+d-1)//d)
    while lo+1 < hi:
        m = (lo+hi)//2
        if m**d <= x:
            lo = m
        else:
            hi = m
    return hi if hi**d <= x else lo

def Hmin(r, c, a, ds):
    return min((d+1)*(r+c)+max(d*a+d+1, iroot((r+c)*a**d,d)+1)
               for d in ds)

def test_old(r,c,B,N,a,ds):
    q = bisect_right(B,a,1,r)
    if q == r:
        return False
    D = r-q-a
    return D>0 and N >= a+a*a//D+Hmin(r,c,a,ds)

def test_new(r,c,B,N,a,ds):
    q = bisect_right(B,a,1,r)
    if q == r:
        return False
    b = r-q
    return b>0 and N*b >= Hmin(r,c,a,ds)*(a+b)

def maxad(predicate, hi, linear=False):
    if linear:
        return max((a for a in range(1,hi+1) if predicate(a)),default=0)
    lo, hi = 0, hi+1
    while lo+1 < hi:
        a = (lo+hi)//2
        if predicate(a):
            lo = a
        else:
            hi = a
    return lo

def recurrence(K,c,linear=False,old_only=False):
    assert K>=1 and c>=1
    ds = (3,) if old_only else tuple(range(1,11))
    B,D = [1],[1]
    aj = 0
    full = []
    for r in range(1,K+1):
        while 6*(aj+1)**2+(4*c+3)*(aj+1)+c<=r:
            aj += 1
        D.append(D[-1]+aj+2)
        N = max(D[-1],B[-1]+2)
        while True:
            a0 = maxad(lambda a:test_old(r,c,B,N,a,ds),r-1,linear)
            N0 = max(N,B[-1]+2+a0)
            a1 = 0 if old_only or r==1 else maxad(
                lambda a:test_new(r,c,B,N0,a,ds),r,linear)
            N1 = max(N0,B[-1]+2+a1)
            if old_only:
                N = N1
                break
            if N1==N:
                break
            N = N1
        B.append(N)
        full.append(a1)
    return B,full

def selftest():
    for c in (1,2,5):
        x,_ = recurrence(200,c,True)
        y,_ = recurrence(200,c)
        assert x==y
    expected = {1:(392326,48100246),2:(383264,47894950),5:(359567,47264723)}
    for c, ans in expected.items():
        b,_ = recurrence(10000,c,old_only=True)
        assert (b[1000],b[10000])==ans
    b,full = recurrence(500,1)
    assert (b[139],b[140],b[499],b[500])==(3181,3323,118921,119423)
    assert all(b[k]==k*(k+5)//2-6827 for k in range(140,501))
    assert all(full[k-1]==k for k in range(140,501))
    print("PASS binary-vs-linear, A25 baseline, finite prefix for analytic tail")

if __name__=="__main__":
    p=ArgumentParser()
    p.add_argument("--rank",type=int,default=1000)
    p.add_argument("--gap",type=int,default=1)
    p.add_argument("--selftest",action="store_true")
    args=p.parse_args()
    if args.selftest:
        selftest()
    b,full=recurrence(args.rank,args.gap)
    for k in (100,140,200,250,500,1000,5000,10000,args.rank):
        if k<=args.rank:
            print("gap",args.gap,"rank",k,"lower",b[k],"two-sided a",full[k-1])
    first=next((k for k in range(1,args.rank+1) if full[k-1]==k),None)
    print("first full threshold",first)
