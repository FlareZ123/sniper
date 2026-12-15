#!/usr/bin/env python3
from fractions import Fraction as Q
from collections import defaultdict
from math import comb

def clean(a): return {k:v for k,v in a.items() if v}
def plus(*ps):
    p=defaultdict(Q)
    for a in ps:
        for k,v in a.items(): p[k]+=v
    return clean(p)
def mul(a,b):
    p=defaultdict(Q)
    for (i,j),v in a.items():
        for (k,l),w in b.items():p[i+k,j+l]+=v*w
    return clean(p)
def diff(a):return {(i,j-1):v*j for (i,j),v in a.items() if j}
def shift(a,i,j):return {(k+i,l+j):v for (k,l),v in a.items()}
def scale(a,c):return clean({k:v*c for k,v in a.items()})
def divide1mb(a):
    # exact Laurent polynomial division by 1-b
    out={}
    for i in set(k[0] for k in a):
        row={j:v for (k,j),v in a.items() if k==i};lo=min(row);hi=max(row)
        c=Q(0)
        for j in range(lo,hi):
            c+=row.get(j,0)
            if c:out[i,j]=c
        if c+row.get(hi,0):return None
    return out

def residual(d,A):
    p=q=A
    for l in range(d):
        def step(u,a):return plus(mul({(0,1):2,(0,2):-2},diff(u)),mul(plus(a,{(0,1):2*l}),u))
        p=step(p,{(0,0):-(d-1),(1,1):2*d,(0,1):-(d-1)})
        q=step(q,{(0,0):-(d-1),(1,0):2*d,(0,1):-(d-1)})
    return plus(p,scale(shift(q,0,d),-1))
def build(d,order):
    A={(0,0):Q(1)}
    for m in range(1,order+1):
        R=residual(d,A); top=max(i for i,j in R)
        assert top==d-1-m,(d,m,top)
        lead={(0,j):v for (i,j),v in R.items() if i==top}
        div=divide1mb(divide1mb(lead))
        assert div is not None
        # D a_m = -lead/(2^d*d^d*b^(d-1)*(1-b)^2)
        da=scale(shift(div,0,-d+1),Q(-1,2**d*d**d))
        assert (0,0) not in da,('log correction',d,m,da)
        a={(-m,j):v/j for (_,j),v in da.items()}
        A=plus(A,a)
    R=residual(d,A);den=d
    while True:
        R1=divide1mb(R)
        if R1 is None:break
        R=R1;den-=1
    return A,R,den

if __name__=='__main__':
 import sys
 d=int(sys.argv[1]);order=int(sys.argv[2]); A,R,den=build(d,order)
 print('d',d,'order',order,'A',sorted(A.items()))
 print('residual denominator 2^d (1-b)^',den)
 for i in sorted(set(k[0] for k in R),reverse=True):
    row={j:v for (k,j),v in R.items() if k==i};print('N^',i,'b range',min(row),max(row),'coeff L1 normalized',float(sum(map(abs,row.values()))/(2**d*d**(d-1))))
