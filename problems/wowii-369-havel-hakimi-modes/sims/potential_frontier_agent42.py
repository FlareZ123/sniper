#!/usr/bin/env python3
"""Exact companion certificate for Agent42's first-zero potential frontier."""
from collections import Counter
from fractions import Fraction
import argparse

def hh(ds):
    d = sorted(ds, reverse=True)
    k = 0
    while True:
        k += 1
        a = d.pop(0)
        assert a <= len(d)
        for i in range(a):
            d[i] -= 1
        if min(d) == 0:
            return k
        d.sort(reverse=True)

def patterns():
    return [(b,u,v,w,z) for b in range(2) for u in range(6)
            for v in range(3) for w in range(2) for z in range(3)
            if 10*b+2*u+5*v+10*w+5*z<=10
            and not(w and z) and (b+u+w)%2==1]

def profile(s, pat):
    b,u,v,w,z = pat
    e = s-2-b
    if u+v+w>s or e<2*z:
        return None
    h = {5:s-u-v-w,4:u,3:v+z,2:w+e-2*z}
    h[1] = 2+3*h[5]+2*h[4]+h[3]
    return [d for d in range(5,0,-1) for _ in range(h[d])]

def adjacent_check(ds):
    h = Counter(ds)
    for d in (5,4,3):
        q,r=divmod(h[d],d+1)
        h[d]=r
        h[d-1]+=d*q
        if r:
            req=d+1-r
            assert h[d-1]>=req,(d,r,h)
            h[d]=0
            h[d-1]+=r-1-req
            h[d-2]+=req
    return h[2]

EXPECTED = [
    [-2,-1,-1,-1,-1,-1,-1],
    [-2,0,-1,0,0,-1,0],
    [-3,0,-1,0,0,-1,0],
    [-2,-1,-1,-1,-1,-1,-1],
    [-2,-1,-1,-1,-1,-1,-1],
    [None,-1,-1,-1,-1,-1,-1],
    [-3,0,-1,-1,0,-1,-1],
]

def table():
    pats=patterns()
    assert len(pats)==7
    for pat, expected in zip(pats,EXPECTED):
        row=[]
        for s in (4,6,8,10,12,14,16):
            ds=profile(s,pat)
            row.append(hh(ds)-s if ds else None)
            if ds and s>=12:
                h2=adjacent_check(ds)
                ds1=profile(s+6,pat)
                assert adjacent_check(ds1)==h2+9
                assert hh(ds1)==hh(ds)+6
        assert row==expected,(pat,row,expected)
        print(pat,row)
    print("PASS: all seven patterns, 48 valid base entries, 21 adjacent-class shift certificates")

def parts(n,cap):
    if not n:
        yield []
    else:
        for i in range(min(n,cap),0,-1):
            for rest in parts(n-i,i):
                yield [i]+rest

def gmin(ds):
    # Agent30's realization formula; diagnostic only.
    h=sum(x>1 for x in ds)
    if h==1:
        return 2
    for s in range(2,h+1):
        tail=ds[s:]
        e=sum(x-1 for x in tail)
        b=sum(max(x-2,0) for x in tail)
        if e<=2*(s//2)-2 and (not any(x>1 for x in tail) or b<=s//2-2):
            return s
    raise AssertionError(ds)

def classified(s,ds):
    if s<6 or s%2:
        return False
    h=Counter(ds)
    return ((s%6==0 and h[5]==s and h[4]==h[3]==0 and h[2]==s-3) or
            (s%6 in (0,4) and h[5]==s-1 and h[4]==1 and
             ((h[3]==0 and h[2]==s-2) or (h[3]==1 and h[2]==s-4))))

def partition_diagnostic(limit):
    count=bad=0
    for n in range(3,limit+1,2):
        for p in parts(n-2,4):
            ds=[d+1 for d in p]+[1]*(n-len(p))
            s=gmin(ds)
            k=hh(ds)
            h=Counter(ds)
            modes=sum(v==max(h.values()) for v in h.values())
            assert (k+modes>s)==classified(s,ds),(n,s,k,h)
            pot=sum((Fraction(d-1,d+1) for d in ds),Fraction(0))
            C=max(ds)+sum((Fraction(d,3) for d in range(3,max(ds)+1)),Fraction(0))
            assert 1+pot-C<=k<=1+pot
            count+=1
            bad+=k+modes>s
    print("PASS: partition diagnostic",count,bad)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--partitions",type=int,default=0)
    a=ap.parse_args()
    table()
    if a.partitions:
        partition_diagnostic(a.partitions)
