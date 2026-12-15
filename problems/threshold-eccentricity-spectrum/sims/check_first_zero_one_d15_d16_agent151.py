#!/usr/bin/env python3
"""Exact D=15 and D=16 first-zero-one four-pair endpoint replay.

Uses integer/Fraction arithmetic only. D=16's unique common-(S,M,N)
scalar survivor is separated by the fifth spectral moment of the full
minimum-rule eccentricity matrix.
"""
from fractions import Fraction


def q(t, z):
    return 8 * z * z + t * (4 * z - 1)


def endpoints(D):
    out = []
    for b in range(1, D):
        for h in range(2, D):
            for bp in range(b + 1, D):
                for hp in range(b + 2, h):
                    if h < bp + 2 or b + h > D - 2 or bp + hp > D - 2:
                        continue
                    K = (bp - b) * h * (hp - 1) - b * (bp + 1) * (h - hp)
                    if K <= 0:
                        continue
                    num = 2 * h * hp * (bp - b)
                    if num % K:
                        continue
                    t = num // K
                    if t < 5:
                        continue
                    Z = t * (b + 1) - hp * (t - 2 - 4 * b)
                    N = 2 * b * hp * (2 * D + 1) ** 2 * (t + 2)
                    out.append((b, h, bp, hp, t, K, Z, N, Fraction(N, Z)))
    return out


def positive_T(rows):
    return [r for r in rows if r[6] > 0 and r[8].denominator == 1 and r[8] > 0]


def scalar_solutions(D, rows):
    W = 2 * D + 1
    solutions = []
    for b, h, bp, hp, t, _K, _Z, _N, Tf in rows:
        T = int(Tf)
        R = T - (t + 2) * D * W
        if R <= 0:
            continue
        A, C = q(t, D - b), q(t, h)
        for f in range(1, D - b - h):
            B = q(t, f + h)
            for c in range(1, R // A + 1):
                for e in range(1, (R - A * c) // B + 1):
                    rem = R - A * c - B * e
                    if rem > 0 and rem % C == 0:
                        g = rem // C
                        if g > 0:
                            d = D - b - h - f
                            solutions.append((b, h, bp, hp, t, f, c, e, g, d))
    return solutions


def solve_moments(xs, S0, M, N):
    x1, x2, x3 = xs
    a = [
        [Fraction(1), Fraction(1), Fraction(1), Fraction(S0)],
        [Fraction(x1), Fraction(x2), Fraction(x3), Fraction(M)],
        [Fraction(x1*x1), Fraction(x2*x2), Fraction(x3*x3), Fraction(N)],
    ]
    for i in range(3):
        pivot = next((j for j in range(i, 3) if a[j][i]), None)
        if pivot is None:
            return None
        a[i], a[pivot] = a[pivot], a[i]
        v = a[i][i]
        a[i] = [x / v for x in a[i]]
        for j in range(3):
            if j != i:
                v = a[j][i]
                a[j] = [a[j][k] - v * a[i][k] for k in range(4)]
    return tuple(a[i][3] for i in range(3))


def matmul(a, b):
    n, p = len(a), len(b[0])
    out = [[0] * p for _ in range(n)]
    for i, row in enumerate(a):
        for k, aik in enumerate(row):
            if aik:
                for j, bkj in enumerate(b[k]):
                    if bkj:
                        out[i][j] += aik * bkj
    return out


def identity(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def core_adjacency(runs):
    bits = []
    for bit, length in runs:
        bits.extend([bit] * length)
    n = len(bits)
    a = [[0] * n for _ in range(n)]
    for i, bit in enumerate(bits):
        if bit:
            for j in range(i):
                a[i][j] = a[j][i] = 2
    return a


def fifth_trace(runs, t):
    A = core_adjacency(runs)
    qn = len(A)
    P = identity(qn)
    powers = []
    for _ in range(5):
        P = matmul(P, A)
        powers.append(P)
    trA5 = sum(powers[4][i][i] for i in range(qn))
    m1 = sum(map(sum, powers[0]))
    m2 = sum(map(sum, powers[1]))
    m3 = sum(map(sum, powers[2]))
    c = t - 1
    value = (trA5 - (t - 1) + c**5 + 5*t*m3 + 5*t*c*m2
             + 5*t*(c*c + t*qn)*m1 + 5*c**3*t*qn + 5*c*t*t*qn*qn)

    # Independent direct power of the full eccentricity matrix.
    n = qn + t
    E = [[1] * n for _ in range(n)]
    for i in range(qn):
        for j in range(qn):
            E[i][j] = A[i][j]
    for i in range(qn, n):
        E[i][i] = 0
    Pfull = identity(n)
    for _ in range(5):
        Pfull = matmul(Pfull, E)
    direct = sum(Pfull[i][i] for i in range(n))
    assert direct == value, (direct, value)
    return value


def main():
    d15 = endpoints(15)
    t15 = positive_T(d15)
    s15 = scalar_solutions(15, t15)
    assert (len(d15), len(t15), s15) == (31, 17, [])

    d16 = endpoints(16)
    t16 = positive_T(d16)
    s16 = scalar_solutions(16, t16)
    assert (len(d16), len(t16), len(s16)) == (40, 28, 12)
    assert all(x[:5] == (2, 9, 4, 4, 36) for x in s16)

    moment_survivors = []
    for b, h, bp, hp, t, f, c, e, g, d in s16:
        S0 = c + e + g
        M = b*c + (b+d)*e + (16-h)*g
        N = b*b*c + (b+d)**2*e + (16-h)**2*g
        for dp in range(1, 16-bp-hp):
            masses = solve_moments((bp, bp+dp, 16-hp), S0, M, N)
            if masses and all(x.denominator == 1 and x > 0 for x in masses):
                moment_survivors.append((f,c,e,g,d,dp,*masses))
    expected = [(3,12,8,42,2,3,Fraction(33),Fraction(26),Fraction(3))]
    assert moment_survivors == expected, moment_survivors

    original = [(0,1),(1,2),(0,12),(1,2),(0,8),(1,3),(0,42),(1,9)]
    candidate = [(0,1),(1,4),(0,33),(1,3),(0,26),(1,5),(0,3),(1,4)]
    a = fifth_trace(original, 36)
    b = fifth_trace(candidate, 36)
    assert (a, b) == (9470720100, 9506214180)
    print("PASS D=15: 31 endpoint rows, 17 positive-integral T rows, no positive scalar solution")
    print("PASS D=16: 40 endpoint rows, 28 positive-integral T rows, 12 scalar solutions")
    print("PASS D=16 common S,M,N: exactly one positive-integral candidate survives")
    print(f"PASS fifth spectral trace separates it: {a} != {b} (t=36, order=115)")


if __name__ == "__main__":
    main()
