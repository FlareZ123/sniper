#!/usr/bin/env python3
"""Exact finite polynomial certificate for central-trinomial q-log-convexity.
Requires Python 3 and SymPy. No floating-point arithmetic.
Each polynomial sign check is on its coefficients after a stated shift,
hence proves an inequality on an entire nonnegative orthant.
"""
from math import comb, factorial
from fractions import Fraction
from sympy import symbols, Poly, prod

A,D = symbols("A D")
def P(x):
    return Poly(x,A,D,domain="ZZ")
T=[sum(comb(n,2*k)*comb(2*k,k) for k in range(n//2+1))
   for n in range(22)]
def r(j):
    return Fraction(T[j],T[j-1])
def num(j,sign):
    return P(48*j**4-24*j**3+3*j**2+3*j+16*sign)
def den(j):
    return P(16*j**4)
def pos(p):
    assert not p.is_zero and p.eval({A:0,D:0})>0
    assert all(c>=0 for c in p.coeffs()), p
    return len(p.terms())

# Ratio enclosure and two required monotonicities.
j=A+11
v=0
for s in (-1,1):
    v+=pos(num(j,s))
v+=pos(((2*P(j)+1)*num(j,1)+3*P(j)*den(j))*den(j+1)
       -P(j+1)*num(j,1)*num(j+1,-1))
v+=pos(P(j+1)*num(j,-1)*num(j+1,1)
       -((2*P(j)+1)*num(j,-1)+3*P(j)*den(j))*den(j+1))
v+=pos(num(j+1,-1)*den(j)-num(j,1)*den(j+1))
v+=pos(P((j+1)**2)*num(j,-1)*den(j+1)
       -P(j**2)*num(j+1,1)*den(j))
v+=pos(3*den(j)-num(j,1))
assert Fraction(num(11,-1).LC(),den(11).LC()) <= r(11) <= Fraction(num(11,1).LC(),den(11).LC())
assert all(r(j)<r(j+1) for j in range(5,11))
assert all(r(j)/j**2>r(j+1)/(j+1)**2 for j in range(1,11))
assert all(1<=r(j)<=3 for j in range(1,12))
assert r(6)>r(4) and r(7)>r(3) and r(8)*r(9)>3
assert 2*r(8)*r(7)-3*r(7)-7>0
print("Ratio induction, monotonicities, weight ordering: PASS;",v,"positive terms")

# Prove R(a,b)>=R(a+1,b-1), b>=a+2, (a,b)!=(0,2).
# R is twice the symmetrized adjacent-value ratio of the row B_s.
def getrat(j,s):
    if not getattr(j,"free_symbols",set()) and int(j)<11:
        k=int(j)
        assert k>0
        return P(T[k]),P(T[k-1])
    return num(j,s),den(j)
def term(a,b,s,large=False):
    if b==0:
        return P(0),P(1)
    if large:
        # Cancel 16 and combine the powers in b²/(a+1)².
        return P(b**6)*num(a+1,s),P((a+1)**6)*num(b,-s)
    n1,d1=getrat(a+1,s)
    n2,d2=getrat(b,-s)
    return P(b**2)*n1*d2,P((a+1)**2)*d1*n2
def rdiff(a,b,large=False):
    terms=[term(a,b,-1,large),term(b,a,-1,large),
           term(a+1,b-1,1,large),term(b-1,a+1,1,large)]
    out=P(0)
    for i,(n,d) in enumerate(terms):
        p=n
        for k,(_,e) in enumerate(terms):
            if k!=i:
                p*=e
        out+=p if i<2 else -p
    return out
print("Two-variable R monotonicity terms:",pos(rdiff(A+11,A+13+D,True)))
v=0
for a in range(11):
    v+=pos(rdiff(a,max(12,a+2)+D))
print("Eleven boundary R polynomials:",v,"positive terms")
def exactR(a,b):
    return (Fraction(b*b,(a+1)**2)*r(a+1)/r(b) if b else 0)+(
        Fraction(a*a,(b+1)**2)*r(b+1)/r(a) if a else 0)
nchecks=0
for b in range(2,12):
    for a in range(b-1):
        if (a,b)==(0,2):
            continue
        assert exactR(a,b)>exactR(a+1,b-1),(a,b)
        nchecks+=1
print("Finite R boundary:",nchecks,"PASS")

# For t=0,...,8, prove the coefficients by a polynomial lower bound for n>=20.
# Normalize by T_(n-1-t)^2 and clear denominator t!^4 prod D_j^2.
def edge(t):
    n=A+20
    J=[n-t+i for i in range(t+2)]
    denoms=[den(j) for j in J]
    numslo=[num(j,-1) for j in J]
    numshi=[num(j,1) for j in J]
    def prodcoef(a,b,lower):
        nums=numslo if lower else numshi
        ans=P(1)
        for i in range(t+2):
            c=int(i<a)+int(i<b)
            ans*=nums[i]**c*denoms[i]**(2-c)
        return ans
    def binpol(m,k):
        return P(prod(m-j for j in range(k))*(factorial(t)//factorial(k)))
    out=P(0)
    for k in range(t+1):
        w=T[k]*T[t-k]
        out+=w*(binpol(n-1,k)*binpol(n+1,t-k))**2*prodcoef(t-k,k+2,True)
        out-=w*(binpol(n,k)*binpol(n,t-k))**2*prodcoef(t+1-k,k+1,False)
    return out
print("Nine edge polynomials:",[pos(edge(t)) for t in range(9)])

def row(n):
    return [comb(n,k)**2*T[k]*T[n-k] for k in range(n+1)]
def conv(a,b,t):
    return sum(a[k]*b[t-k] for k in range(len(a)) if 0<=t-k<len(b))
checks=0
for n in range(5,20):
    a,b,c=row(n-1),row(n),row(n+1)
    for t in range(n+1):
        assert conv(a,c,t)>conv(b,b,t),(n,t)
        checks+=1
print("Finite central n=5..19:",checks,"PASS")
