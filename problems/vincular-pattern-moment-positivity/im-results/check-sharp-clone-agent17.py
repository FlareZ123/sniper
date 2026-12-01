#!/usr/bin/env python3
"""Exact threshold replay and Pascal coefficient domination checks."""
from math import comb
from random import Random

def bound(e,d,k):
    v=e+d; b,s=divmod(k,v); t=(e-d)//2
    return (2 << b)*(v+s) >= d*(4+t*(v+1))

def old_bound(e,d,k):
    v=e+d; b,s=divmod(k,v); t=(e-d)//2
    return (1 << b)*(v+s) >= v*(2+t*(v+1))

def threshold(e, pred):
    lo=e-1;hi=e
    def ok(k):return all(pred(e,d,k) for d in range(2,e-1))
    while not ok(hi):hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if ok(m):hi=m
        else:lo=m
    return hi

def eliminate(e,A):
    B=list(A); out=[0]*len(A)
    for d in range(e-1):
        t=(e-d)//2
        assert B[d]>=0
        for j in range(t+1):
            v=B[d]*comb(t,j)
            if j: B[d+j]-=v
            out[d+j]+=v
        B[d]=0
    assert all(x>=0 for x in B)
    assert [x+y for x,y in zip(out,B)]==A

expected={4:(19,5),5:(27,10),8:(57,29),16:(165,105),24:(295,202),29:(381,269),32:(437,312),64:(1096,843),100:(1945,1548),1000:(31600,27670),10000:(439821,400588)}
for e,pair in expected.items():
    got=threshold(e,old_bound),threshold(e,bound)
    assert got==pair,(e,got,pair)
    print(e,*got)
assert all(threshold(e,bound)<=29 for e in range(4,9))
checks=0
for e in range(4,257):
    for d in range(2,e-1):
        t=(e-d)//2
        for j in range(1,t+1):
            i=d+j
            assert comb(t,j)<=((e-i+1)//2)*comb(t,j-1)
            checks+=1
rng=Random(170964)
for e in range(4,81):
    for _ in range(10):
        A=[0,0,rng.randrange(10)]
        for d in range(2,e-1): A.append(A[-1]*((e-d)//2)+rng.randrange(10))
        eliminate(e,A)
print('PASS',checks,'ratio inequalities and 770 exact cone decompositions')
