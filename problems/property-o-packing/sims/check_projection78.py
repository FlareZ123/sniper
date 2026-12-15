#!/usr/bin/env python3
"""Exact scalar and composition checks for top projection theorem."""
from fractions import Fraction as Q
from math import factorial as f, prod, comb
from itertools import combinations

def a(k,j):
    return Q(2**j*prod(k-j+1+2*i for i in range(j)),
             f(j)*prod(k+1+i for i in range(j)))
def delta(k):
    return sum((-1)**j*a(k,j) for j in range(k+1))
def literal(k):
    out=Q(0)
    for t in range(k+1):
        for A in combinations(range(k),t):
            p=(-1,)+A+(k,)
            gaps=[b-a-1 for a,b in zip(p,p[1:])]
            out+=(-1)**(k-t)*Q(f(k)*prod(comb(2*r,r) for r in gaps),f(2*k-t))
    return out
def mul(p,c):
    q=[0]*(len(p)+1)
    for i,x in enumerate(p):
        q[i]+=c*x
        q[i+1]+=x
    return q
def polynomial():
    J=9; ans=[0]*(J+1)
    for j in range(J+1):
        p=[15*(-1)**j*2**j*(f(J)//f(j))]
        for c in [1-j+2*i for i in range(j)]+[1+i for i in range(j,J)]:
            p=mul(p,c)
        ans=[a+b for a,b in zip(ans,p)]
    p=[-2*f(J)]
    for c in range(1,J+1):
        p=mul(p,c)
    return [a+b for a,b in zip(ans,p)]
if __name__=="__main__":
    vals=[Q(1,6),Q(2,15),Q(23,168),Q(1027,7560),Q(7523,55440),
          Q(73279,540540),Q(35155363,259459200)]
    for k in range(2,17):
        assert literal(k)==delta(k)
        assert delta(k)>=Q(2,15)
    assert [delta(k) for k in range(2,9)]==vals
    p=polynomial()
    assert p==[179005075200,111762927360,40681854720,12386173440,
               3381194880,708301440,102574080,9596160,501120,9600]
    assert all(c>0 for c in p)
    for k in [9,10,20,50,100,200]:
        assert delta(k)>=sum((-1)**j*a(k,j) for j in range(10))>Q(2,15)
    print("Projection arithmetic and literal composition checks: PASS")
