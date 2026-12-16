#!/usr/bin/env python3
"""Exact diagnostics for telescoping finite multipliers; not proof by computation."""
from fractions import Fraction as F
from math import comb, factorial, prod
import random
import sympy as sp
x=sp.Symbol('x')
def ratio(A,B,p,q,i):
    return F(factorial(A+p*i),factorial(B+q*i))
def assert_negative_roots(c):
    assert all(v>0 for v in c)
    f=sp.Poly.from_list(list(reversed(c)),x)
    sq=f.sqf_part()
    assert sq.count_roots(-sp.oo,0)==sq.degree(), (c,sq)
def adjacent(A,B,p,N):
    L=A-B
    assert L>=N
    m,k=divmod(B,p+1)
    n=A-p*m
    D=L+m
    for i in range(L+1):
        c=comb(n+p*(i+m),k+(p+1)*(i+m))
        derivative=c*F(factorial(i+m),factorial(i))
        assert derivative/comb(L,i)==ratio(A,B,p,p+1,i)*F(factorial(i+m),factorial(L))
    assert_negative_roots([comb(N,i)*ratio(A,B,p,p+1,i) for i in range(N+1)])
def general(A,B,p,q,N):
    r=q-p
    chain=[A-h*N for h in range(r)]+[B]
    for i in range(N+1):
        assert prod(ratio(chain[h],chain[h+1],p+h,p+h+1,i) for h in range(r))==ratio(A,B,p,q,i)
    assert_negative_roots([comb(N,i)*ratio(A,B,p,q,i) for i in range(N+1)])
def hoggatt(d,n,k):
    return prod(F(factorial(j)*factorial(n+j),factorial(k+j)*factorial(n-k+j)) for j in range(d))
def main():
    rng=random.Random(1012026)
    for _ in range(120):
        p=rng.randint(1,16);B=rng.randint(0,100);L=rng.randint(1,18);N=rng.randint(1,L)
        adjacent(B+L,B,p,N)
    print('Adjacent derivative identities and exact root counts: 120 cases')
    for _ in range(120):
        p=rng.randint(1,16);r=rng.randint(1,8);B=rng.randint(0,100);N=rng.randint(1,14)
        A=B+r*N+rng.randint(0,20)
        general(A,B,p,p+r,N)
    print('General telescoping identities and exact root counts: 120 cases')
    for _ in range(80):
        p=rng.randint(2,20);r=rng.randint(1,p-1);q=p+r;d=rng.randint(2,7)
        k=rng.randrange(q);N=rng.randint(2,15);s=rng.randrange(r);n=k+r*N+s
        c=[hoggatt(d,n+p*i,k+q*i) for i in range(N+1)]
        assert_negative_roots(c)
    print('Previously missing p<q<2p: 80 exact full Hoggatt root counts')
if __name__=='__main__':
    main()
