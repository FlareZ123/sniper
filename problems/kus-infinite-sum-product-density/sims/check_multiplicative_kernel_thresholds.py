#!/usr/bin/env python3
"""Exact finite arithmetic regression for kernel inequalities only."""
from fractions import Fraction as Q
from itertools import product

def check_general():
    cnt=0
    grid=[Q(i,60) for i in range(121)]
    for x,y in product(grid,repeat=2):
        if min(x,y)>1: continue
        v=Q(2,3)*(x+y)-x*y
        assert v>=0,(x,y,v)
        assert (v==0)==((x,y) in ((0,0),(1,2),(2,1)))
        cnt+=1
    print("general kernel grid:",cnt)

def check_weak():
    cnt=0
    grid=[Q(i,40) for i in range(41)]
    for d in grid[1:-1]:
        t=1-d
        for x,y in product(grid,repeat=2):
            if min(x,y)>t: continue
            v=t*(x+y)-(1+t)*x*y
            assert v>=0,(d,x,y,v)
            assert (v==0)==((x,y) in ((0,0),(1,t),(t,1)))
            cnt+=1
    print("weak mixing kernel grid:",cnt)

def check_threshold():
    # e=d, e(2-d)-2(1-d)=4d-d^2-2.
    for i in range(1,1000):
        d=Q(i,1000)
        assert d*(2-d)-2*(1-d)==4*d-d*d-2
        assert (4*d-d*d-2>=0)==((2-d)**2<=2)
    assert Q(585,1000)*(2-Q(585,1000))<2*(1-Q(585,1000))
    assert Q(586,1000)*(2-Q(586,1000))>2*(1-Q(586,1000))
    print("threshold grid: 999")
if __name__=="__main__":
    check_general()
    check_weak()
    check_threshold()
    print("PASS")
