#!/usr/bin/env python3
"""Exact optimization of the necessary alternating-block constraints.
No enumeration of ascent sequences, just all finite binary overlap profiles.
"""
import argparse
from itertools import product

def bound(k):
    assert k>=3
    best=3*k-2
    profile=(0,(),2*k-2,())
    for B in range(1,2*k-2):
        for o in product((0,1),repeat=B-1):
            O=sum(o)
            smax=2*(k-1)-2*B+O
            if smax<0:continue
            states={t:(t,(t,)) for t in range(2,k+1)}
            for j in range(B-2,-1,-1):
                rhs=2*(k+j+1-B)+sum(o[j:])
                new={}
                for t in range(2,k+1):
                    opts=[v for u,v in states.items()
                          if 2*t+o[j]*(u-1)<=rhs]
                    if opts:
                        tot,ts=max(opts)
                        new[t]=(t+tot,(t,)+ts)
                states=new
                if not states:break
            if states:
                T,ts=max(states.values())
                n=2*T+3*k-2-2*B
                if n>best:
                    best=n;profile=(B,o,smax,ts)
    return best,profile

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-k',type=int,default=7)
    a=p.parse_args()
    for k in range(3,a.max_k+1):
        n,prof=bound(k)
        assert n<=(9*k*k+4*k-7)//6
        if k<=5:assert n==k*k+2*k-2
        print(k,n,prof)
