#!/usr/bin/env python3
"""Exact polynomial replay for Agent37's four-dimensional product bicone.
No sampling, floats, or third-party packages. Coefficients are rational.
"""
from fractions import Fraction as Q

class P(dict):
    def __init__(self, value=0):
        if isinstance(value, dict):
            super().__init__((k, Q(v)) for k, v in value.items() if v)
        else:
            super().__init__({(0, 0): Q(value)} if value else {})
    def __add__(self, other):
        other = other if isinstance(other, P) else P(other)
        out = dict(self)
        for k, v in other.items(): out[k] = out.get(k, 0) + v
        return P(out)
    __radd__ = __add__
    def __neg__(self): return P({k: -v for k, v in self.items()})
    def __sub__(self, other): return self + (-other)
    def __rsub__(self, other): return -self + other
    def __mul__(self, other):
        other = other if isinstance(other, P) else P(other)
        out = {}
        for (i, j), c in self.items():
            for (k, l), d in other.items():
                key = (i+k, j+l)
                out[key] = out.get(key, 0) + c*d
        return P(out)
    __rmul__ = __mul__
    def __truediv__(self, n): return self * (Q(1)/n)
    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        out = P(1)
        for _ in range(n): out = out*self
        return out

t, y = P({(1,0): 1}), P({(0,1): 1})
u = t + (1-t)*y
L = 1-u
an = 2*(t**4+4*t**3+10*t**2+24*t+21)
bn = (1-t)**2*(t**2+6*t+3)
den = 120*(1+t)
G = (1-u**3)/6
R = u**2*L/2
T = L**2*(1+2*u)/6
W = (1-u**2)/2
Dn = bn*u**2 + an*W-den*G
cn = u*L*(an-den*u/2)

TABLES = (
    [[1,3,15,3],[8,48,72,12],[40,150,120,10],[60,120,60,0]],
    [[42,33,0,9],[165,135,15,45],[212,190,44,66],[90,90,30,30]],
    [[10,41,46,12,0,3],[51,177,180,48,9,15],
     [80,242,228,72,28,22],[40,110,100,40,20,10]],
)

def scaled_bernstein(table):
    n, m = len(table)-1, len(table[0])-1
    assert all(len(row) == m+1 for row in table)
    assert all(isinstance(c, int) and c >= 0 for row in table for c in row)
    return sum(c*t**i*(1-t)**(n-i)*y**j*(1-y)**(m-j)
               for i,row in enumerate(table) for j,c in enumerate(row))

assert G == R+T
assert 2*R*W*(1+2*u) == 3*(1+u)*T*u**2
assert an-den/3 == 2*(t**4+4*t**3+10*t**2+4*t+1)
assert den/2-an == 2*(1-t)*(t**3+5*t**2+15*t+9)
# Exact zeroth/first moment of the upper tail at the proposed t.
assert den*((1-t)-(1-t**4)/4)/6 == an*((1-t)-(1-t**3)/3)/2+bn*(1-t**3)/3
assert den*((1-t**2)/2-(1-t**5)/5)/6 == an*((1-t**2)/2-(1-t**4)/4)/2+bn*(1-t**4)/4
assert den*R+2*Dn == 2*(1-t)*scaled_bernstein(TABLES[0])
assert 3*bn*u**2+cn == u*(1-t)**2*scaled_bernstein(TABLES[1])
assert 2*bn*u**2+cn+den*L**3/6 == 2*(1-t)**2*scaled_bernstein(TABLES[2])
# Convert coefficients to C and p: C=8*(alpha+beta)/3.
assert 8*(an+bn) == den*(t**3+3*t**2+t+15)/5
assert an+bn == 3*(t+1)*(t**3+3*t**2+t+15)
print('PASS: 11 exact polynomial identities; 56 nonnegative Bernstein coefficients')
