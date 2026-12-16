#!/usr/bin/env python3
"""Exact rational check of the thin-collar normalized Gram Schur complement.
No external libraries. Analytic proof in the companion manuscript.
"""
from fractions import Fraction as F
from math import factorial, ceil

def rising(x,n):
    z=F(1)
    for i in range(n): z*=x+i
    return z

def falling(x,n):
    z=F(1)
    for i in range(n): z*=x-i
    return z

def check(d,p,m):
    q=p/2; alpha=F(d-1,2); b=F(1,2)-alpha-q
    assert 2*m<d+p-1
    order=list(range(1,m+1))+[0]
    E=[[falling(q,i+j)*rising(b,i)*rising(b,j)/rising(2*b,i+j) for j in order] for i in order]
    for i in range(m):
        pivot=E[i][i]
        assert pivot<0,(d,p,m,i,pivot)
        for j in range(i+1,m+1):
            for k in range(j,m+1):
                E[j][k]-=E[i][j]*E[i][k]/pivot
    exact=F(factorial(m),1)*falling(2*alpha+q-1,m)/(rising(1-q,m)*falling(2*alpha+2*q-1,m))
    assert E[m][m]==exact,(d,p,m,E[m][m],exact)
    return exact

if __name__=='__main__':
    count=0
    for d in range(2,31):
        for j in range(1,20):
            p=F(j,10);m=ceil(F(d-1,2)+p/2)-1
            check(d,p,m);count+=1
            if d<=12:
                for i in range(m):check(d,p,i);count+=1
    print(f'PASS {count} exact rational Schur complements and all negative pivots')
    for d in range(2,11):
        p=F(1);m=ceil(F(d-1,2)+p/2)-1
        print(f'd={d} p=1 m={m}: L/E(sphere)={check(d,p,m)}')
