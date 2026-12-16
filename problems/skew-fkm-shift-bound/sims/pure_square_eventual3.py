#!/usr/bin/env python3
"""Exact residue and endpoint-coefficient checks for pure square chains.
All polynomial arithmetic is integer arithmetic. No numerical sign tests.
"""
from math import comb, factorial
from fractions import Fraction

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): out[i+j]+=x*y
    return out

def tangent_numbers(D):
    T=[1]
    for j in range(1,D+1):
        T.append(sum(comb(2*j,2*i+1)*T[i]*T[j-1-i] for i in range(j)))
    return T

def square_Q_numerators(D):
    T=tangent_numbers(D)
    a=[1]
    for d in range(1,D+1):
        if d>1:a=mul(a,[4*(d-1)**2,1])
        q=[T[j]*((a[j-1] if j else 0)-2*d*(a[j] if j<d else 0)) for j in range(d+1)]
        assert sum(q)==0
        tail=0;C=[]
        for j in range(d,0,-1):
            tail+=q[j];C.append(tail)
        C=C[::-1]
        assert min(C)>0
        yield d,C

def endpoint(d,C):
    # (2*d+1)! H_d(y)
    X2=[1,4,4];Y2=[1,-2,1]
    Ypow=[1];p=[C[-1]]
    for c in reversed(C[:-1]):
        Ypow=mul(Ypow,Y2)
        p=mul(p,X2)
        for k,v in enumerate(Ypow):p[k]+=c*v
    p=mul(p,[comb(d+1,j)*2**j for j in range(d+2)])
    return mul(p,[0,6,3])

def recurrence_check(d,C,prev):
    if d==1:
        assert C==[2];return
    a=[4*d*v for v in mul([d-1,1],prev[d-1])]
    for i in range(1,d-1):
        j=d-1-i
        b=mul([0,-1,1],mul(prev[i],prev[j]))
        assert len(b)==len(a)
        c=comb(2*d,2*i+1)
        for k,v in enumerate(b):a[k]+=c*v
    assert C==a

def conductor_scalar(d):
    return factorial(3*d+1)//(factorial(2*d+1)*2**((d+1)//2))

def main(D):
    prev={};count=0
    for d,C in square_Q_numerators(D):
        if d<=60:recurrence_check(d,C,prev)
        prev[d]=C
        h=endpoint(d,C)
        assert len(h)==3*d+2 and h[0]==0 and min(h[1:])>0,(d,next((i for i,v in enumerate(h[1:],1) if v<=0),None))
        count+=len(h)-1
        if d>=20:assert conductor_scalar(d)>6*d*3**(3*d)
    print(f"positive Q and all nonzero endpoint coefficients for d=1..{D}: {count} endpoint signs")
    print(f"Riccati recurrence crosscheck through d={min(D,60)}")
    print(f"M_20/3^60 = {float(Fraction(conductor_scalar(20),3**60)):.6f}")

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 60)
