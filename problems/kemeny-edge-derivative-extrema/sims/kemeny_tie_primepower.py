#!/usr/bin/env python3
"""Exact threshold sign audit for 1 <= r < 65536; standard library only."""

def F(r,n):
    return (((16*n+32*r*r)*n+(12*r**4-60*r**3-132*r*r-96*r-64))*n+(-36*r**5-60*r**4+8*r**3+28*r*r+28*r))*n-3*r**7+13*r**5-10*r**3

def audit(limit=65536):
    ties=[]
    for r in range(1,limit):
        lo=r+2
        assert F(r,lo)<0
        hi=2*lo
        while F(r,hi)<0: hi*=2
        while hi-lo>1:
            mid=(hi+lo)//2
            if F(r,mid)<0: lo=mid
            else: hi=mid
        assert F(r,lo)<0<=F(r,hi) and hi==lo+1
        if F(r,hi)==0: ties.append((r,hi))
    return ties

if __name__=='__main__':
    ties=audit()
    print('thresholds_checked=65535')
    print('ties='+repr(ties))
    assert ties==[]
    print('NO INTEGER TIES BELOW 65536')
