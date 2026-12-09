#!/usr/bin/env python3
"""Exact finite diagnostics for the analytic C6 mixed marginal theorem."""
from math import comb
from fractions import Fraction as F
from itertools import product

def signed(n,b,l):
    return sum((-1)**j*comb(b,j)*comb(n-b,l-j)
               for j in range(max(0,l-n+b),min(b,l)+1))

def check(k):
    r=3*k+2
    n=(2*k+2,2*k+1,2*k+1)
    p=[[[signed(N,b,l) for l in range(N+1)]
        for b in range(N+1)] for N in n]
    tested=accepted=0
    for a,b,c in product(*(range(N+1) for N in n)):
        if (a+b+c)%2==0:
            continue
        v=[0]*3
        for i,x in enumerate(p[0][a]):
            if not x:
                continue
            for j,y in enumerate(p[1][b]):
                l=r-i-j
                if 0<=l<=n[2]:
                    v[(j+2*l)%3]+=x*y*p[2][c][l]
        actual=(v==[0,0,0])
        predicted=(a%2==1 and b==c) or (a%2==0 and {b,c}=={a,a-1})
        assert actual==predicted,(k,a,b,c,v)
        tested+=1
        accepted+=actual
    return tested,accepted

def boundary():
    # u,v,w in the proof equal sqrt(3) times u0,v0,w0.
    for den in range(4,100):
        for num in range(1,(den-1)//3+1):
            x=F(num,den)
            X=F(1);Y=(1+3*x)/2;Z=(1-3*x)/2
            u=x;v=(1-x)/(1+3*x);w=(1+x)/(1-3*x)
            assert X*u*(w+v)+Z*w*(u+v)-Y*v*(w-u)==0
            A0=3*(X*u*u+Z*w*w);B0=3*(X*u*u+Y*v*v)
            assert A0*(1-u*u/(v*v))-B0*(1-u*u/(w*w))==15*x*(3*x*x+1)**2/(1-x*x)
            assert X/u*(w*w-v*v)+Z/w*(u*u-v*v)-Y/v*(w*w-u*u)==15*(3*x*x+1)**2/(1-9*x*x)

if __name__=="__main__":
    boundary()
    expected=[2,10,22,38,58,82,110,142,178,218,262,310]
    total=0
    for k in range(12):
        t,a=check(k)
        assert a==expected[k],(k,a)
        total+=t
        print(k,t,a)
    print("PASS",total,"profiles")
