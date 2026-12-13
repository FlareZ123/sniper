#!/usr/bin/env python3
"""Exact scalar and heat certificate for the C7 length>=45 theorem."""
from fractions import Fraction as F
from math import factorial

# Alternating sine Taylor bounds (pi bounds are classical).
def sinpoly(x, k):
    return sum((-1)**i*x**(2*i+1)/factorial(2*i+1) for i in range(k+1))
lo, hi = F(314159,100000), F(314160,100000)
for j, b in [(1,F(3,16)),(2,F(3,5)),(3,F(19,20))]:
    a = sinpoly(lo*j/7,3)
    assert a > 0 and a*a > b
assert sinpoly(hi*3/7,2)**2 < F(24,25)
assert 1-F(15,16)*F(3,16) < F(91,100)**2
assert 1-F(15,16)*F(3,5) < F(2,3)**2
assert 1-F(15,16)*F(19,20) < F(1,3)**2
assert F(91,100)*F(2,3) < F(39,50)**2
assert F(129**2,4*128) < 36
assert F(4096,576) > 3+F(2,64)
assert F(93,32)**6*F(31,32)**192/720 > 2*F(1,63)**2
n=45
r=F(39,50)**n
d=6*F(91,100)**n
assert d < 1
assert F(3*n,2)*(130*r+1536*(24*n+6)*r*r)+2*(n-1)*d*d/(1-d) < 1
assert F(46,45)*F(39,50) < 1
assert F(46,45)*F(24*46+6,24*45+6)*F(39,50)**2 < 1
assert F(45,44)*F(91,100)**2 < 1

# Integer heat recurrence at a rational lower endpoint l/D.
def heat_num(m,l,D):
    h=[0]*7+[1]
    den=1
    for _ in range(m):
        den*=D
        h=[0]+[l*h[i-1]+(D-2*l)*h[i]+l*h[i+1] for i in range(1,7)]+[den]
    return h[1],den-h[6]

D=4096
rows=0
for l in range(D//64,3*D//8):
    u=l+1
    n=45
    if u<=D//16:
        n=max(n,D**3//(576*u**3)+1)
    a,b=heat_num(n-2,l,D)
    assert b>0 and (D-u)**2*a > 2*u*u*b,(l,n)
    rows+=1
assert rows==1472
print('PASS: C7 cutoff 45; 1472 heat rows and all scalar inequalities')
