"""Exact rational certificate for refined all-root triangle-overlap constant.

Run: python triangle_overlap_agent58.py
No floating point is used. NetworkX optional diagnostics are not required.
"""
from fractions import Fraction as F
from math import comb

L=F(1993,1000)
Z=F(151,100)
LO=2/Z
P=[-F(21097,7000),F(7),F(84178341,14000000),
   -F(12234947793,800000000),F(22700207,2800000),-F(1057,800)]

def polynomial(x):
    y=L-x
    s=F(1,7)+7*y/8
    return (Z-s)*(8-x*x*(x+3*y))-x*x*y*s*(Z*x-1)

# Degree at most five; equality at six distinct rational points
# establishes the coefficient expansion.
for x in map(F,range(6)):
    assert polynomial(x)==sum(c*x**j for j,c in enumerate(P))

def bernstein(i):
    h=(L-LO)/16
    a=LO+h*i
    c=[sum(P[j]*comb(j,k)*a**(j-k)*h**k for j in range(k,6))
       for k in range(6)]
    return [sum(c[k]*F(comb(j,k),comb(5,k)) for k in range(j+1))
            for j in range(6)]

B=[b for i in range(16) for b in bernstein(i)]
assert len(B)==96
assert min(B)==F(682475633138970263066002171809,59624639807488000000000000000000)
assert min(B)>F(1,100)
assert (L/3)**3>F(497,750)**3
print("PASS: exact degree-five expansion, 96 Bernstein coefficients > 1/100")
print("minimum coefficient:",min(B))
print("new leading constant:",(L/3)**3)
