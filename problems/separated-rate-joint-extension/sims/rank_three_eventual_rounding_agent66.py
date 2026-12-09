#!/usr/bin/env python3
"""Exact rational cubic checks for the eventual rank-three rounding theorem.
No numerical root solver; signs use the discriminant of a rational cubic.
This is a finite diagnostic, not the proof of eventual dominance.
"""
from fractions import Fraction as Q
from itertools import product

def det(rows):
    a,b,c=rows
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

def nodes(lam):
    return [lam[2],lam[1]+1,lam[0]+2]

def balanced(n):
    k,j=divmod(n,3)
    return tuple(k+(i<j) for i in range(3))

def cubic(c,x):
    r=1+1/c
    base=x[0]
    V=(x[1]-x[0])*(x[2]-x[0])*(x[2]-x[1])
    coeff=[Q(0)]*4
    for eps in product((0,1),repeat=3):
        rows=[]
        for t,e in zip(x,eps):
            w=r**(t-base) if e else Q(1)
            rows.append([w,w*t/r**e,w*t*(t-1)/r**(2*e)])
        coeff[sum(eps)]+=det(rows)/V
    assert coeff[0]==1
    assert coeff[3]==r**(sum(x)-3*base-3)
    return coeff  # variable z = exp(-T)*r**base

def cubic_by_dd(c,x):
    # Independent row-replacement formula; same z variable.
    r=1+1/c
    delta=1/(c+1)
    m=Q(sum(x),3)
    base=x[0]
    ans=[Q(1),Q(0),Q(0),r**(sum(x)-3*base-3)]
    for i,xi in enumerate(x):
        j,k=[t for j,t in enumerate(x) if i!=j]
        den=(xi-j)*(xi-k)
        a=1+delta*((3*m+1-delta)*xi-(3-delta)*xi*xi)/den
        b=1+(r-1)*((r+2)*xi*xi-(3*m+r)*xi)/den
        ans[1]+=r**(xi-base)*a
        ans[2]+=r**(j+k-2*base-3)*b
    return ans

def negative(a):
    d,c,b,e=a # constant, linear, quadratic, cubic
    disc=b*b*c*c-4*e*c**3-4*b**3*d-27*e*e*d*d+18*e*b*c*d
    return disc>0 and (b<0 or c<0)

def main():
    checks=0
    for p in range(1,10):
        for q in range(1,6):
            c=Q(p,q)
            for x1 in range(1,8):
                for x2 in range(x1+1,10):
                    x=[2,2+x1,2+x2]
                    assert cubic(c,x)==cubic_by_dd(c,x)
                    checks+=1
    print("Exact row-choice/divided-difference cubic identities:",checks)
    for c in [Q(10),Q(101,10),Q(201,20),Q(301,30),Q(401,40),Q(501,50),Q(101,3),Q(101,4),Q(101,7),Q(100),Q(1001,10),Q(2001,20),Q(3001,30),Q(4001,40)]:
        A=6*c*(c+1)
        n=A.numerator//A.denominator
        ceil=-(-A.numerator//A.denominator)
        # Exact computation of balanced floor/ceiling cubics has only small exponents.
        fneg=negative(cubic(c,nodes(balanced(n))))
        cneg=negative(cubic(c,nodes(balanced(ceil))))
        assert cneg,(c,ceil)
        if n>0:
            assert not negative(cubic(c,nodes(balanced(n-1)))),(c,n-1)
        print("c =",str(c),"floor =",n,"fraction =",str(A-n),"balanced first candidate =",n if fneg else ceil)

if __name__=="__main__":
    main()
