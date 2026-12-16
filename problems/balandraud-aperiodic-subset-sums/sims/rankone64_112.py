#!/usr/bin/env python3
"""Exact scalar checks for reduced rank-one structural thresholds."""
from math import isqrt

def F(m):
    return 1+(m+1)**2//4

def invF(x):
    return isqrt(4*x-1)-1 if x >= 1 else -1

def check():
    count=0
    low=[]
    for k,H in [(2,7),(4,17)]:
        worst=None
        for h in range(H,64,2):
            for a in range(invF(h-1)+1):
                slope=2*(h-a-k-1)
                margin=64*slope+(a+k)**2-2*h*(a+k)+4*h-5
                assert slope>=0 and margin>=0,(k,h,a,slope,margin)
                count+=1
                if worst is None or margin<worst[0]:worst=(margin,h,a)
        low.append((k,worst))
    for a in range(7,8):
        h=2*((max(F(a)+1,2*(a+1))+1)//2)
        d=h-2*a-2
        assert 6*d>=a*a-2*a-24
    print('virtual odd small h rows:',count,'minima:',low)
    print('uniform even extraction, odd virtual loss tails: algebra in manuscript')
if __name__=='__main__':check()
