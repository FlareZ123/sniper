#!/usr/bin/env python3
"""Independent exact scalar checks for the all-parallelogram classification
and A94's stable-height derivative. Symbolic, not a geometry formalization."""
import sympy as s
from fractions import Fraction as Q

def zero(name, e):
    assert s.cancel(e) == 0, (name, s.factor(e))
    print(name, "PASS")

B,x,c,w,u,v,T=s.symbols("B x c w u v T", real=True)
E=(1-B)*(1-x*c/B)**2+x*x*(1-c*c)*(2-B)**2/(4*B*B)
P=B**3-(x*x+2*x*c)*B+2*x*x
zero("stationary height envelope", s.diff(E,B)+P/B**3)
zero("height norm Hessian numerator",
     2*E*s.diff(E,x,2)-s.diff(E,x)**2-
     (1-B)*(1-c*c)*(2-B)**2/B**2)
# A94 elasticity derivative: replace x^2 by B^2-Q on the cubic,
# clear denominators and reduce by the exact polynomial P.
Qsym=B**2-x*x
m=1-B
elastic_num=-x*s.diff(E,x)*(2-B)*(4*m-Qsym)-2*E*(4*m*B+(2-B)*Qsym)
num=s.fraction(s.cancel(elastic_num))[0]
zero("elasticity on cubic",s.rem(num,P,c))
# Use J^4, avoiding any radicals: Z=z^2 and T2=(1-Z)^2/(1+Z).
Z=s.symbols("Z")
def J4(Z): return (1+Z)**4/(Z**3*(1-Z)**4)
T2=(1-Z)**2/(1+Z)
R=Z**5-5*Z**4+10*Z**3-Z**2-17*Z+16
zero("parallel separation factorization",J4(T2)/J4(Z)-1-
     (3*Z-1)**2*R/(Z*(Z-3)**4*(Z-1)**2*(Z+1)))
# Exact threshold in c=cos(theta), 0<=c<1.
a,b=s.symbols("a b")
z2=(1-c)/(1+c)
zero("weak and strict containment threshold",
     (1+c)**2*(b*z2*(1+z2)-a*(1-z2)**2)-2*(b*(1-c)-2*a*c*c))
p,q,k=s.symbols("p q k", positive=True)
S=p*p+q*q+2*k*p*q
U=S*p/(p+k*q); V=S*q/(q+k*p)
zero("wedge boundary containment",p*p/U+q*q/V-1)
zero("wedge intercept U", (U-p*p)*(p+k*q)-p*q*(q+k*p))
zero("wedge intercept V", (V-q*q)*(q+k*p)-p*q*(p+k*q))
zero("wedge eigenvalue equation",(S-U)*(S-V)-k*k*U*V)
# In the oblique unit e,f basis with cos(theta)=1/2, use the exact Gram norm.
rh=[(0,0),(1,0),(1,1),(0,1)]
tri=[(0,0),(2,0),(0,2)]
tri2=[(1-x,1-y) for x,y in tri]
def norm2(P,Q):
    dx=P[0]-Q[0];dy=P[1]-Q[1]
    return dx*dx+dx*dy+dy*dy
def det(A,B,C):
    return (B[0]-A[0])*(C[1]-A[1])-(B[1]-A[1])*(C[0]-A[0])
for t in (tri,tri2):
    assert all(norm2(t[i],t[(i+1)%3])==4 for i in range(3))
    assert all(det(t[i],t[(i+1)%3],P)>=0 for P in rh for i in range(3))
    flush=sum(all(det(t[i],t[(i+1)%3],P)==0 for P in (rh[j],rh[(j+1)%4]))
              for i in range(3) for j in range(4))
    assert flush==2
assert set(tri)!=set(tri2)
print("60-degree endpoint: two distinct enclosing side-2 equilateral triangles, each exactly two-flush PASS")
# The finite test here only exercises the exact threshold expression (not a
# floating-point test of the continuum theorem).
count=0
for den in range(1,32):
    for num in range(den):
        c=Q(num,den); z=(1-c)/(1+c)
        for A,B in ((1,1),(1,2),(2,3),(3,7)):
            assert (A*(1-z)**2<B*z*(1+z))==(2*A*c*c<B*(1-c))
            assert (A*(1-z)**2==B*z*(1+z))==(2*A*c*c==B*(1-c))
            count+=1
print("rational threshold strict/weak replay",count,"PASS")
