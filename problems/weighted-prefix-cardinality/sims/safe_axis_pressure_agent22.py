#!/usr/bin/env python3
"""Exact arithmetic checks for Agent 22's safe-axis pressure theorem."""
from fractions import Fraction as Q
from math import comb
from collections import Counter
from itertools import product

def g(j,s):
    if s<0:return 0
    return 3**s if j==0 else sum(comb(j+v-1,v)*3**(s-v) for v in range(s+1))

def score(j,a,b,s):
    return g(j-a,s-b) if a<j else 2**(a-j)*g(0,s-b-a+j)

def baseline(j,s,k):
    return g(j,s)-3**s*Q(3,2)**j*(1-Q(2,3)**k)

def discount(j,a,b,s):
    return 3**s*Q(3,2)**j*Q(2,3)**a*Q(1,3)**b-score(j,a,b,s)

def symmetric(mask,d,k):
    return all(k-i>d or bool(mask>>(i-1)&1)==bool(mask>>(k-i-1)&1) for i in range(1,d+1))

def classify(d):
    hist=Counter();last=[]
    for assignment in product(range(3),repeat=d):
        f=sum(1<<i for i,v in enumerate(assignment) if v==1)
        r=sum(1<<i for i,v in enumerate(assignment) if v==2)
        k=next(k for k in range(d+1,2*d+1) if symmetric(f,d,k) or symmetric(r,d,k))
        hist[k]+=1
        if k==2*d:last.append((f,r))
    assert set(last)=={((1<<(d-1))-1,1<<(d-1)),(1<<(d-1),(1<<(d-1))-1)}
    return hist

if __name__=="__main__":
    assert baseline(5,5,6)==Q(663,32)
    assert baseline(4,4,6)==-Q(1,16)
    assert baseline(5,5,7)==-Q(1065,32)
    assert discount(5,1,1,5)==Q(1154,32)
    assert baseline(5,4,6)==-Q(1123,32)
    assert discount(5,0,2,4)==Q(939,32)
    for j in range(1,6):
        for a,b,s in product(range(6),range(1,11),range(11)):
            assert discount(j,a,b,s)>=0
    for a,b in product(range(4),range(1,5)):
        assert discount(4,a,b,4)>=Q(1,2)
    for d in range(2,10):print(d,sorted(classify(d).items()))
    assert classify(5)=={6:123,7:48,8:54,9:16,10:2}
    print("All scalar and mask checks passed.")
