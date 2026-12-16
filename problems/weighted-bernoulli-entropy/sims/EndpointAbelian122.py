#!/usr/bin/env python3
"""Exact scalar certificate for the arbitrary-abelian endpoint theorem.
Python standard library only. Rational polynomial arithmetic, tensor Bernstein
conversion, and one midpoint split of the pair-zero fraction c.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb

class P(dict):
    def __init__(self,x=0):
        super().__init__(x if isinstance(x,dict) else {(0,0,0):Q(x)})
    def __add__(a,b):
        b=P(b); r=P(a)
        for k,v in b.items():r[k]=r.get(k,Q(0))+v
        return P({k:v for k,v in r.items() if v})
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P(b)
    def __rsub__(a,b):return P(b)+-a
    def __mul__(a,b):
        b=P(b);r={}
        for i,v in a.items():
            for j,u in b.items():
                k=tuple(s+t for s,t in zip(i,j));r[k]=r.get(k,Q(0))+v*u
        return P({k:v for k,v in r.items() if v})
    __rmul__=__mul__
    def __truediv__(a,b):return a*Q(1,b)
    def __pow__(a,n):
        assert n>=0
        r=P(1)
        for _ in range(n):r=r*a
        return r

def polynomial():
    # x=np, w=1/n are each in [0,1/2]; c=zero-sum pair fraction in [0,1].
    # Rescale x,w to [0,1] before constructing coefficients.
    x=P({(1,0,0):Q(1,2)});w=P({(0,1,0):Q(1,2)});c=P({(0,0,1):Q(1)})
    a,b,d,e=1-w,1-2*w,1-3*w,1-4*w;q=1-w*x
    L=1-b*x+b*d*x**2/2-b*d*e*x**3/6
    U=1-a*x/2+a*b*x*x/6-c*a*x*L/2
    A=1-x+(1-c)*a*x*(1-x/2)+c*a*b*x*x*(1-x/3)/2
    E=(Q(7,10)+Q(3,10)*w)*x+(2-x)*((1-c)*x*x/2+x**3/6) \
       -Q(4,9)*c*a*a*L*x**3-2*c*a*L*x*(q*q-2*b*x*q+b*d*x*x/2)
    return L*L*A*A-(E+Q(1,100))*U*(1-x*U)

def bernstein(p):
    D=tuple(max(k[j] for k in p) for j in range(3))
    B={i:p.get(i,Q(0)) for i in product(*(range(d+1) for d in D))}
    # t^k=sum_{j>=k} C(j,k)/C(d,k) B_{j,d}(t).
    for ax,dg in enumerate(D):
        B={i:sum(B[i[:ax]+(k,)+i[ax+1:]]*Q(comb(i[ax],k),comb(dg,k))
                 for k in range(i[ax]+1)) for i in B}
    return D,B

def split_c(D,B):
    # de Casteljau halving independently on each (x,w) line.
    l={};r={};dg=D[2]
    for i,j in product(range(D[0]+1),range(D[1]+1)):
        v=[B[i,j,k] for k in range(dg+1)]
        left,right=[v[0]],[v[-1]]
        while len(v)>1:
            v=[(a+b)/2 for a,b in zip(v,v[1:])];left.append(v[0]);right.append(v[-1])
        for k in range(dg+1):l[i,j,k]=left[k];r[i,j,k]=right[dg-k]
    return l,r

if __name__=='__main__':
    p=polynomial();D,B=bernstein(p)
    assert D==(15,13,3) and len(p)==344 and len(B)==896
    print('degree',D,'monomials',len(p),'controls',len(B))
    print('unsplit minimum',min(B.values()))
    l,r=split_c(D,B)
    assert min(l.values())==Q(6555653,19110297600)>0
    assert min(r.values())==Q(3611167,2038431744)>0
    print('PASS c in [0,1/2]',min(l.values()),len(l))
    print('PASS c in [1/2,1]',min(r.values()),len(r))
