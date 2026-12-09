#!/usr/bin/env python3
"""Check Hessian pair formulas from literal product and trace expansion."""
from itertools import combinations
import sympy as sp

def mul(A,B):return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def add(A,B):return [[A[i][j]+B[i][j] for j in range(2)] for i in range(2)]
def trace(A):return A[0][0]+A[1][1]
def sumM(xs):
    z=[[0,0],[0,0]]
    for A in xs:z=add(z,A)
    return z
def coeff(m,a,b,x):
    z=[[0,0],[0,0]]; I=[[1,0],[0,1]]; prod=[I,z,z]; S=[z,z,z]
    for i in range(m):
        q=x[i] if a[i]!=b[i] else 0
        P=[[[a[i],0],[0,b[i]]],[[0,q],[q,0]],[[ (b[i]-a[i])*q*q,0],[0,(a[i]-b[i])*q*q]]]
        prod=[sumM([mul(prod[k],P[j-k]) for k in range(j+1)]) for j in range(3)]
        S=[add(S[j],P[j]) for j in range(3)]
    return m*trace(prod[2])-sum(trace(mul(S[k],S[2-k])) for k in range(3))
def expected(m,r,s,x):
    # labels A=-1, C=m, B_j=j
    if r==s:return 0
    if r==-1 and s<m:return 0
    if r==-1 and s==m:
        return m*sum(q*q for q in x)+m*sum(x[i]*x[(i+1)%m] for i in range(m))-2*sum(x)**2
    if s==m:
        y=[x[i] for i in range(m) if i!=r]
        return 2*(m-1)*sum(q*q for q in y)-2*sum(y)**2
    return (m-2)*(x[r]+x[s])**2
def pat(m,r):return [int(r!=m and i!=r) for i in range(m)]
# Testing coordinate unit vectors and all pairs determines each real quadratic form.
for m in range(3,14):
    for r,s in combinations(range(-1,m+1),2):
        a,b=pat(m,r),pat(m,s);inds=[i for i in range(m) if a[i]!=b[i]]
        for k in (1,2):
            for I in combinations(inds,k):
                x=[int(i in I) for i in range(m)]
                assert coeff(m,a,b,x)==expected(m,r,s,x),(m,r,s,I)
    if m%2==0:
        p=m//2;t=sp.symbols('t');v=(1-t*t)**2/(1+t*t)**2
        assert sp.series(m*((p-1)-p*v+v**p),t,0,5).removeO().expand()==16*p*p*(p-1)*t**4
print('all projection Hessian pattern pairs m=3..13 and even quartic jets PASS')
