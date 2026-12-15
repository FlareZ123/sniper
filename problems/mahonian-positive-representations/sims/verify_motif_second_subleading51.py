#!/usr/bin/env python3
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

def mahonian_poly(k):
    p=euler_coeffs(k); out=[Fraction(0)]
    for j,c in enumerate(p):
        r=k-j
        if c: out=add(out,scale(binom_poly(r-1,r),c))
    return out

def family_poly(L,r): return binom_poly(-(6+L+r),r)
def coeff(p,d): return p[d] if d<len(p) else Fraction(0)

def budget(k,L0,Ls):
    m=L0+k+6
    return sum((Fraction(2*L+3*k+8,2) for L in Ls),Fraction(0))-Fraction(m*m+m*(k-1)+k,2)

def run():
    for k in range(2,31):
        p=mahonian_poly(k)
        assert coeff(p,k)==Fraction(1,factorial(k))
        assert coeff(p,k-1)==Fraction(k-3,2*factorial(k-1))
        assert coeff(p,k-2)==Fraction(3*k*k-19*k+2,24*factorial(k-2))
        for r in (k,k-1,k-2):
            f=family_poly(7,r); m=13+r
            if r==k:
                assert coeff(f,k-1)==-Fraction(m+Fraction(k-1,2),factorial(k-1))
                pair=sum((m+i)*(m+j) for i in range(k) for j in range(i+1,k))
                assert coeff(f,k-2)==Fraction(pair,factorial(k))
            elif r==k-1:
                assert coeff(f,k-2)==-Fraction(m+Fraction(k-2,2),factorial(k-2))
            else: assert coeff(f,k-2)==Fraction(1,factorial(k-2))
    checks=0
    for k in range(3,13):
        for L0 in range(1,9):
            B=4+L0+2*k
            Ls=[1+((i*7+k+L0)%9) for i in range(B)]
            b=budget(k,L0,Ls)
            rem=add(mahonian_poly(k),scale(family_poly(L0,k),-1))
            for L in Ls: rem=add(rem,scale(family_poly(L,k-1),-1))
            assert coeff(rem,k)==0 and coeff(rem,k-1)==0
            assert coeff(rem,k-2)==b/factorial(k-2)
            for N in (0,1,max(0,int(b))):
                assert coeff(add(rem,scale(family_poly(1,k-2),-N)),k-2)==(b-N)/factorial(k-2)
            checks+=1
    assert checks==80
    assert Fraction(-9*9-9+4*3*3+14*3+10,2)==-1
    print("PASS: exact Mahonian coefficients k=2..30")
    print("PASS: family coefficients and saturated second-subleading budgets")
    print("PASS: 80 deterministic parameter combinations; no floating point")

if __name__=="__main__": run()
