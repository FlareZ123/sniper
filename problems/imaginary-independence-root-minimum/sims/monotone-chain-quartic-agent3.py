#!/usr/bin/env python3
"""Exact interval/monotone-chain certificate for pairs of imaginary roots.

Python 3 standard library only.  All interval endpoints are integers in units
of 1/S.  Floating-point discovery is not part of this verification.
"""
from fractions import Fraction
from math import comb, isqrt

S = 10**80

def I(n):
    return (n*S,n*S)

def add(x,y):
    return (x[0]+y[0],x[1]+y[1])

def neg(x):
    return (-x[1],-x[0])

def sub(x,y):
    return add(x,neg(y))

def ceil_div(a,b):
    assert b>0
    return -((-a)//b)

def mul(x,y):
    p=[u*v for u in x for v in y]
    return (min(p)//S,ceil_div(max(p),S))

def div(x,y):
    assert y[0]>0
    return (min(u*S//v for u in x for v in y),
            max(ceil_div(u*S,v) for u in x for v in y))

def sqrt(x):
    assert x[0]>=0
    a=isqrt(x[0]*S); b=isqrt(x[1]*S)
    return (a,b+int(b*b<x[1]*S))

def times(n,x):
    a,b=n*x[0],n*x[1]
    return (min(a,b),max(a,b))

def cmul(z,w):
    x,y=z;u,v=w
    return (sub(mul(x,u),mul(y,v)),add(mul(x,v),mul(y,u)))

ONE=(I(1),I(0))

def roots(a,b):
    delta=sqrt(I(a*a-4*b))
    zs=[]
    for sign in [-1,1]:
        u=div(add(I(a),times(sign,delta)),I(2*b))
        assert u[0]>0
        den=add(I(1),u)
        z=(div(I(1),den),div(neg(sqrt(u)),den))
        # |z|^2=1/(1+u); for tail use rational 19/20.
        assert 400* S <=361*(S+u[0]), (a,b,u)
        zs.append(z)
    return zs

def chain_lower(k,R,a,b,w,allow_first_infinity):
    """Lower bound (integer units of 1/S) on L(Q) for truncated chains."""
    zs=roots(a,b)
    vals={}
    for j,z in enumerate(zs):
        one_minus_z=(sub(I(1),z[0]),neg(z[1]))
        t=ONE
        for s in range(1,k+1):
            t=cmul(t,one_minus_z)
            v=t
            for d in range(s,R+1):
                vals[s,d,j]=v
                v=cmul(v,z)
    # infinity is indexed R+1; a None score is +infinity (infeasible).
    nxt=[0]*(R+2)
    for s in range(k,0,-1):
        here=[None]*(R+2)
        if s>1 or allow_first_infinity:
            here[R+1]=nxt[R+1]
        for d in range(R,s-1,-1):
            x=I(0)
            for j in range(2):
                for t in range(2):
                    x=add(x,times(w[2*j+t],vals[s,d,j][t]))
            v=None if nxt[d] is None else comb(k,s)*x[0]+nxt[d]
            other=here[d+1]
            here[d]=other if v is None else (v if other is None else min(v,other))
        for d in range(s-1,-1,-1):here[d]=here[s]
        nxt=here
    assert nxt[1] is not None
    return (w[0]+w[2])*S+nxt[1]

# All-order cases k=6; allow all union sizes including infinity after truncation.
ALL=[(3,1,(2,0,5,1)),(4,1,(1,0,2,0)),(5,1,(1,0,2,0)),
     (6,1,(1,0,2,0)),(4,2,(2,0,3,1))]
# Finite cases.  All smaller R also follow, for exactly k cover vertices.
FINITE=[(7,10,3,1,(45,-7,50,26)),(7,11,4,1,(8,-2,5,1)),
        (7,12,5,1,(20,-3,15,1)),(7,15,6,1,(10,4,16,-1)),
        (7,10,4,2,(2,0,1,1)),
        (8,8,3,1,(20,1,11,12)),(8,8,4,1,(100,4,32,17)),
        (8,9,5,1,(16,2,4,1)),(8,11,6,1,(200,83,104,14)),
        (8,8,4,2,(50,-7,6,13))]

def main():
    R=200;k=6
    for a,b,w in ALL:
        lower=Fraction(chain_lower(k,R,a,b,w,True),S)
        err=(2**k-1)*sum(abs(t) for t in w)*Fraction(19,20)**(R+1-k)
        assert lower>err
        # Print rounded-down certified margin in millionths.
        print('all-order',k,a,b,w,'margin >=',(lower-err)*10**6//1,'/ 10^6')
    for k,R,a,b,w in FINITE:
        lower=Fraction(chain_lower(k,R,a,b,w,False),S)
        assert lower>0
        print('finite',k,R,a,b,w,'margin >=',lower*10**6//1,'/ 10^6')
    print('PASS: 5 all-order and 10 finite certificates')

if __name__=='__main__':main()
