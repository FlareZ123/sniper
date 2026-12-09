#!/usr/bin/env python3
"""Literal independent determinant/rank checker for GF(4^9) candidates.
No log tables, affine quotient tests or optimized search predicates.
K=GF(2)[X]/(X^9+X^4+1)[omega]/(omega^2+omega+1), code x+512y.
"""
from itertools import product
import argparse
F=[0,1,512,513]
R=336

def m512(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&512:a^=529
    return z

def mul(a,b):
    x,y,z,w=a&511,a>>9,b&511,b>>9
    p=m512(x,z);q=m512(y,w);s=m512(x^y,z^w)
    return (p^q)|((s^p)<<9)

def power(a,n):
    b=1
    while n:
        if n&1:b=mul(a,b)
        n>>=1;a=mul(a,a)
    return b

def binary_rank(xs):
    piv=[0]*18;r=0
    for a in xs:
        while a:
            j=a.bit_length()-1
            if piv[j]:a^=piv[j]
            else:piv[j]=a;r+=1;break
    return r

def lin(xs,u):
    t=0
    for a,c in zip(xs,u):t^=mul(a,F[c])
    return t

def check(theta,b,c,e):
    assert power(R,64)==R and R not in F and power(theta,64)!=theta
    x=[1,R,mul(R,R),theta,mul(R,theta)]
    y=[0,1,b,c,e^mul(R,c)]
    bad=[]
    for u in product(range(4),repeat=5):
        if next((a for a in u if a),0)!=1:continue
        p=next(i for i,a in enumerate(u) if a)
        xu,yu=lin(x,u),lin(y,u);assert xu
        v=[mul(xu,y[i])^mul(yu,x[i]) for i in range(5) if i!=p]
        vals=[z for a in v for z in (a,mul(a,512),mul(a,R),mul(mul(a,R),512))]
        rank=binary_rank(vals)
        if rank!=16:bad.append((u,rank))
    return bad

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for a in ('theta','b','c','e'):p.add_argument(a,type=int)
    a=p.parse_args();bad=check(a.theta,a.b,a.c,a.e)
    print('failures',len(bad));print(*bad,sep='\n')
