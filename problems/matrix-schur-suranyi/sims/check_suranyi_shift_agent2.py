#!/usr/bin/env python3
from itertools import combinations
from math import comb
from random import Random
import sympy as s

def g(xs):
    n=len(xs); d=xs[0].rows
    S=sum(xs,s.zeros(d));P=s.eye(d)
    for X in xs:P=P*X
    return (n-1)*sum(s.trace(X**n) for X in xs)+n*s.re(s.trace(P))-s.trace(S*sum((X**(n-1) for X in xs),s.zeros(d)))

def check(xs,t):
    m=len(xs);d=xs[0].rows;S=sum(xs,s.zeros(d))
    val=g(xs)
    for j in range(2,m):
        sub=sum(g([xs[i] for i in I]) for I in combinations(range(m),j))
        p=sum(s.trace(X**j) for X in xs)
        q=s.trace(S*sum((X**(j-1) for X in xs),s.zeros(d)))
        val+=t**(m-j)*(s.Rational(m,j)*sub+s.Rational(comb(m,j)*(m-j),m*(m-1))*(m*p-q))
    assert val==g([X+t*s.eye(d) for X in xs])

r=Random(3140)
for m in range(2,8):
    for _ in range(3):
        B=[s.Matrix(2,2,[r.randint(-2,2) for _ in range(4)]) for _ in range(m)]
        check([X*X.T for X in B],s.Rational(r.randint(1,5),3))
for m in range(2,9):
    K=s.Matrix(m,m,lambda i,j:s.Rational(r.randint(-2,2),3*m) if i<j else 0)
    I=s.eye(m);E=I-K.T*K;F=I-K*K.T;P=[K**j for j in range(m+2)]
    M=lambda a,b:s.trace(P[a].T*P[b]);H=lambda a,b:s.trace(P[a].T*E*P[b]*F)
    for a in range(m):
        for b in range(m):
            assert M(a,b)==sum((t+1)*H(a+t,b+t) for t in range(m-max(a,b)))
    U=sum(P[1:m],s.zeros(m))
    L=m*s.trace(K.T*U)-2*s.trace(U.T*U)
    R=sum(a*(m-a-1)*H(a,a) for a in range(1,m))+sum(a*(m-2*a-2)*H(a,b) for a in range(1,m) for b in range(a+1,m))
    assert L==R
    J=s.Matrix(m,m,lambda i,j:int(j==i+1));V=sum((J**j for j in range(1,m)),s.zeros(m))
    assert m*s.trace(J.T*V)==2*s.trace(V.T*V)
print('PASS: 18 exact matrix shift identities, 7 nilpotent defect tables and extremal shifts')
for a,b,n in [(1,1,3),(1,1,4),(1,2,3),(2,3,2),(3,1,3),(2,2,3),(1,4,2)]:
    mats=[s.Matrix(2,2,[r.randint(-2,2) for _ in range(4)]) for _ in range(2)]
    A,B=[X*X.T for X in mats];m=(a+b)*n;rr=a*n;ss=b*n
    tr=s.trace;P=tr((A**a*B**b)**n)
    L=(rr*(n-1)*tr(A**m)+ss*(n-1)*tr(B**m)-rr*n*tr(A**(m-b)*B**b)-ss*n*tr(A**a*B**(m-a))+m*P)
    assert g(([A]*a+[B]*b)*n)>=L>=0
print('PASS: 7 periodic two-value exact lower bounds')
