#!/usr/bin/env python3
"""Exact polynomial replay for lexicographic Mahonian motif-fibre budgets."""
from fractions import Fraction
from math import factorial

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def add(a,b):
    out=[Fraction(0)]*max(len(a),len(b))
    for i,x in enumerate(a): out[i]+=x
    for i,x in enumerate(b): out[i]+=x
    return trim(out)

def scale(a,c): return trim([Fraction(c)*x for x in a])

def binom_poly(offset,r):
    p=[Fraction(1)]
    for i in range(r):
        q=[Fraction(0)]*(len(p)+1); c=Fraction(offset-i)
        for d,x in enumerate(p):
            q[d]+=c*x; q[d+1]+=x
        p=q
    return scale(p,Fraction(1,factorial(r)))

def euler_coeffs(k):
    p=[1]
    for j in range(1,k+1):
        q=p+[0]*j
        for i,x in enumerate(p): q[i+j]-=x
        p=q[:k+1]
    return p

def elementary(values,d):
    e=[0]*(d+1); e[0]=1
    for value in values:
        for j in range(d,0,-1): e[j]+=value*e[j-1]
    return e[d]

def mahonian_poly(k):
    p=euler_coeffs(k); out=[Fraction(0)]
    for j,c in enumerate(p):
        r=k-j
        if c: out=add(out,scale(binom_poly(r-1,r),c))
    return out

def family_poly(L,r): return binom_poly(-(6+L+r),r)
def coeff(p,d): return p[d] if d<len(p) else Fraction(0)

def budget2(k,L0,Ls):
    m=L0+k+6
    return sum((Fraction(2*L+3*k+8,2) for L in Ls),Fraction(0))-Fraction(m*m+m*(k-1)+k,2)

def check_all_tiers():
    for k in range(2,31):
        p=euler_coeffs(k); I=mahonian_poly(k)
        for s in range(k+1):
            expected=sum((Fraction(p[t]*elementary(range(k-t),s-t),factorial(k-t))
                          for t in range(s+1)),Fraction(0))
            assert coeff(I,k-s)==expected
            for t in range(s+1):
                r=k-t; L=7; m=6+L+r
                expected_family=Fraction((-1)**(s-t)*elementary(range(m,m+r),s-t),factorial(r))
                assert coeff(family_poly(L,r),k-s)==expected_family

def check_second_tier():
    checked=0
    for k in range(3,13):
        for L0 in range(1,9):
            B=4+L0+2*k
            Ls=[1+((i*7+k+L0)%9) for i in range(B)]
            b=budget2(k,L0,Ls)
            rem=add(mahonian_poly(k),scale(family_poly(L0,k),-1))
            for L in Ls: rem=add(rem,scale(family_poly(L,k-1),-1))
            assert coeff(rem,k)==0 and coeff(rem,k-1)==0
            assert coeff(rem,k-2)==b/factorial(k-2)
            for N in (0,1,max(0,int(b))):
                assert coeff(add(rem,scale(family_poly(1,k-2),-N)),k-2)==(b-N)/factorial(k-2)
            checked+=1
    assert checked==80
    assert Fraction(-9*9-9+4*3*3+14*3+10,2)==-1

def main():
    check_all_tiers(); check_second_tier()
    print("PASS: all coefficient tiers s=0..k for k=2..30")
    print("PASS: second-subleading saturated budgets in 80 parameter combinations")
    print("PASS: exact rational arithmetic; no floating point")

if __name__=="__main__": main()
