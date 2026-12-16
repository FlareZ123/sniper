#!/usr/bin/env python3
"""Exact twelve-round three-tree amplification, using compressed profiles.
The recurrence tracks exact counts, not rounded floating-point estimates.
"""
from cactus_triple_amplification_agent56 import SEEDS, EXPECTED, parse, profile, size
from math import prod

def merge(x,y):
    m,a,b=x;n,c,e=y;k=max(len(b),len(e))
    b=b+(0,)*(k-len(b));e=e+(0,)*(k-len(e))
    return m+n,a*c+sum(z*w for z,w in zip(b,e)),(0,)+tuple(c*z+a*w for z,w in zip(b,e))

def main():
    t=tuple(map(parse,SEEDS))
    assert len(set(t))==3
    assert tuple((size(s),*profile(s)) for s in t)==EXPECTED
    p=tuple((size(s)+1,*profile(s)) for s in t)
    for k in range(13):
        d=2+k;m=sum(s[0] for s in p);v=prod(a+b[d] for _,a,b in p)
        assert m==40*2**k
        if k==12:
            # Exact strict rational lower bound; no conversion of large
            # integers to floating point is involved.
            assert v*10**(7*m)>13351576**m
            print('PASS: round',k,'total mass',m,'strict lower 1.3351576')
            print('product bit length',v.bit_length())
        x,y,z=p
        p=merge(x,y),merge(x,z),merge(y,z)
if __name__=='__main__':main()
