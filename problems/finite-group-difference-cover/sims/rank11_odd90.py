#!/usr/bin/env python3
"""Exact scalar frontier for the odd-odd size-92 splits of F_2^11.
No external dependency. See the accompanying proof for geometric exclusion
of the final three profiles.
"""
from collections import Counter
from math import comb

N=2048

def ceil_div(x,y):
    return -((-x)//y)

def high_profiles(m, hi):
    """All nonincreasing tuples of values i>=2, sum floor(i/2)<=m."""
    yield ()
    for i in range(2,min(hi,2*m+1)+1):
        for p in high_profiles(m-i//2,i):
            yield (i,)+p

def degree_ok(low,high):
    # prefix subsets are sufficient for our necessary test; not claiming
    # that these are all degree constraints of the multigraph.
    for k in range(1,len(high)+1):
        H=high[:k]; O=high[k:]
        deg=sum(comb(i+1,2) for i in H)
        cap=low+2*sum(min((i+1)//2,(j+1)//2)
                      for t,i in enumerate(H) for j in H[t+1:])
        cap+=sum(min((i+1)//2,(j+1)//2) for i in H for j in O)
        if deg>cap:
            return False
    return True

def frontier(a,b):
    assert a%4==3 and b%2==1
    e=a*b-N
    tmin=max(ceil_div(N-b,a-2),ceil_div(N-a,b-2))
    tmin+= (e-tmin)%2
    # Energy: use A(0)<=1 and E_B>=0 in strengthened signed inequality.
    num=N*(3*b+a-5)+(e+b)*(e-3*b)-(a*a-2*a-3)
    qmin=ceil_div(num,N);qmin+=(-e-qmin)%4
    hi=max(i for i in range(e+1) if i+comb(i+1,2)<=e)
    P=[];raw=0
    for H in high_profiles((e-tmin)//2,hi):
        low=e-sum(H)
        if low<0:continue
        t=low+sum(i%2 for i in H)
        q=low+sum(i*i for i in H)
        if t<tmin or q<qmin or (q+e)%4:continue
        raw+=1
        if degree_ok(low,H):P.append((low,H,t,q))
    assert len(set(P))==len(P)
    return tmin,qmin,hi,raw,sorted(P)

if __name__=='__main__':
    A=frontier(43,49);B=frontier(47,45)
    assert A==(49,181,9,0,[]),A
    print('43,49:',A)
    print('47,45:',B)
    assert B[:3]==(47,173,10)
    assert B[-1]==[(44,(9,5,3,3,3),49,177),
                   (45,(7,7,5,3),49,177),
                   (45,(9,5,3,3,2),49,173)]
    print('PASS: exact three-profile frontier')
