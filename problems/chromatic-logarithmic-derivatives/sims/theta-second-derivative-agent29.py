#!/usr/bin/env python3
"""Exact rational replay; the path-count recurrence is independent of H."""
from fractions import Fraction as Q
from itertools import product


def mul(u, v):
    return tuple(sum(u[i] * v[j-i] for i in range(j+1)) for j in range(3))


def add(u, v):
    return tuple(a+b for a, b in zip(u, v))


def scale(u, c):
    return tuple(c*a for a in u)


def power(u, n):
    r = (1, 0, 0)
    for _ in range(n):
        r = mul(r, u)
    return r


def path_jets(q, s):
    # Taylor coefficients of endpoint-conditioned counts at q+t.
    a, b = (0, 0, 0), (1, 0, 0)
    for _ in range(1, s):
        a, b = mul((q-1, 1, 0), b), add(a, mul((q-2, 1, 0), b))
    return a, b


def theta_jet(q, s):
    a, b = path_jets(q, s)
    return mul((q, 1, 0), add(power(a, 3), mul((q-1, 1, 0), power(b, 3))))


def closed_jet(q, s):
    # Signed f(y)=H(y)/y, y=-q.  Work with y-t to match q+t.
    y = -q
    a = (1+y, -1, 0)
    h = add(add(power(a, 3*s), scale(power(a, s+1), -3)), mul(a, (2+y, -1, 0)))
    return scale(mul(h, (1/y, 1/y**2, 1/y**3)), (-1)**(3*s-1))


def brute(s, colors):
    edges = []
    n = 2+3*(s-1)
    for i in range(3):
        path = [0]+list(range(2+i*(s-1), 2+(i+1)*(s-1)))+[1]
        edges.extend(zip(path, path[1:]))
    return sum(all(c[u] != c[v] for u, v in edges) for c in product(range(colors), repeat=n))


def main():
    count = 0
    for s in range(2, 41):
        for q in (Q(-1, 11), Q(-1, 3), Q(-2), Q(-5, 2)):
            assert theta_jet(q, s) == closed_jet(q, s)
            count += 1
    for s in (2, 3):
        for k in (2, 3, 4):
            assert theta_jet(Q(k), s)[0] == brute(s, k)
    a, b = 12, 11
    C = a**96-3*a**33*b**63+a*(a+b)*b**94
    D = 96*a**95-99*a**32*b**63+(2*a+b)*b**94
    E = 96*95*a**94-99*32*a**31*b**63+2*b**94
    R = C*C+C*E-D*D
    assert C > 0 and R > 0
    p, p1, p2 = theta_jet(Q(-1, 11), 32)
    result = (2*p2*p-p1*p1)/(p*p)
    assert result == Q(121*R, C*C) > 1
    print(f'{count} exact jet identities; 6 literal coloring counts; witness PASS')
    print('second derivative =', float(result))
    print('integer numerator R =', R)


if __name__ == '__main__':
    main()
