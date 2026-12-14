#!/usr/bin/env python3
"""Exact symbolic checks for the sharp covariance cardinality lower bound."""
from collections import defaultdict
from fractions import Fraction as F

def add(*terms):
    out=defaultdict(F)
    for term in terms:
        for k,v in term.items(): out[k]+=v
    return {k:v for k,v in out.items() if v}
def sc(c,x): return {k:c*v for k,v in x.items() if c*v}
def shift(x,j=1): return {(name,k+j):v for (name,k),v in x.items()}
def sym(name): return {(name,0):F(1)}
def two_plus(x): return add(sc(2,x),shift(x))
def one_plus_two(x): return add(x,sc(2,shift(x)))

def check_residual():
    d0,d1,a,b,c=map(sym,("d0","d1","a","b","c"))
    e=add(d0,sc(-1,a),sc(-1,b))
    g=add(sc(2,c),sc(-1,a),b)
    f=add(d1,sc(-1,shift(a)),sc(-1,b))
    j=add(sc(2,shift(c,-1)),sc(-1,shift(a)),b)
    lhs=add(two_plus(d1),sc(-1,one_plus_two(d0)))
    rhs=add(g,sc(-1,shift(j)),two_plus(f),sc(-1,one_plus_two(e)))
    assert lhs==rhs
    print("PASS exact symbolic residual: no spatial-difference division")

# Coefficients in Q(sqrt(3)): a+b sqrt(3).
def mul(x,y):
    a,b=x;c,d=y
    return (a*c+3*b*d,a*d+b*c)
def sm(c,x): return tuple(c*v for v in x)
def check_phases():
    factor=(F(0),F(-2,3))
    outgoing=[((0,F(1,2)),(F(1,2),0)),
              ((0,F(1,2)),(F(-1,2),0)),
              ((0,0),(-1,0))]
    real=[mul(factor,x) for x,y in outgoing]
    imag=[mul(factor,y) for x,y in outgoing]
    assert real==[(F(-1),0),(F(-1),0),(0,0)]
    assert imag==[(0,F(-1,3)),(0,F(1,3)),(0,F(2,3))]
    assert [sm(-1,y) for y in imag]==[(0,F(1,3)),(0,F(-1,3)),(0,F(-2,3))]
    print("PASS exact outgoing/incoming phase residual coefficients")

# Laurent polynomials in z for |z|=1.
def pmul(a,b):
    c=defaultdict(F)
    for i,x in a.items():
        for j,y in b.items(): c[i+j]+=x*y
    return {i:x for i,x in c.items() if x}
def padd(a,b,c=1):
    d=defaultdict(F,a)
    for i,x in b.items(): d[i]+=c*x
    return {i:x for i,x in d.items() if x}
def pder(a): return {i-1:i*x for i,x in a.items() if i}
def prev(a): return {-i:x for i,x in a.items()}

def check_multiplier():
    N={0:1,1:2};D={0:2,1:1}
    mag={-1:2,0:5,1:2}
    assert pmul(N,prev(N))==pmul(D,prev(D))==mag
    num=pmul({1:1},padd(pmul(pder(N),D),pmul(N,pder(D)),-1))
    den=pmul(N,D)
    assert pmul(num,mag)==pmul({0:3},den)
    print("PASS all-pass modulus and exact phase logarithmic derivative")

if __name__=="__main__":
    check_residual();check_phases();check_multiplier()
