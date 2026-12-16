"""Exact degree-five Bernstein lower bound used in the circular-corner theorem."""
from fractions import Fraction as Q
from math import comb

def mul(p, q):
    out = [Q(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return out

b = Q(77, 100)
c = (1-b*b)/2
pi0 = Q(157,50)
h = Q(263,1000)
assert b*(1+h+h*h/2+h**3/6) > 1
assert Q(3,16) > c*b
p = [c*pi0/2]
for q in ([1,-h], [1,1], [2,1], [1+pi0**2/8,-pi0**2/2,pi0**2/2]):
    p = mul(p,q)
p[0] -= 1
n = len(p)-1
assert n == 5
minimum = None
for i in range(5):
    a = [sum(p[j]*comb(j,k)*Q(i,5)**(j-k)/5**k for j in range(k,n+1)) for k in range(n+1)]
    beta = [sum(a[k]*Q(comb(j,k),comb(n,k)) for k in range(j+1)) for j in range(n+1)]
    assert min(beta) > 0
    minimum = min(beta) if minimum is None else min(minimum, *beta)
assert minimum == Q(252171869162819,62500000000000000)
print(f'PASS: 30 positive rational Bernstein coefficients, minimum {minimum}')
