#!/usr/bin/env python3
"""Exact ternary Pauli regression for the odd-prime measurement theorem.
No external dependencies. Coefficients are integer pairs a+b*w, w^2+w+1=0.
Independently compare formula for 3 Q W_u Q against direct Weyl multiplication.
Then check every possible next direction/eigenvalue after each prefix of
reproducibly generated independent bases in F_3^(2n).
"""
from itertools import product
import random

ZERO,ONE,W,W2=(0,0),(1,0),(0,1),(-1,-1)
ROOTS=(ONE,W,W2)
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def mul(x,y):return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]-x[1]*y[1])
def neg(x):return (-x[0],-x[1])
def scale(k,x):return (k*x[0],k*x[1])
def modv(x):return tuple(t%3 for t in x)
def addv(x,y):return modv(a+b for a,b in zip(x,y))
def mulv(k,x):return modv(k*a for a in x)
def sp(x,y):
    n=len(x)//2
    return sum(x[n+i]*y[i]-x[i]*y[n+i] for i in range(n))%3

def insert(D,u,a):
    a=add(D.get(u,ZERO),a)
    if a==ZERO:D.pop(u,None)
    else:D[u]=a

def multiply(A,B):
    D={}
    for u,a in A.items():
        for v,b in B.items():
            insert(D,addv(u,v),mul(mul(a,b),ROOTS[(2*sp(u,v))%3]))
    return D

def formula(D,v,c):
    R={}
    for u,a in D.items():
        h=sp(v,u)
        insert(R,u,scale(2 if h==0 else 1,a))
        for k in (1,2):
            w=addv(u,mulv(k,v)); phase=ROOTS[-c*k%3]
            b=neg(phase) if h==0 else neg(mul(phase,add(ROOTS[2*k*h%3],ROOTS[-2*k*h%3])))
            insert(R,w,mul(a,b))
    return R

def direct(D,v,c):
    z=(0,)*len(v)
    Qbar={z:(2,0),v:neg(ROOTS[-c%3]),mulv(2,v):neg(ROOTS[-2*c%3])}
    R=multiply(multiply(Qbar,D),Qbar)
    assert all(a%3==b%3==0 for a,b in R.values())
    return {u:(a//3,b//3) for u,(a,b) in R.items()}

def correction(D,v,c):
    return add(mul(ROOTS[-c%3],D.get(mulv(2,v),ZERO)),mul(ROOTS[-2*c%3],D.get(v,ZERO)))

def run(n,samples,rng):
    z=(0,)*(2*n); V=list(product(range(3),repeat=2*n)); tested=0; updates=0
    for _ in range(samples):
        U={z};D={z:ONE}
        for k in range(2*n+1):
            assert set(D)==U
            for v in V[1:]:
                for c in range(3):
                    R=correction(D,v,c)
                    assert (R!=ZERO)==(v in U),(n,k,v,c,R)
                    if v in U:assert sum(R)%3!=0
                    tested+=1
            if k==2*n:break
            v=rng.choice([w for w in V if w not in U]);c=rng.randrange(3)
            F=formula(D,v,c);M=direct(D,v,c)
            assert F==M
            D=F;U={addv(u,mulv(j,v)) for u in U for j in range(3)}
            updates+=1
    return updates,tested

if __name__=='__main__':
    rng=random.Random(519668)
    for n in (1,2,3):
        updates,tested=run(n,32,rng)
        print(f'n={n}: {updates} exact formula/direct matches, {tested} next-projector discrepancy checks: PASS')
