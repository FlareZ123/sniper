#!/usr/bin/env python3
"""Exact certificate for Boolean odd-chain energy, complementary to analytic tail.

Uses no floating-point arithmetic, random sampling, or external dependencies.
For degrees 3..69, use the integer energy Gram matrix and Sylvester/Bareiss.
For 71..1023, use a weighted central singular-basis overlap and rational ceilings.
The degree-one identity and uniform proof for all k >= 1025 are in the manuscript.
"""
from fractions import Fraction
from math import comb

EXPONENTS = (1,-1,-3,-5,-7,-9,-11,-13)
WEIGHTS = (619,855,417,173,68,27,11,4)  # scaled by 1000
THRESHOLD = 996
SCALE = 10**9


def verify_constants():
    x = Fraction(6181,10000)
    assert (1+2*x)**2 > 5
    for m,w in zip(EXPONENTS,WEIGHTS):
        upper = x if m == 1 else 2*x**(-m)-x**(-2*m)
        assert upper < Fraction(w,1000)
    assert 2*x**15 < Fraction(2,1000)
    assert sum(Fraction(w,THRESHOLD-w) for w in WEIGHTS) < 9
    # Rational bounds used for the analytic tail at k >= 1025.
    assert Fraction(519,507) < Fraction(103,100)
    assert Fraction(103,100)**3 < Fraction(11,10)
    assert Fraction(1012,843) < Fraction(121,100)
    assert Fraction(1012,1025) > Fraction(98,100)
    a = Fraction(294,2500)
    assert Fraction(22,7)/(8*a) < Fraction(19,10)**2
    assert 4/a**2 < 300
    assert Fraction(300,32**3) < Fraction(1,100)
    assert Fraction(11,10)*Fraction(121,100)*Fraction(191,100) < 3
    assert 729 < 1025


def energy_matrix(k):
    g=[comb(k,t) for t in range(k+1)]
    B=[[comb(t,i) if i<=t else 0 for i in range(k+1)] for t in range(k+1)]
    H=[]
    for i in range(k+1):
        row=[]
        for j in range(k+1):
            v=sum(g[t]*B[t][i]*B[t][j] for t in range(max(i,j)+1,k+1))
            v+=sum(g[t]*B[k-t][k-i]*B[k-t][k-j] for t in range(min(i,j)))
            v-=g[i]*(i==j)
            row.append(v)
        H.append(row)
    return H


def positive_definite_integer(H):
    A=[row[:] for row in H]
    n=len(A)
    prior=1
    for k in range(n):
        pivot=A[k][k]
        if pivot<=0:
            raise AssertionError(('nonpositive pivot', n, k, pivot))
        for i in range(k+1,n):
            for j in range(i,n):
                value,rem=divmod(pivot*A[i][j]-A[i][k]*A[k][j],prior)
                if rem:raise ArithmeticError(('nonexact Bareiss division',n,k,i,j))
                A[i][j]=A[j][i]=value
        prior=pivot


def rotation_coefficients(k,j,indices):
    """c_i = [z^i] (2+z)^(k-j) (-1+2z)^j, by exact recurrence."""
    a,b=k-j,j
    prev,cur=0,(-1)**b*2**a
    ans=[]
    wanted=set(indices)
    for i in range(max(indices)+1):
        if i in wanted:ans.append(cur)
        if i==max(indices):break
        nxt,rem=divmod((3*i+a-4*b)*cur+2*(i-1-k)*prev,2*(i+1))
        if rem:raise ArithmeticError(('nonexact coefficient division',k,j,i))
        prev,cur=cur,nxt
    return ans


def overlap_upper(k):
    """Ceil each term in SCALE*||D_scaled||_F^2; return integer upper bound."""
    I=[(k-m)//2 for m in EXPONENTS]
    C=[comb(k,i) for i in I]
    p5=5**k
    total=0
    for j,J in enumerate(I):
        row=rotation_coefficients(k,J,I)
        for i,c in enumerate(row):
            num=SCALE*WEIGHTS[i]*WEIGHTS[j]*c*c*C[j]
            den=(THRESHOLD-WEIGHTS[i])*(THRESHOLD-WEIGHTS[j])*p5*C[i]
            total+=(num+den-1)//den
    return total


def main():
    verify_constants()
    assert energy_matrix(1)==[[0,0],[0,0]]
    print('rational constants and degree one: PASS',flush=True)
    for k in range(3,70,2):
        positive_definite_integer(energy_matrix(k))
        print('Bareiss',k,'PASS',flush=True)
    best=(0,0)
    for k in range(71,1024,2):
        upper=overlap_upper(k)
        if upper>=SCALE:
            raise AssertionError(('overlap not certified',k,upper,SCALE))
        best=max(best,(upper,k))
        print('overlap',k,upper,'/',SCALE,'PASS',flush=True)
    print('ALL DEGREES 1..1023 (odd) CERTIFIED; max overlap squared upper',best[0],'/',SCALE,'at k',best[1],flush=True)


if __name__=='__main__':main()
