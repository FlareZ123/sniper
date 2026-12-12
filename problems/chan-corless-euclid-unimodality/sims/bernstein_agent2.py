#!/usr/bin/env python3
"""Independent global interval proof of A99's tilted F5 moment inequalities.
For integer coefficient P, homogeneous transform H(y)=(D(1+y))^n
P((A+B*y)/(D(1+y))), n=deg P. Nonnegative H coefficients and H(0)>0
prove P>0 throughout [A/D,B/D], including right endpoint by H_n>0.
"""
from math import comb
from functools import reduce
from fractions import Fraction

def add(a,b):
    n=max(len(a),len(b)); r=[0]*n
    for i,x in enumerate(a): r[i]+=x
    for i,x in enumerate(b): r[i]+=x
    return trim(r)
def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a
def sc(a,b):return trim([b*x for x in a])
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def pw(a,k):return reduce(mul,[a]*k,[1])
B=[0,1]
for _ in range(5): B=add(B,mul(B,B))
R=[[v*i**r for i,v in enumerate(B)] for r in range(7)]
S=R[0]; N=R[1]

def central(r):
    a=pw(sc(N,-1),r)
    for l in range(1,r+1):
        a=add(a,sc(mul(mul(pw(sc(N,-1),r-l),R[l]),pw(S,l-1)),comb(r,l)))
    return a
C={r:central(r) for r in (2,3,4,6)}
P={
    'v<13': add(sc(pw(S,2),13),sc(C[2],-1)),
    'v>8': add(C[2],sc(pw(S,2),-8)),
    'M3<7': add(sc(pw(S,3),7),sc(C[3],-1)),
    'M3>-7': add(sc(pw(S,3),7),C[3]),
    '4M4<13v^2': add(sc(pw(C[2],2),13),sc(C[4],-4)),
    'M6<30000': add(sc(pw(S,6),30000),sc(C[6],-1)),
}

def hom(a,L,U,D):
    # Horner form: after k steps Q = (D(1+y))^k times the top-degree k+1 terms evaluated at x.
    q=[a[-1]]
    for k,c in enumerate(reversed(a[:-1]),1):
        q=add(mul(q,[L,U]),[c*D**k*comb(k,j) for j in range(k+1)])
    return q

def check(a,L,U,D):
    h=hom(a,L,U,D)
    return len(h)==len(a) and min(h)>0

def strip(a):
    i=next(i for i,c in enumerate(a) if c)
    return a[i:]

if __name__=='__main__':
    for name,p in P.items():
        p=strip(p)
        L,U,D=(2,5,3) if name=='v<13' else (3,6,4)
        h=hom(p,L,U,D)
        print(name, 'deg',len(p)-1,'neg/zero',sum(x<=0 for x in h),'of',len(h))
        for cells in (1,2,3,4,6,8,12,16,24,32):
            if all(check(p,L*cells+i*(U-L),L*cells+(i+1)*(U-L),D*cells) for i in range(cells)):
                print('  all positive on',cells,'equal cells');break
        else: raise AssertionError(name)
