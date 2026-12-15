#!/usr/bin/env python3
"""Exact unit-circle modulus bounds for n<=7. Input endpoint polynomials CSV.
Run: c++ -std=c++17 -O3 cpdb_polys65.cpp -o cpdb_polys65
     ./cpdb_polys65 | python3 cpdb_certify65.py
No floating point arithmetic, external libraries, or numerical root isolation.
"""
from math import comb, factorial
from collections import Counter
from fractions import Fraction
import sys
B = [10, 10, 30, 61, 120, 280, 550, 1220] # bounds divided by 10
N = len(B)-1
expected = [1,1,2,6,30,244,3570,96800]
T = [[1],[-1,2]]
for j in range(2,N+1):
    p = [0]*(j+1)
    for k,c in enumerate(T[-1]):
        p[k]-=2*c
        p[k+1]+=4*c
    for k,c in enumerate(T[-2]): p[k]-=c
    T.append(p)

# If b is the degree-n Bernstein vector multiplied by a common
# positive denominator, recursively split at 1/2 without division.
def bern_nonnegative(b, depth=0):
    if min(b)>=0: return depth
    if max(b)<0 or b[0]<0 or b[-1]<0 or depth==16:
        raise AssertionError(('not certified',b,depth))
    n=len(b)-1
    left=[0]*(n+1); right=[0]*(n+1)
    left[0]=b[0]<<n; right[n]=b[-1]<<n
    for j in range(1,n+1):
        b=[a+c for a,c in zip(b,b[1:])]
        left[j]=b[0]<<(n-j);right[n-j]=b[-1]<<(n-j)
    return max(bern_nonnegative(left,depth+1),bern_nonnegative(right,depth+1))

count=Counter(); needs=Counter(); depths=Counter()
seen=set()
for row in sys.stdin:
    n,*p=map(int,row.strip().split(','))
    assert 0<=n<=N and len(p)==n+1 and p[-1]==1
    assert (n,tuple(p)) not in seen; seen.add((n,tuple(p)))
    count[n]+=1
    if 10*sum(map(abs,p))<=B[n]: continue
    needs[n]+=1
    a=[B[n]**2-100*sum(c*c for c in p)]+[0]*n
    for j in range(1,n+1):
        weight=-200*sum(p[k]*p[k+j] for k in range(n-j+1))
        for k,t in enumerate(T[j]): a[k]+=weight*t
    fact=factorial(n)
    b=[sum(a[k]*comb(i,k)*(fact//comb(n,k)) for k in range(i+1)) for i in range(n+1)]
    depths[n]=max(depths[n],bern_nonnegative(b))
assert [count[i] for i in range(N+1)]==expected
R=Fraction(9,4)
assert all(Fraction(b,10)<=R**j for j,b in enumerate(B[:-1]))
assert Fraction(B[-1],10)+2*sum(Fraction(b,10) for b in B[:-1])/(R-1)<R**N
print('Distinct endpoint polynomials:', [count[i] for i in range(N+1)])
print('Bernstein tests beyond L1:', [needs[i] for i in range(N+1)])
print('Maximum split depths:', [depths[i] for i in range(N+1)])
print('Modulus bounds:', [str(Fraction(b,10)) for b in B])
print('Cut inequality: ', Fraction(B[-1],10)+2*sum(Fraction(b,10) for b in B[:-1])/(R-1), '<', R**N)
