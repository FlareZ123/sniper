"""Exact chart/degree regression for Agent66's same-side terminal theorem."""
from fractions import Fraction as F
from math import factorial
from random import Random
from itertools import product


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def G(x, h, n):
    r = F(1, factorial(n))
    for i in range(1, n+1):
        r *= h+i-x
    return r


def literal(a, b, c, e1, e2, steps, h, n):
    """Independent evaluation of all five root and four update terms."""
    p, q = (1, 0), (0, 1)
    g = lambda x: G(x, h, n)
    out = g(dot(p, a))+g(dot(q, b))+g(c[0]-c[1])
    out -= e1*g(dot(q, b)+dot(p, c))+e2*g(dot(p, a)-dot(q, c))
    for side, d, jd, jr in steps:
        r = add(p, q)
        D = dot(p, a)+dot(q, b)
        if side == 0:
            R = dot(r, a)
            out += g(R)+d*g(D)-jd*g(D+dot(q, c))-jr*g(R-dot(q, c))
            p = r
        else:
            R = dot(r, b)
            out += g(R)+d*g(D)-jd*g(D-dot(p, c))-jr*g(R+dot(p, c))
            q = r
    return out


def setup(ell, mid, t, e2, left, right, delta, fd):
    P, Q = (1, ell), (0, 1)
    for side in mid:
        if side == 0:
            P = add(P, Q)
        else:
            Q = add(P, Q)
    p, q = P[0], Q[0]
    assert p*Q[1]-P[1]*q == 1 and q > 0
    M = p+(t+1)*q
    IL = ([0] if not e2 else [])+[i+1 for i, (_, r) in enumerate(left) if not r]
    JL = [i for i, (d, _) in enumerate(left) if d]+([ell] if delta else [])
    IR = [i+1 for i, (_, r) in enumerate(right) if not r]
    JR = [i for i, (d, _) in enumerate(right) if d]+([t] if fd else [])
    steps = [(0, 0, d, r) for d, r in left]
    steps += [(a, 1-int(i == 0 and delta), 1, 1) for i, a in enumerate(mid)]
    steps += [(0, 0, d, r) for d, r in right]+[(1, 0, fd, 0)]
    return P, Q, M, IL, JL, IR, JR, steps


def trial(ell, mid, t, e1, e2, left, right, delta, fd, z, s, K, h, n):
    P, Q, M, IL, JL, IR, JR, steps = setup(ell, mid, t, e2, left, right, delta, fd)
    p, q = P[0], Q[0]
    eta = F(M, q)
    T = [Q[1]-i*q for i in range(ell+1)]
    assert min(T) >= 1 and eta > len(JR)
    g = lambda x: G(x, h, n)
    a = (-Q[1]*z, q*z)
    X, Y = M*z+K, z+s
    b = (F(Y-Q[1]*X, q), X)
    expected = g(eta*s-F(K, q))-len(JR)*g(s)+g(0)
    expected += sum(g(-T[i]*z) for i in IL)+len(IR)*g(-z)
    expected -= sum(g((M-T[i])*z+K) for i in JL)
    expected += (1-e1)*g(M*z+K)
    assert literal(a, b, (0, 0), e1, e2, steps, h, n) == expected
    # The moment obstruction is exact, even on non-monotone synthetic masks.
    moments = [sum((M-T[i])**j for i in JL) for j in (1, 2, 4)]
    if moments == [(1-e1)*M**j for j in (1, 2, 4)]:
        assert e1 == 1 and all(M == T[i] for i in JL) and len(JL) <= 1
    # The alternate separation works whenever all singleton residuals vanish.
    alt = e1 == 1 and not IL and not IR
    if alt:
        a = (-M*z, 0)
        X, Y = M*z+s, z+K
        b = (F(Y-Q[1]*X, q), X)
        slopes = [1-M*(p+j*q) for j in JR]
        assert all(v < 0 for v in slopes)
        expected = g(eta*K-F(s, q))-len(JL)*g(s)+g(0)
        expected -= sum(g(v*z+K) for v in slopes)
        assert literal(a, b, (0, 0), e1, e2, steps, h, n) == expected
    return alt


def coeffs(h, n, slope, offset):
    v = [F(1, factorial(n))]
    for i in range(1, n+1):
        w = [F(0)]*(len(v)+1)
        for j, a in enumerate(v):
            w[j] += (h+i-offset)*a
            w[j+1] -= slope*a
        v = w
    return v


def main():
    rng = Random(661215)
    first = second = 0
    for case in range(6000):
        ell, t = rng.randrange(7), rng.randrange(1, 8)
        mid = [rng.randrange(2) for _ in range(rng.randrange(1, 12))]
        if 1 not in mid:
            mid.append(1)
        e1, e2, delta, fd = [rng.randrange(2) for _ in range(4)]
        left = [(rng.randrange(2), rng.randrange(2)) for _ in range(ell)]
        right = [(rng.randrange(2), rng.randrange(2)) for _ in range(t)]
        if case % 3 == 0:
            e1 = e2 = 1
            left = [(d, 1) for d, _ in left]
            right = [(d, 1) for d, _ in right]
        z, s, K = [rng.randrange(-9, 10) for _ in range(3)]
        h, n = rng.randrange(1, 30), rng.randrange(5, 15)
        second += trial(ell, mid, t, e1, e2, left, right, delta, fd, z, s, K, h, n)
        first += 1
    # Explicit degenerate M=T_i example, with J_L={0}, all singleton residuals absent.
    # A single middle b update: Q=(1,3), P=(1,2), M=3 for t=1.
    for n in range(5, 17):
        for z, s, K in ((2, -3, 5), (0, 1, -2), (-4, 2, 8)):
            assert trial(2, [1], 1, 1, 1, [(1, 1), (0, 1)], [(1, 1)], 0, 0, z, s, K, 9, n)
            first += 1
            second += 1
    degrees = 0
    for n, q, mL, K in product(range(5, 22), range(1, 6), (0, 1), (-5, 0, 7)):
        eta = F(3*q+1, q)
        a, b = coeffs(11, n, -F(1, q), eta*K), coeffs(11, n, 1, 0)
        v = [x-mL*y for x, y in zip(a, b)]
        degree = max(i for i, c in enumerate(v) if c)
        assert degree == (n-1 if q == 1 and mL == 1 and n % 2 == 0 else n)
        degrees += 1
    print(f'PASS first={first} alternate={second} degree_controls={degrees}')


if __name__ == '__main__':
    main()
