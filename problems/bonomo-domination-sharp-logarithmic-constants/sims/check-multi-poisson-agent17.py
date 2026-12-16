#!/usr/bin/env python3
"""Exact certificate for a sparse W_k factor of 621/400.
All tests use only nonnegative integer arithmetic; see the companion proof.
Rows: lambda numerator denominator, mixing weight (out of D), then
pairs (jump-size numerator out of B, Poisson rate numerator out of A).
"""
from pathlib import Path
import gzip
from math import factorial
from fractions import Fraction

N,B,A,D,J,E=800,80,10_000,10**9,80,40
Cnum,Cden=621,400
rows=[]
for line in gzip.open(Path(__file__).with_name('multi-poisson-agent17.tsv.gz'),'rt').read().splitlines():
    l,d,w,*v=map(int,line.split())
    assert d>0 and l>=d and w>0 and len(v)%2==0
    rates=list(zip(v[::2],v[1::2]))
    assert all(1<=j<=B and a>0 for j,a in rates)
    assert len({j for j,a in rates})==len(rates)
    total=sum(a for j,a in rates)
    assert total<=10*A
    rows.append((l,d,w,rates,total))
assert sum(r[2] for r in rows)==D
# Tail coupling error for p<=1, uniformly in the vertex configuration.
assert D*10**(J+1)<=factorial(J+1)
T=N*A
f=[factorial(k) for k in range(B+1)]
t=[T**k for k in range(B+1)]
scale=[f[B]//f[k]*t[B-k] for k in range(B+1)]
coef=[[0]+[j*(f[k-1]//f[k-j])*t[j-1] for j in range(1,k+1)] for k in range(1,B)]
# Exact numerator and denominator share scale B! * T^B.
# exp(x) >= sum_{k=0}^E x^k/k!, so this bounds failure above.
# Include at most 1/D extra error for Poisson truncation.
def bound(i,l,d,rates,total):
    rem=N*d-l*i
    if rem<=0:return 0
    if not rates or i==0:return D
    K=(B*rem-1)//(N*d)
    assert 0<=K<B
    R=[1]
    for k in range(1,K+1):
        R.append(i*sum(a*coef[k-1][j]*R[k-j] for j,a in rates if j<=k))
    num=sum(x*scale[k] for k,x in enumerate(R))
    den=0;power=1
    for k in range(E+1):
        den+=power*scale[k];power*=total*i
    return min(D,(D*num+den-1)//den+1)
# Cost <= lambda+sum beta_j alpha_j, and round each strategy up.
cost=0
for l,d,w,rates,total in rows:
    c=Fraction(l,d)+sum((Fraction(j*a,B*A) for j,a in rates),Fraction(0))
    cost+=w*((D*c.numerator+c.denominator-1)//c.denominator)
assert Cden*cost<=Cnum*D**2
maxr=Fraction(0)
for i in range(N):
    v=sum(w*bound(i,l,d,rates,total) for l,d,w,rates,total in rows)
    assert Cden*N*v<=Cnum*(N-1-i)*D**2,(i,v)
    if i<N-1:maxr=max(maxr,Fraction(N*v,(N-1-i)*D**2))
print('PASS',len(rows),'strategies;',N,'intervals; cost upper',float(Fraction(cost,D**2)),'worst interval factor',float(maxr))
