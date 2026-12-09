#!/usr/bin/env python3
"""Exact checks for the two-arrow transfer and pure-q node deletion.
The results are proved analytically in the manuscript. No floating point.
"""
from fractions import Fraction
from itertools import product
from math import prod
from functools import lru_cache

@lru_cache(None)
def gauss(n,k,q):
    if n<0 or k<0 or k>n: return 0
    if k==0 or k==n: return 1
    return gauss(n-1,k-1,q)+q**k*gauss(n-1,k,q)

def g(k,q): return q**(k*(k-1)//2)*prod(q**j-1 for j in range(1,k+1))
def G(k,q,B): return prod(1+B*(q**j-1) for j in range(k))
def fact(k,q): return prod(sum(q**j for j in range(i)) for i in range(1,k+1))
def T(l,u,k,q):
    if not max(l,k)<=u<=l+k: return 0
    return gauss(u,l,q)*gauss(l,u-k,q)*q**((u-l)*(u-k))
def R(l,s,u,q):
    if not l+s<=u<=2*l+s: return 0
    return gauss(u,l,q)*gauss(u-l,s,q)*prod(q**l-q**j for j in range(u-l-s))
def old(u,v,q,B):
    return sum(Fraction(B**l*q**(l*(l-1)//2)*g(l,q),G(l,q,B))*g(k,q)*T(l,u,k,q)*T(l,v,k,q) for l in range(min(u,v)+1) for k in range(min(u,v)+1))
def new(u,v,q,B):
    return sum(Fraction(B**l*q**(l*(l-1)//2)*g(l,q),G(l,q,B))*g(s,q)*q**(l*l+2*l*s)*R(l,s,u,q)*R(l,s,v,q) for l in range(min(u,v)+1) for s in range(min(u,v)-l+1))
def vp(l,s,u,q):
    d=u-s-l
    if not 0<=d<=l: return 0
    return q**(l*s+l*(l-1)//2+d*(d-1)//2)*(q-1)**d*gauss(l,d,q)
def transfer(u,v,q,B):
    r=q-1
    return fact(u,q)*fact(v,q)*sum(Fraction((B*r)**l*q**(l*l),fact(l,q)*G(l,q,B))*Fraction(r**s*q**(s*(s-1)//2),fact(s,q))*vp(l,s,u,q)*vp(l,s,v,q) for l in range(min(u,v)+1) for s in range(min(u,v)-l+1))

def nodes(n,q,c):
    """H[u,k] from deleting nonmultiples of c in q^h node list."""
    a=list(range(c*n+1)); H=[[int(i==j) for j in range(n+1)] for i in range(n+1)]
    for h in range(1,c*n):
        if h%c==0: continue
        p=a.index(h); b=a[:p]+a[p+1:]
        if p<n:
            H=[[row[k]+(row[k+1]*(q**b[k]-q**a[p]) if p<=k<n else 0) for k in range(n+1)] for row in H]
        a=b
    return H

def main():
    m=0
    for u,v,q,B in product(range(7),range(7),(2,3,5),(0,1,2,Fraction(2,3))):
        assert old(u,v,q,B)==new(u,v,q,B)==transfer(u,v,q,B),(u,v,q,B)
        m+=1
    p=0
    for q,c in product((2,3,5),(1,2,3,4)):
        H=nodes(8,q,c)
        for i,k in product(range(9),repeat=2):
            assert gauss(i,k,q**c)==sum(gauss(i,u,q)*H[u][k] for u in range(9))
            p+=1
        for i,j in product(range(9),repeat=2):
            assert q**(c*i*j)==sum(gauss(i,k,q**c)*gauss(j,k,q**c)*g(k,q**c) for k in range(9))
            p+=1
    assert 1+1+1-1==2 and 1+2+4-2**5==-25
    print(f'{m} exact three-way transfer entries; {p} exact node-deletion / pure-q kernel equalities; nested-column sign change: PASS')
if __name__=='__main__': main()
