#!/usr/bin/env python3
"""Exact arithmetic certificate for A46's quotient-two overlap progression lemma."""
from itertools import product

def B(x):
    return (x + 1) * (x + 2) * (x + 3) // 6 if x >= 0 else 0

def prefix(n):
    if n < 0:
        return (0, 0, 0, 0)
    s = n * (n + 1) // 2
    return (n + 1, s, n * (n + 1) * (2 * n + 1) // 6, s * s)

def T(a, t, J):
    assert J >= 0
    if J == 0:
        return 0
    if t == 0:
        return J * B(a)
    if t > 0:
        L, R = max(0, -((-a) // t)), J - 1
        # ceil(-a/t), using integer floor division
        L = max(0, - (a // t))
    else:
        L, R = 0, min(J - 1, a // (-t))
    if L > R:
        return 0
    p = tuple(u - v for u, v in zip(prefix(R), prefix(L - 1)))
    p0, p1, p2, p3 = p
    v = ((a*a*a + 6*a*a + 11*a + 6) * p0
         + t * (3*a*a + 12*a + 11) * p1
         + t*t * (3*a + 6) * p2 + t*t*t * p3)
    assert v % 6 == 0
    return v // 6

def Q(x, d, e):
    return B(x) - B(x-d) - B(x-e) + B(x-d-e)

def S(z, t, J, d, e):
    return T(z,t,J) - T(z-d,t,J) - T(z-e,t,J) + T(z-d-e,t,J)

def test():
    count = 0
    for d, e, J, z, t in product(range(1,9),range(1,9),
                                  range(1,13),range(-20,21),range(-8,9)):
        direct = sum(Q(z+j*t,d,e) for j in range(J))
        assert S(z,t,J,d,e) == direct, (d,e,J,z,t)
        count += 1
    print(f"PASS: {count} exact direct/prefix comparisons")

if __name__ == "__main__":
    test()
