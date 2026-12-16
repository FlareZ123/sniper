#!/usr/bin/env python3
"""Exact scalar bridge for overlap-core-agent21; no third-party dependencies."""
from fractions import Fraction as F
from math import comb, prod

def fall(n,r):
    return prod(range(n-r+1,n+1)) if n>=r>=0 else 0

def P(m,k):
    return sum(comb(m,j)*fall(k,m+j) for j in range(m+1)) if k>=m else 0

def split_bound(m,a):
    k=m+a
    total=0
    for j in range(1,min(m,a+3)+1):
        mono=fall(k-2,m-j)
        if j<=a:
            low=prod((a+j-2*s)*(a+j-2*s-1)+2 for s in range(j-1))
            residual=(a-j+2)*k
        else:
            low=prod((a+j-2*s)*(a+j-2*s-1)+2 for s in range(a))
            residual=k*(2 if j-a==3 else 1)
        total+=comb(m-1,j-1)*mono*low*residual
    return total

def main():
    bridge=0
    for m in range(2,12):
        for a in range(1,(m-1)//2+1):
            bound=split_bound(m,a)
            target=P(m,m+a)
            assert bound>target,(m,a,bound,target)
            bridge+=1
    assert bridge==25
    for a in range(1,8):
        m=max(12,2*a+1)
        x=F(a,m-a+1)
        R=F((2*a+1)*(m-a)*(m-a-1),m*(m+a-1))
        U=1+x+x*x/(2*(1-x/3))
        assert R>U,(a,m,R,U)
    ratios=0
    first=0
    for k in range(3,81):
        for m in range(2,k):
            X,Y=P(m-1,k-1),P(m-1,k-2)
            assert F(X,Y)<=F((k-1)*m,k-m)<=(k-1)**2
            ratios+=1
        for d in range(2,min(k,4)+1):
            delta=k-(k-d)*F(k,k-1)**d
            E=(k*k-k+d)*F(k,k-2)**(d-1)-k*(k-1)
            forms={
                2:F(k*(k+2),k-2),
                3:F(k*k*(k*k+4*k-7),(k-2)**2*(k-1)),
                4:F(k*k*(14*k**3-43*k*k+40*k-8),(k-2)**3*(k-1)**2),
            }
            assert delta>=0 and E-(k-1)**2*delta==forms[d]>0
            first+=1
    print(f"PASS: {bridge} fixed small-order cases; 7 rational comparisons; {ratios} ratio and {first} identity diagnostics")

if __name__=="__main__":
    main()
