"""Reproduce the exact symbolic identity and finite arithmetic diagnostics.
Universal validity is proved in the linked analytic manuscript; SymPy is used only
as a separate exact expansion check.
"""
from math import isqrt
import sympy as sp

m,k,x=sp.symbols('m k x', integer=True)
D=m*m-1
q=x*x-D
P=x*q
R=D-2*m*k-k*k
S=2*(D-2*m*k)
j=m-2*k
N=2*m*S
rhs=(2*(q+k*(x+m))**2+(-P+x+m)**2+(2*R-1)*(x+m)**2
     +(j*P+1)**2+S-1+(N-1-j*j)*P**2)
assert sp.expand(rhs-N*(P*P+x+m))==0
for m in range(2,100001):
    k=isqrt(2*m*m-2)-m
    D=m*m-1
    R=D-2*m*k-k*k
    S=2*(D-2*m*k)
    j=m-2*k
    N=2*m*S
    assert k>=0 and R>=1 and S>=2 and 1<=j<=m
    assert N-1-j*j>=0 and N<=4*m*D
print("universal symbolic identity PASS; arithmetic m=2..100000 PASS")
