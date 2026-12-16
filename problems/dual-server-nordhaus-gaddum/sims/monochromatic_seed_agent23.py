#!/usr/bin/env python3
"""A23 fixed monochromatic common-neighborhood seed, exact n=46,b=8."""
from colored_domination_frontier import shrink
from stratified_frontier_agent1 import gb3,paircase

def monochromatic_caps(M,b,g,s,A,d=None):
    assert g>=4 and g-2<=s<M and s<A
    if d is None:d=s+1
    assert d>=s+1
    x=M-s
    caps=[x]
    for i in range(A-s):
        if not x:break
        x=shrink(M-s-i,x,b,s,g,s,d)
        caps.append(x)
    return caps

def verify46():
    n,b,A=46,8,135//8
    for t in range(1,b+1):
        if t==4:continue
        assert gb3(n,0,t,b,A) or gb3(n-t,t,b-t,b-t,A),t
    assert paircase(n,0,0,4,A)
    assert monochromatic_caps(n,b,4,2,A)==[44,35,28,22,17,13,10,7,5,3,2,1,0]
    assert monochromatic_caps(n,b,4,3,A)==[43,36,30,25,21,17,14,11,8,6,4,2,1,0]
    print("PASS n=46 b=8; combine prior n>=47 and A23 order 45")

if __name__=="__main__":verify46()
