#!/usr/bin/env python3
"""Exact lower bound for folded Q8, using the sprinkling lemma."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
D=9;d=8;N=256;K=29;T0=6;q=F(139,250);q2=1/(2*q)
@lru_cache(None)
def cube_bound(h,k):
    if h==0:return 0
    return max(cube_bound(h-1,a)+cube_bound(h-1,k-a)+min(a,k-a) for a in range(max(0,k-(1<<(h-1))),min(k,1<<(h-1))+1))
def ceil(x):return -((-x.numerator)//x.denominator)
def maxe(k):
    return min(D*cube_bound(d,k)//d,k*(k-1)//2,(D*k-ceil(F(4*k*(N-k),N)))//2)
def tree(k):return F(N) if k==1 else F(N*D*comb((D-1)*k,k-2),k*(k-1))
def small(q,K):return sum(tree(k)*(1-q)**(k-1)*q**(D*k-2*maxe(k)) for k in range(2,K))
a=[F(0)]+[tree(k)*q**(D*k-maxe(k)) for k in range(1,T0+2)];c=[F(1)]
for t in range(1,T0+2):c.append(sum(j*a[j]*c[t-j] for j in range(1,t+1))/t)
s=N//K
merge=min(q2**(-D*T0),2**T0)*sum(comb(s,j)*q2**ceil(F(4*j*K*(N-j*K),N)) for j in range(1,s//2+1))
p=F(1,1<<D);m=N*D//2
L=1-N*p+(comb(N,2)+m)*p*p-(comb(N,3)+m*(N-2)+N*comb(D,2))*p**3
terms=(small(q,K),c[T0+1],merge,small(F(1,2),T0+1))
R=L-sum(terms)
assert R>F(1,2) and R>=F(535216,10**6)
print('folded Q8 lower integer millionths',R.numerator*10**6//R.denominator,'error terms',[float(x) for x in terms])
