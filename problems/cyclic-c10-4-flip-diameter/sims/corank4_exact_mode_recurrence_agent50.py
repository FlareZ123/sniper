#!/usr/bin/env python3
"""Exact Z[omega] replay of the corank-four scalar determinant identity.

Checks, for every eligible Fourier mode and every L <= 24, that
D_h = h! [z^h] (1+z)^A (1+omega*z)^B (1+omega^2*z)^C
satisfies the scalar determinant recurrence, with denominators cleared
when alpha=-1/3. This is finite corroboration, not a proof of the
geometric conflict encoding.
"""
from dataclasses import dataclass
from math import comb, factorial

@dataclass(frozen=True)
class E:
    a: int = 0
    b: int = 0

    def __add__(x, y):
        return E(x.a + y.a, x.b + y.b)

    def __neg__(x):
        return E(-x.a, -x.b)

    def __sub__(x, y):
        return x + (-y)

    def __mul__(x, y):
        return E(x.a*y.a - x.b*y.b,
                 x.a*y.b + x.b*y.a - x.b*y.b)

    def __rmul__(x, n):
        return E(n*x.a, n*x.b)

ZERO = E()
ONE = E(1, 0)
OMEGA = E(0, 1)
OMEGA2 = OMEGA * OMEGA
assert OMEGA2 == E(-1, -1)
assert OMEGA2 * OMEGA == ONE
assert ONE + OMEGA + OMEGA2 == ZERO


def epow(x, n):
    out = ONE
    for _ in range(n):
        out = out * x
    return out


def polynomial(A, B, C, L):
    p = [ONE]
    for exponent, root in ((A, ONE), (B, OMEGA), (C, OMEGA2)):
        factor = [comb(exponent, j) * epow(root, j)
                  for j in range(min(exponent, L) + 1)]
        out = [ZERO] * (min(L, len(p) + len(factor) - 2) + 1)
        for i, x in enumerate(p):
            for j, y in enumerate(factor):
                if i + j <= L:
                    out[i+j] = out[i+j] + x*y
        p = out
    return p + [ZERO] * (L + 1 - len(p))


def determinant_recurrence(N, lam, mu, L, thirds=False):
    d = [ONE]
    if L >= 1:
        d.append(-lam)
    if L >= 2:
        d.append(lam*lam + (3*mu if thirds else mu))
    for h in range(3, L+1):
        c = (h-1)*(h-2)*(N-h+3)
        if thirds:
            d.append((-lam)*d[h-1] + (3*(h-1))*(mu*d[h-2])
                     + (27*c)*d[h-3])
        else:
            d.append((-lam)*d[h-1] + (h-1)*(mu*d[h-2])
                     + c*d[h-3])
    return d


def eligible_modes(L):
    if L % 3:
        r = (2*L) % 3
        N = L-r
        t = (L+N)//3
        modes = []
        for a in range(L+1):
            for b in range(L-a+1):
                c = L-a-b
                if max(a, b, c) <= t:
                    modes.append((a, b, c, t-a, t-b, t-c))
        return N, False, modes

    q = L//3
    r = 1 if q % 3 == 1 else 2
    N = L-r
    residue = (q-r) % 3
    modes = []
    for a in range(L+1):
        for b in range(L-a+1):
            c = L-a-b
            if a % 3 == residue and b % 3 == residue and c % 3 == residue:
                A = (4*q-r-a)//3
                B = (4*q-r-b)//3
                C = (4*q-r-c)//3
                assert min(A, B, C) >= 0 and A+B+C == N
                modes.append((a, b, c, A, B, C))
    return N, True, modes


def expected_orbits(L, N):
    if L % 3:
        t = (L+N)//3
        return (comb(L+2, 2) - 3*comb(L-t+1, 2))//3
    q = L//3
    r = 1 if q % 3 == 1 else 2
    residue = (q-r) % 3
    return comb(q-residue+2, 2)//3


def verify(L):
    N, thirds, modes = eligible_modes(L)
    for a, b, c, A, B, C in modes:
        lam = E(a, 0) + b*OMEGA + c*OMEGA2
        mu = E(a, 0) + b*OMEGA2 + c*OMEGA
        d = determinant_recurrence(N, lam, mu, L, thirds)
        scale = 3 if thirds else 1
        p = polynomial(A, B, C, L)
        for h in range(L+1):
            exact = (scale**h * factorial(h)) * p[h]
            assert d[h] == exact, (L, (a,b,c), (A,B,C), h, d[h], exact)
        assert d[L] == ZERO, (L, (a,b,c), d[L])
    assert len(modes) % 3 == 0
    count = len(modes)//3
    assert count == expected_orbits(L, N), (L, count, expected_orbits(L, N))
    return N, count


if __name__ == "__main__":
    total = 0
    for L in range(2, 61):
        N, count = verify(L)
        total += count
        print(f"L={L:2d} N={N:2d} eligible_orbits={count:4d} exact_recurrence=PASS")
    print(f"PASS: {total} eligible Fourier orbits checked across L=2..24")


# Independent direct determinant check over Q(omega), for small L.
from fractions import Fraction

@dataclass(frozen=True)
class QE:
    a: Fraction = Fraction(0)
    b: Fraction = Fraction(0)

    def __add__(x, y):
        return QE(x.a+y.a, x.b+y.b)

    def __neg__(x):
        return QE(-x.a, -x.b)

    def __sub__(x, y):
        return x + (-y)

    def __mul__(x, y):
        return QE(x.a*y.a-x.b*y.b,
                  x.a*y.b+x.b*y.a-x.b*y.b)

    def inv(x):
        norm = x.a*x.a-x.a*x.b+x.b*x.b
        if norm == 0:
            raise ZeroDivisionError
        return QE((x.a-x.b)/norm, -x.b/norm)


def direct_det(L, N, lam, mu, thirds=False):
    zero = QE()
    one = QE(Fraction(1))
    w = QE(Fraction(lam.a), Fraction(lam.b))
    v = QE(Fraction(mu.a), Fraction(mu.b))
    matrix = [[zero for _ in range(L)] for _ in range(L)]
    scale = 3 if thirds else 1
    for i in range(L):
        matrix[i][i] = QE(-w.a, -w.b)
        if i >= 1:
            matrix[i-1][i] = QE(-i*v.a, -i*v.b)
        if i+1 < L:
            matrix[i+1][i] = QE(Fraction(scale))
        if i >= 2:
            c = 3*i*(i-1)*(N-i+2) if thirds else i*(i-1)*(N-i+2)
            matrix[i-2][i] = QE(Fraction(c))
    determinant = one
    for col in range(L):
        pivot = next((r for r in range(col, L) if matrix[r][col] != zero), None)
        if pivot is None:
            return zero
        if pivot != col:
            matrix[pivot], matrix[col] = matrix[col], matrix[pivot]
            determinant = -determinant
        p = matrix[col][col]
        determinant = determinant*p
        inverse = p.inv()
        for row in range(col+1, L):
            if matrix[row][col] == zero:
                continue
            factor = matrix[row][col]*inverse
            for j in range(col+1, L):
                matrix[row][j] = matrix[row][j]-factor*matrix[col][j]
            matrix[row][col] = zero
    return determinant


for L in range(2, 13):
    N, thirds, modes = eligible_modes(L)
    for a, b, c, A, B, C in modes:
        lam = E(a, 0) + b*OMEGA + c*OMEGA2
        mu = E(a, 0) + b*OMEGA2 + c*OMEGA
        recurrence_value = determinant_recurrence(N, lam, mu, L, thirds)[L]
        matrix_value = direct_det(L, N, lam, mu, thirds)
        assert matrix_value == QE(Fraction(recurrence_value.a),
                                  Fraction(recurrence_value.b)), (L, (a,b,c))
print("PASS: direct exact determinant agrees for every eligible mode L=2..12")
