#!/usr/bin/env python3
"""Exact coefficient check for the endpoint-band theorems (not their proof).
Uses the positive Mallows--Riordan recurrence and signed permutation
expansion; all quantities are integers or Fractions. Python 3 standard library.
"""
from fractions import Fraction as Q
from itertools import permutations
from math import comb, factorial, prod
import random


def mul(a,b,lim):
    z=[0]*min(len(a)+len(b)-1,lim)
    for i,x in enumerate(a[:lim]):
        for j,y in enumerate(b[:lim-i]):
            z[i+j]+=x*y
    return z


def add(a,b,weight=1,shift=0):
    for j,y in enumerate(b):
        if j+shift < len(a):
            a[j+shift]+=weight*y


def sign(p):
    return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))


def determinant(matrix):
    return sum(sign(p)*prod(matrix[i][j] for i,j in enumerate(p))
               for p in permutations(range(len(matrix))))


def inversion_polynomials(nmax):
    b=[[1]]
    for n in range(nmax):
        z=[0]*(comb(n+1,2)+1)
        for k in range(n+1):
            term=mul(mul(b[k],b[n-k],len(z)),[1]*(k+1),len(z))
            add(z,term,comb(n,k))
        b.append(z)
    return b


def minor_band(b,I,J,lim,rev=False,normalized=False):
    n=[i+j for i,j in zip(I,J)]
    D=sum(comb(k,2) for k in n)
    out=[0]*lim
    for p in permutations(range(len(I))):
        nn=[I[i]+J[j] for i,j in enumerate(p)]
        delta=D-sum(comb(k,2) for k in nn) if rev else 0
        if delta>=lim: continue
        term=[1]
        for k in nn:
            a=b[k][::-1] if rev else b[k]
            term=mul(term,a,lim-delta)
        w=Q(sign(p),prod(factorial(k) for k in nn)) if normalized else sign(p)
        add(out,term,w,delta)
    return out


def check(b,I,J):
    r=len(I); n=[i+j for i,j in zip(I,J)]; m=n[0]; N=sum(n); D=sum(comb(k,2) for k in n)
    F=[[factorial(i+j) for j in J] for i in I]; f=determinant(F)
    assert f>0
    low=minor_band(b,I,J,m+2)
    term=[Q(1)]
    for k in n:
        term=mul(term,[Q(x,factorial(k)) for x in b[k][:m+2]],m+2)
    expected=[0]*(m+2); add(expected,term,f)
    fr=determinant([row[1:] for row in F[1:]])
    corr=Q(F[0][0]*fr-f,2**(m+1)); assert corr>=0
    expected[m+1]+=corr
    assert low==expected,(I,J,'low',low,expected)
    assert all(x>0 for x in low[:m+1])
    assert all(low[k]**2>=low[k-1]*low[k+1] for k in range(1,m))
    if not m: return
    high=minor_band(b,I,J,m,rev=True)
    expected=[0]*m
    for p in permutations(range(r)):
        delta=D-sum(comb(I[i]+J[j],2) for i,j in enumerate(p))
        add(expected,[comb(N+k-1,k) for k in range(max(0,m-delta))],sign(p),delta)
    assert high==expected and all(x>0 for x in high),(I,J,'high')
    if r==2:
        norm=minor_band(b,I,J,m,rev=True,normalized=True)
        d=(I[1]-I[0])*(J[1]-J[0]); R=Q(prod(factorial(k) for k in n),factorial(I[0]+J[1])*factorial(I[1]+J[0]))
        norm=[x*prod(factorial(k) for k in n) for x in norm]
        expected=[comb(N+k-1,k)-(R*comb(N+k-d-1,k-d) if k>=d else 0) for k in range(m)]
        assert norm==expected and all(x>0 for x in norm)
        for a in (norm,high):
            assert all(a[k]**2>=a[k-1]*a[k+1] for k in range(1,m-1))


def main():
    random.seed(100141)
    b=inversion_polynomials(18)
    count=0
    for r in range(2,6):
        for _ in range(125):
            I=sorted(random.sample(range(10),r)); J=sorted(random.sample(range(10),r))
            check(b,I,J); count+=1
    # Include large translated 2-by-2 cases so the nontrivial high-band
    # correction appears for many distinct gaps, not just d=1.
    for m in range(1,13):
        for a in range(1,5):
            for c in range(1,5):
                if m+a+c<=18:
                    check(b,[0,a],[m,m+c]); count+=1
    print('PASS:',count,'exact minors (all band identities and indicated LC tests)')

if __name__=='__main__': main()
