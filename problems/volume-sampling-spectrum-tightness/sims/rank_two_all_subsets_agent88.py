#!/usr/bin/env python3
"""Exact scalar checks for all-subset rank-two equality classification.

For the explicit block, all m-subsets are of only two types. The checker
verifies both determinants, trace-inverse ratios, and characteristic data
using Fraction; no square root approximation is necessary.
"""
from fractions import Fraction as F
from itertools import product,combinations
from math import comb


def check(n,m,t,B1,B2):
    q=(B1+B2)/n
    d=B1*B2
    d2=2*d/(n*(n-1))
    D=comb(m,2)*d2
    H=(2*t+m*q)/(t*t+m*t*q+D)
    G=F(m-2)/t+H
    c=1/H
    x=t-c
    X=x/(m-1)
    b=(2*t*c-t*t)/comb(m,2)
    assert X==(t*t-D)/((m-1)*(2*t+m*q))
    if X<=0:
        feasible=False
    else:
        w=b/(2*X)
        E=d/((n-1)*X)
        assert w==t*(t*q+(m-1)*d2)/(t*t-D)
        assert w+X>0
        assert m*(m-1)*x*(w+X)==(m-1)*(2*t*c-t*t)+m*x*x
        assert E==n*w-B1-B2
        w1=w-E
        v2=w*w1-d/(n-1)
        assert v2==w*w-(w+X)*E
        assert (n-1)*v2==((n-1)*w-min(B1,B2))*(max(B1,B2)-(n-1)*w)
        feasible=v2>=0
    if d<0:
        assert feasible and v2>0
    else:
        p,s=sorted((abs(B1),abs(B2)),reverse=True)
        sign=1 if B1>0 else -1
        poly=(p-(n-1)*s)*t*t-sign*2*(m-1)*p*s*t-p*p*s*m*(m-1)/(n-1)
        assert feasible==(poly>=0)
        if sign>0 and p/s<=n-1:assert not feasible
        if sign<0:
            R0=1+F((n-m)*(n-m-1),n-1)
            if p/s<=R0:assert not feasible
            if p/s>=n-1:assert feasible
    if not feasible:return 0
    assert (n-1)*w+w1==B1+B2
    assert (n-1)*(w*w1-v2)==d
    S0=m*w; D0=F(0)
    S1=(m-1)*w+w1; D1=(m-1)*(w*w1-v2)
    for S,J in ((S0,D0),(S1,D1)):
        den=t*t+t*S+J
        assert den>0
        assert (2*t+S)/den+F(m-2)/t==G
        assert J==(c-t)*S+2*t*c-t*t
    return 1


def check_edge_injection(n,m):
    edges=list(combinations(range(n),2))
    sets=list(combinations(range(n),m))
    A=[[F(i in S and j in S) for i,j in edges] for S in sets]
    R=0
    for col in range(len(edges)):
        pivot=next((j for j in range(R,len(A)) if A[j][col]),None)
        if pivot is None:continue
        A[R],A[pivot]=A[pivot],A[R]
        v=A[R][col]
        for j in range(R+1,len(A)):
            if A[j][col]:
                c=A[j][col]/v
                A[j][col:]=[a-c*b for a,b in zip(A[j][col:],A[R][col:])]
        R+=1
    assert R==len(edges)


def main():
    vals=[F(1,5),F(1),F(2),F(3),F(5),F(10),F(30)]
    ts=[F(1,10),F(1,2),F(1),F(2),F(3),F(5),F(10),F(30),F(100)]
    counts={}; total=0; yes=0
    for n in range(4,17):
        for m in range(2,n-1):
            for t,p,s,(sgn1,sgn2) in product(ts,vals,vals,[(1,1),(-1,-1),(1,-1)]):
                B1,B2=sgn1*p,sgn2*s
                if min(t+B1,t+B2)<=0:continue
                z=check(n,m,t,B1,B2)
                total+=1; yes+=z
                a,b=counts.get((sgn1,sgn2),(0,0));counts[(sgn1,sgn2)]=(a+1,b+z)
    ranks=0
    for n in range(4,10):
        for m in range(2,n-1):
            check_edge_injection(n,m);ranks+=1
    print('PASS',total,'exact parameter cases,',yes,'equality witnesses,',ranks,'exact inclusion-matrix ranks')
    print('by sign pattern (cases,equality):',counts)

if __name__=='__main__':main()
