#!/usr/bin/env python3
"""Exact scalar certificate for eventual unique runner-up minimal-fort tree."""
from fractions import Fraction as Q
lo=Q(132471795724474,10**14); hi=Q(132471795724475,10**14)
assert lo**3-lo-1<0<hi**3-hi-1
h=1/lo; r=h*h; s=h**3; q=Q(993,1000); g=4*h**5; gl=4/hi**5
u=Q(979,1000); b=Q(996,1000); K=Q(5,2)
assert Q(5,4)<lo<hi<Q(4,3)
assert Q(9804,10000)<gl<g<Q(981,1000)
assert max(3*h**4,5*h**6)<u and g*g<u
assert max(s,s+r*r,2*r*(1-q)+s*q*q,2*r*r+s**3)<gl
assert 3*r/2<1 and q<1 and s<1
# at least two leaf children and at least one other child
assert r*h**2*(1+2*h)<u
assert h*(1+3*h)<1+2*h
# exactly one leaf: k=2, k=3 and k>=4
assert s*s+r*r+h*r<u
assert max(s+r**3,s*s+r**3+2*h*r*r)<u
assert s*q**3+(r+3*h)*r**3<u
assert 4*r/3<1
# no leaf: product-bound plus linear chord in sum z_i
for U,a in [(2*s*g,r),(g*g,h**4)]:
    rho=2*r*a/(1-s*s)
    assert 0<U<1 and 0<rho<1 and 3*a/2<1
    assert U+rho*(1-U)<u
# high leaf count: f(T)/p^n below lower bound for broom
assert (K+h)*b**451<Q(545,1000)*gl
# Perron entrywise bound at chain length 31; extends by right multiplication.
J=((0,1,1),(0,0,1),(1,0,0))
def mul(A,B):return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)) for i in range(3))
A=((1,0,0),(0,1,0),(0,0,1))
for _ in range(31): A=mul(A,J)
v=(lo,1/hi,Q(1)); w=(Q(1),1/hi,lo)
d_hi=2*hi+r; d_lo=2*lo+1/hi**2
alpha=Q(100002,100000)
assert all(A[i][j]<=alpha*lo**31*v[i]*w[j]/d_hi for i in range(3) for j in range(3))
c_hi=hi**2/d_lo
assert alpha*c_hi*u+2*K*h**32<Q(545,1000)*gl
# skeleton has <=2L-2 vertices and <=2L-3 edges; 31 internal vertices required.
assert 2*452-2+30*(2*452-3)+1==27933
print('PASS: all scalar inequalities, uniform rooted gap and threshold 27933')
