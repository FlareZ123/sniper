#!/usr/bin/env python3
"""Exact arithmetic checks of the local dual bounds; proofs are analytic."""
from math import isqrt

def square_checks(K=150):
    count=0
    for k in range(2,K+1):
        for q in range(k+1):
            m=2*k*k+q
            s=4*k**4-2*k**3+4*q*k*k
            for p in range(2,min(m-1,4*k)+1):
                z=p%(2*k)
                cap2=k*p-min((k-q)*z,q*(2*k-z))
                e=cap2//2+1
                if e>min(m-2,p*p//4):
                    continue
                assert (2*m-p)*e>s,(k,q,p,e,s)
                count+=1
    return count

def rectangle_checks(K=24):
    count=0
    for a in range(2,K+1):
        for b in range(a,K+1):
            L=a+b
            m=a*L
            s=a*b*L*(L-1)
            for A in range(1,m-1):
                for B in range(1,m-A):
                    e=max(A+B-1,(b*A+a*B)//2+1)
                    if e>min(A*B,m-2):
                        continue
                    assert (L*L-A-B)*e>s,(a,b,A,B,e,s)
                    count+=1
    return count

if __name__=="__main__":
    print("square strict cut candidates:",square_checks())
    print("rectangle strict cut candidates:",rectangle_checks(12))
