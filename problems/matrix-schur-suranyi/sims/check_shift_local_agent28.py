#!/usr/bin/env python3
"""Exact corroboration of the all-order nilpotent full-shift local theorem."""
import sympy as sp
for m in range(3,19):
    n=m-1
    B=sp.Matrix(n,n,lambda i,j: min(i+1,j+1)*(m-max(i+1,j+1)))
    L=sp.Matrix(n,n,lambda i,j: 2 if i==j else -1 if abs(i-j)==1 else 0)
    W=4*B-m*(sp.eye(n)+sp.ones(n))
    assert B*L==m*sp.eye(n)
    if m%2:
        assert len(W.nullspace())==0
    else:
        v=sp.Matrix([(-1)**i for i in range(n)])
        assert W.nullspace()==[v]
    if m%2: continue
    r=m//2
    J=sp.zeros(m);E=sp.zeros(m);G=sp.zeros(m)
    for i in range(m-1):
        J[i,i+1]=1; E[i,i+1]=-sp.Rational(1,2)
        G[i,i+1]=-sp.Rational(4*(i+1)-3,8)
        for j in range(i+2,m):
            E[i,j]=(-1)**(j-i)
            G[i,j]=sp.Rational(2*i+1,2)*(-1)**(j-i)
    T=sp.Matrix(m,m,lambda i,j:1 if i<=j else 0)
    U=T-sp.eye(m);U1=T*E*T;U2=T*E*T*E*T
    ip=lambda X,Y:sp.trace(X.T*Y)
    first=m*(ip(E,U)+ip(J,U1))-4*ip(U,U1)
    lin=m*(ip(G,U)+ip(J,T*G*T))-4*ip(U,T*G*T)
    q1=m*ip(E,U1);q2=-2*ip(U1,U1);q3=-4*ip(U,U2)
    assert first==0
    assert lin==r*(r-1)
    assert q1==r**3-r**2+sp.Rational(r,2)
    assert q2==-sp.Rational(r*r,2)
    assert q3==-sp.Rational(r*(r-1),2)
    assert lin+q1+q2+q3==r*r*(r-1)
print('exact checks passed m=3..18')
