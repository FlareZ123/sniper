#!/usr/bin/env python3
"""Exact coefficient certificate for the all-real-d first-index-two/gap-two theorem.
No external libraries. Polynomial keys are pairs of nonnegative exponents.
"""
from fractions import Fraction as F
from math import factorial


class P(dict):
    def __init__(self, value=0):
        if isinstance(value, dict):
            super().__init__((k, F(v)) for k, v in value.items() if v)
        else:
            super().__init__({(0, 0): F(value)} if value else {})

    def __add__(self, other):
        other = P(other)
        r = dict(self)
        for k, v in other.items():
            r[k] = r.get(k, 0) + v
        return P(r)

    __radd__ = __add__

    def __neg__(self):
        return P({k: -v for k, v in self.items()})

    def __sub__(self, other):
        return self + (-P(other))

    def __rsub__(self, other):
        return P(other) + (-self)

    def __mul__(self, other):
        other = P(other)
        r = {}
        for (i, j), a in self.items():
            for (k, l), b in other.items():
                e = (i+k, j+l)
                r[e] = r.get(e, 0) + a*b
        return P(r)

    __rmul__ = __mul__

    def __pow__(self, k):
        assert k >= 0
        r = P(1)
        for _ in range(k):
            r = r*self
        return r

    def __truediv__(self, other):
        return self*F(1, other)

    def positive(self):
        assert self.get((0, 0), 0) > 0 and all(v > 0 for v in self.values())


def choose(n, j):
    r = P(1)
    for i in range(j):
        r *= n-i
    return r/factorial(j)


def small(b):
    H = P({(1, 0): 1})
    n = H+b+1
    if b == 4:
        q = [3*n**2, 6*n**2, (n+1)*(5*n-6), 2*(n-2)*(n+1)]
        scale = 8
    elif b == 5:
        q = [5*n**3, 10*n**3, 10*n**2*(n-1), 2*(n-2)*(n+1)*(3*n-4),
             2*(n-3)*(n-2)*(n+1)]
        scale = 24
    elif b == 6:
        q = [45*n**4, 90*n**4, 90*n**3*(n-1), 60*n**2*(n-2)*(n-1),
             4*(n-3)*(n-2)*(n+1)*(7*n-10), 8*(n-4)*(n-3)*(n-2)*(n+1)]
        scale = 16
    else:
        raise ValueError(b)
    # Independently derive the starting descending coefficient list from P_b.
    raw = [choose(n, j)*(n/2)**(b-1-j) for j in range(b)]
    ratio = P(2)/factorial(b)
    for j in range(2, b):
        ratio *= n-j
    raw[-2] -= ratio*n/2
    raw[-1] -= ratio*n
    for a, v in zip(raw, q):
        assert a*factorial(b)*2**(b-1) == scale*n*v
    print('b=', b, 'initial coefficients:', [[int(v.get((i, 0), 0))
          for i in range(max(k[0] for k in v)+1)] for v in q])
    # No cancellation or common-factor division in the symbolic Schur recursion.
    while len(q) > 1:
        a, c = q[0], q[-1]
        for margin in (a-c, a+c):
            margin.positive()
        print('degree=', len(q)-1, 'margin degrees=',
              [max(i for i, j in p) for p in (a-c, a+c)])
        q = [a*v-c*w for v, w in zip(q, reversed(q))][:-1]
    q[0].positive()


def cubic():
    k = P({(1, 0): 1})
    h = P({(0, 1): 1})
    b = k+4
    n = b+h
    D = (b+1)*(b+2)
    v = 2*D*h**2-2*D*b*n*h+D*b**2*n*(n-1)-2*b**2*h*(h-1)-b**4*(n+1)*n
    w = 2*D*b**2*n*(n-1)-4*b**2*h*(h-1)-4*D*b*n*h+4*D*h**2-D*b**2*n**2
    for p in (v, w):
        p.positive()
        print('cubic positive layers:', [[int(p.get((i, j), 0))
              for i in range(max(i for i, jj in p if jj == j)+1)] for j in range(3)])
    # Q > n^2/3 follows from Q > (1/2-1/10-1/30)n^2=11n^2/30.
    assert F(1, 2)-F(1, 10)-F(1, 30) > F(1, 3)
    assert F(17, 6)*F(2**7, factorial(7)) == F(68, 945) < F(3, 4)**8


if __name__ == '__main__':
    for b in (4, 5, 6):
        small(b)
    cubic()
    print('PASS: all exact coefficient identities and strict positivity margins')
