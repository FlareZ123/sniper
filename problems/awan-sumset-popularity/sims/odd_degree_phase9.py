#!/usr/bin/env python3
"""Exact scalar certificate for odd-degree phase rigidity (not the geometric proof)."""
import sympy as sp
r=sp.symbols('r')
c=(1-r*r)/(1+r*r); s=2*r/(1+r*r)
e1=1-c+s; e2=1-s-c
Q1=sp.diag(-c,s,1,0,-5*e1)
Q2=sp.diag(-s,-c,0,1,-5*e2)
Qx=s*Q1-c*Q2
Qy=c*Q1+s*Q2
Qw=e2*Q1-e1*Q2
def zero(M): return all(sp.cancel(x)==0 for x in M)
assert sp.cancel(c*c+s*s-1)==0
assert zero(Qx-sp.diag(0,1,s,-c,-5*e1))
assert zero(Qy-sp.diag(-1,0,c,s,5*e2))
assert zero(Qw-sp.diag(e1,-e2,e2,-e1,0))
for M,j,d in [(Q1,3,5*c*s*e1),(Qx,0,5*c*s*e1),
              (Q2,2,-5*c*s*e2),(Qy,1,-5*c*s*e2),(Qw,4,e1**2*e2**2)]:
    diag=list(M.diagonal())
    assert sp.cancel(diag[j])==0
    assert all(sp.cancel(x)!=0 for k,x in enumerate(diag) if k!=j)
    assert sp.cancel(sp.prod(x for k,x in enumerate(diag) if k!=j)-d)==0
scale=(2*r*(1-r*r)/(1+r*r)**2)**2
assert sp.cancel(5*c*s*e1-scale*5*(1+r*r)/(1-r))==0
assert sp.cancel(-5*c*s*e2-scale*5*(1+r*r)/(1+r))==0
# Five-pair geometric lattice calculation in the blow-up basis.
a,m=sp.symbols('a m', integer=True)
u=a-m; v=3*m-2*a
assert sp.expand(3*u+v-a)==0
assert sp.expand(u-(a-m))==0
assert sp.expand(u+v-(2*m-a))==0
assert sp.expand(4*u+2*v-2*m)==0
U,M=sp.symbols('U M', integer=True)
V=M-2*U
assert sp.expand((4*U**2+4*U*V-2*M)/2+1-(2*U*(M-U)-M+1))==0
assert sp.expand(2*U*(M-U)-2*(M-1)-2*(M-U-1)*(U-1))==0
# For an odd-degree budget d, nonfixed orbits consume at least 4 units of norm degree.
# m_j+1 <= 2^m_j and sum m_j<=d: direct small partitions as regression.
def parts(n,k=1):
    if n==0:
        yield ()
    for j in range(k,n+1):
        for tail in parts(n-j,j):
            yield (j,)+tail
for d in range(1,12,2):
    for n in range(d+1):
        for ms in parts(n):
            assert sp.prod(j+1 for j in ms)<=2**d
print("PASS: exact pencil determinants, squareclasses, Picard/genus and allocation identities")
