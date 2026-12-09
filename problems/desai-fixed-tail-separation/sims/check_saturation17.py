#!/usr/bin/env python3
"""Exact rational diagnostics for PureSaturation17; not the analytic proof."""
from fractions import Fraction as F
from random import Random
from math import prod

def poly(parts):
    p=[1]
    for l in parts:
        q=p+[0]*l
        for i,v in enumerate(p): q[i+l]+=(-1 if l%2==0 else 1)*v
        p=q
    return p

def f(M,h):
    return F((h+1)*(M-2*h-2),(M-h)*(M-2*h))

def rat(M,h,j):
    return prod((f(M,h+i) for i in range(j)),start=F(1))

def check(d,r,rho):
    C=sum(rho); M=r*d-1+C; q=d*(d+1); L=d-1; B=d+1
    assert C<=d-2 and r>=256*d
    A=poly(rho); R={h:[rat(M,h,j) for j in range(C+1)] for h in (L,d,B)}
    Q={h:sum(a*v for a,v in zip(A,R[h])) for h in R}
    for h in R:
        assert Q[h]>=F(3,4)
        for j in range(C+1): assert 0<R[h][j]<=F(3,r)**j
    for h in (L,d):
        for j in range(1,C+1):
            v=R[h+1][j]/R[h][j]
            assert 1<=v<=1+F(2*j,d)
        assert Q[h]-Q[h+1]>=-F(162,r**3)
    T=1/rat(M,L,2)
    H0=T-(r-1)/f(M,d)
    assert H0==F((M-d)*(C*(M-2*d)+2*(M-d+1)),q*(M-2*d-2))
    A0=F((C+2)*M-C*d+2*C+6,q)
    assert H0-A0==F((d+2)*(2*C+2*d+6),q*(M-2*d-2))>0
    H=(T*Q[L]-(r-1)*Q[d]/f(M,d))/Q[B]
    assert H>=H0-F(432,r)
    if C==d-2:
        assert A0==F(M-C,d+1)+F(2,d)
        assert H-F(36,r)>F(M-C,d+1)

def check_card(d,r):
    N=r*d-1; B=d+1
    def ratio(h,j):
        return prod((F(h+i,N-h-i+1) for i in range(1,j+1)),start=F(1))
    a=(r-1)*ratio(B,d-2)
    b=F((r-1)*(r-2),2)*ratio(B,d-1)
    assert a<=F(5,r) and b<=F(5,r)
    for q in sorted({2,3,r//4-1,r//4,r//2-1}):
        if q<2 or q>=r//2: continue
        x=F(r-q,q)*ratio(q*d-1,d)
        y=F(r-1-q,q+1)*ratio(q*d,d)
        assert x<=1 and y<=1
        if q<=r//4: assert x<=F(1,8) and y<=F(1,8)

rng=Random(1709)
tails=cards=0
for d in range(4,61):
    for r in (256*d,256*d+1,512*d+7):
        check_card(d,r); cards+=1
        examples=[(),(d-2,)]
        if (d-2)%2==0: examples.append((2,)*((d-2)//2))
        if (d-2)%3==0: examples.append((3,)*((d-2)//3))
        for _ in range(3):
            rem=rng.choice([d-2,rng.randrange(d-1)]); p=[]
            while rem>=2:
                l=rng.randint(2,rem)
                if rem-l==1:l+=1
                p.append(l);rem-=l
            examples.append(tuple(p))
        for rho in examples:
            check(d,r,rho);tails+=1
print(f'PASS {tails} exact weighted beta-ratio diagnostics, {cards} exact cardinality-bound cases; seed=1709')
