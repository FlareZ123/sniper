"""Exact regression for the arbitrary-index large-y q-SGS obstruction."""
from fractions import Fraction as F
from itertools import permutations
from math import comb
from random import Random


def mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def moment(n, q, x, a, b):
    if n == 0:
        return [F(1)]
    p = [x]
    for i in range(1, n):
        c = q**i*x + (q**i-1)*a/(q-1) + (q**n-q**i)*b/(q-1)
        p = mul(p, [c, F(1)])
    return p


def det3(poly):
    out = [F(0)]
    for p in permutations(range(3)):
        sign = (-1)**sum(p[i] > p[j] for i in range(3) for j in range(i+1, 3))
        v = mul(mul(poly[0][p[0]], poly[1][p[1]]), poly[2][p[2]])
        out.extend([F(0)] * max(0, len(v)-len(out)))
        for i, c in enumerate(v):
            out[i] += sign*c
    while len(out) > 1 and not out[-1]:
        out.pop()
    return out


def d(q, I):
    i, j, k = I
    return (q**j-q**i)*(k*q**k-i*q**i) - (q**k-q**i)*(j*q**j-i*q**i)


def check(s, I, J, q, x, a, b):
    P = {n: moment(n, q, x, a, b) for n in {s+i+j for i in I for j in J}}
    assert min(P) >= 1
    p = det3([[P[s+i+j] for j in J] for i in I])
    D = 3*s+sum(I)+sum(J)-3
    assert len(p)-1 == D-2, (s,I,J,q,x,a,b,p)
    assert p[-1] == -x**3*(b/(q-1))**2*q**(2*s)*d(q,I)*d(q,J) < 0
    return p


rng = Random(2319)
for _ in range(120):
    I = sorted(rng.sample(range(6), 3)); J = sorted(rng.sample(range(6), 3))
    s = rng.randrange(3)
    if s+I[0]+J[0] == 0:
        s = 1
    check(s,I,J,rng.choice([F(3,2),F(2),F(5,2)]),rng.choice([F(1,2),F(1),F(2)]),rng.choice([F(0),F(1),F(3)]),rng.choice([F(1,2),F(1),F(2)]))

for m in range(1,21):
    for n in range(1,21):
        cs = [n*comb(m+n,k)-(m+n)*(comb(n,k) if k <= n else 0)+(m if k==0 else 0) for k in range(m+n+1)]
        assert cs[0]==cs[1]==0 and cs[2]>0 and min(cs)>=0

p=check(1,[0,1,2],[0,1,2],F(2),F(1),F(0),F(1))
assert p == [35389440,9633792,684032,14848,-16]
value=sum(c*1000**i for i,c in enumerate(p))
assert value == -458298818560
print('PASS: 120 exact arbitrary-index determinant identities, 400 r-coefficient checks; explicit determinant =', value)
