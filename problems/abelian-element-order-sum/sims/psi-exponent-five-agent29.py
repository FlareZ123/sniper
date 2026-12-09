#!/usr/bin/env python3
"""Exact arithmetic certificate for the exponent-five exclusion (issue #1304).
Run with Python 3 and SymPy. No floating-point operations or probabilistic tests.
"""
from itertools import combinations
from math import gcd, isqrt
import sympy as sp

PARTS = [(5,), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1,1,1,1,1)]
x = sp.symbols('x')

def psi(lam, p):
    e = sum(lam)
    return p**(2*e)-(p-1)*sum(p**(sum(min(j,a) for a in lam)+j) for j in range(e))

A = [sp.expand(psi(lam,x)) for lam in PARTS]
F = x**6+x**5+2*x**4+x**3+x**2+x+1
G = x**4+x**3+x**2+x+1
T = x**3-x**2+2*x-3
U = x**4-x**3+x**2-x
phi3 = x*x+x+1
phi4 = x*x+1
phi6 = x*x-x+1

# The only two zero-gap pairs and the ten pairs with gap >=2.
differences = {(2,3):x, (4,5):x*x,
 (0,2):phi4*(x**4+x**3+1), (0,3):sum(x**j for j in range(7)),
 (0,4):F, (0,5):phi6*phi3**2, (0,6):phi4*G,
 (1,4):x*(x**4+x**3+x*x+1), (1,5):x*G,
 (1,6):x*phi4*phi3, (2,6):x*(x+1)*phi4, (3,6):x*x*phi3}
assert set(differences)=={(i,j) for i,j in combinations(range(7),2) if PARTS[i][0]-PARTS[j][0]!=1}
for (i,j), d in differences.items():
    assert sp.expand(A[i]-A[j]-x*x*(x-1)**2*d)==0

def positive_from(poly, lower):
    coeff = sp.Poly(sp.expand(poly.subs(x,x+lower)),x).all_coeffs()
    assert all(c>=0 for c in coeff) and coeff[-1]>0

for i,j in combinations(range(7),2):
    positive_from(A[i]-A[j],2)

floors = {(0,2):x*x-1, (0,3):x*x-1, (0,4):T, (0,5):x**3-1,
          (0,6):U, (1,4):x*x-x+1, (1,5):x*x-1}
for (i,j), t in floors.items():
    positive_from(A[i]-t*A[j],3)
    positive_from((t+1)*A[j]-A[i],3)
assert sp.rem(x**4+x**3+x*x+1,x*x-x+1,x)==-1
assert sp.rem(G,phi4,x)==1

# Exact resultants, c in -4..3 and -7..6 respectively.
rF = [263,74,53,152,587,2558,9689,30188]
rG = [2896,1661,880,421,176,61,16,5,16,61,176,421,880,1661]
assert [int(sp.resultant(F,T-c,x)) for c in range(-4,4)]==rF
assert [int(sp.resultant(G,U-c,x)) for c in range(-7,7)]==rG
# Factor products suffice to bound every prime divisor, even without primality claims.
assert rF==[263,2*37,53,8*19,587,2*1279,9689,4*7547]
assert max(rG)<9690

# Finite residual: p <= 9689, all integer q candidates, no primality test on q.
def primes_upto(n):
    return [p for p in range(2,n+1) if all(p%d for d in range(2,isqrt(p)+1))]

def rootfloor(a,b,k):
    lo,hi=0,1
    while b*hi**k<=a: hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if b*m**k<=a: lo=m
        else: hi=m
    return lo

pairs=candidates=compatible=0
survivors=[]
for p in primes_upto(9689):
    v=[psi(lam,p) for lam in PARTS]
    for i,j in combinations(range(7),2):
        pairs+=1
        g=gcd(v[i],v[j]); a,b=v[i]//g,v[j]//g; D=a-b
        gap=PARTS[i][0]-PARTS[j][0]
        if gap==0: continue # analytic exclusion, proved from the table
        for k in range(1,max(2,gap)):
            m=rootfloor(a,b,k)
            for q in (m,m+1):
                if q<=p: continue
                candidates+=1
                if not (b*q**(k+1)<a*(q+1) and a*q<b*q**k*(q+1)): continue
                compatible+=1
                if D%(q*q*(q-1)**2)==0:
                    survivors.append((p,PARTS[i],PARTS[j],k,q,D))
assert not survivors,survivors
assert (pairs,candidates,compatible)==(25116,35873,29516)
print('symbolic differences, floor intervals, resultants: PASS')
print('finite pairs, integer candidates, interval compatible, survivors:',pairs,candidates,compatible,len(survivors))
