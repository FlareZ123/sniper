#!/usr/bin/env python3
"""Exact symbolic check of Krein specialization in the integral SRG branch."""
from sympy import Matrix, factor, simplify, symbols
s, mu, q = symbols("s mu q", positive=True, integer=True)
a, M = s*(s-1), 2*s-1
n, k = mu+q+2*a+1, mu+a
r, t = s-1, -s
P = Matrix([[1,k,q+a],[1,r,-r-1],[1,t,-t-1]])
Q = simplify(n*P.inv())
d1 = factor((k+r)*(t+1)**2-(r+1)*(k+r+2*r*t))
d2 = factor((k+t)*(r+1)**2-(t+1)*(k+t+2*r*t))
e1 = mu*(s**2-3*s+1)+(s**2+s-1)*(s-1)**2
e2 = mu*(s**2+s-1)+s**2*(s**2-3*s+1)
assert simplify(d1-e1)==0 and simplify(d2-e2)==0
def krein(i,j,h):
    return factor(sum(Q[l,i]*Q[l,j]*P[h,l] for l in range(3))/n)
q111 = factor(krein(1,1,1).subs(q,a**2/mu))
q222 = factor(krein(2,2,2).subs(q,a**2/mu))
assert simplify(q111-(mu+s**2)*e1/(mu*M**2))==0
assert simplify(q222-(mu+(s-1)**2)*e2/(mu*M**2))==0
print("PASS: exact eigenmatrix and Krein factorizations.")
