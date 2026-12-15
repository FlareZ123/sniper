#!/usr/bin/env python3
"""Exact mod-16 Frobenius recurrence and two-sign-prime lift.

The mod-2 primitive Fourier witness at level 1861 is lifted to U_L(t) mod 4.
Two distinct prime factors congruent to -1 mod r then contribute a factor 2,
which remains nonzero mod 4. All matrix and recurrence arithmetic is exact.
"""
from math import comb, isqrt
from itertools import product
import time
import numpy as np
import sympy as sp
import check_level2145_agent40 as L

LEVEL = 1861
R = 761838257287
C = 193707721
G = 3
P = 2 * R * C
START = 12
MOD = 16


class Jump16:
    def __init__(self):
        L.PRIMES = (LEVEL,)
        symbols = L.Symbols(LEVEL)
        H = symbols.matrix
        n = H.shape[0]
        d = 2 * n
        assert symbols.cusps == 2 and n == 309 and symbols.genus == 154
        print("constructed exact relative Hecke matrix", n, flush=True)

        raw = sp.Matrix(H.toarray()).charpoly().all_coeffs()
        assert all(a.is_Integer for a in raw)
        cp = list(map(int, raw))
        coeff = np.zeros(d + 1, dtype=np.int64)
        for j, a in enumerate(cp):
            for k in range(min(3, n - j) + 1):
                coeff[j + 2 * k] = (
                    int(coeff[j + 2 * k]) + a * comb(n - j, k) * (2 ** k)
                ) % MOD
        assert coeff[0] == 1

        # Newton sums for the monic degree-d companion characteristic polynomial.
        sums = np.zeros(d + 1, dtype=np.int64)
        sums[0] = d % MOD
        for t in range(1, d + 1):
            value = t * int(coeff[t])
            for j in range(1, t):
                value += int(coeff[j]) * int(sums[t - j])
            sums[t] = (-value) % MOD

        # Independent direct matrix recurrence for C=[[H,-2I],[I,0]].
        A = H.toarray() % MOD
        x = 2 * np.eye(n, dtype=np.int64) % MOD
        y = A.copy()
        for t in range(d + 1):
            assert int(sums[t]) == int(x.trace()) % MOD, (
                t, int(sums[t]), int(x.trace()) % MOD
            )
            x, y = y, (A @ y - 2 * x) % MOD

        self.d = d
        self.sums = sums[:d]
        self.char_tail = coeff[1:][::-1].copy()
        self.one = np.zeros(d, dtype=np.int64)
        self.one[0] = 1
        X = np.zeros(d, dtype=np.int64)
        X[1] = 1
        self.powers = [X]
        print("Newton/direct matrix traces agree modulo 16", d + 1, flush=True)

    def mul(self, a, b):
        d = self.d
        z = np.convolve(a, b)
        for j in range(len(z) - 1, d - 1, -1):
            v = int(z[j]) % MOD
            if v:
                z[j - d:j] -= v * self.char_tail
        return z[:d] % MOD

    def times_x(self, a):
        z = np.empty(self.d, dtype=np.int64)
        z[0] = 0
        z[1:] = a[:-1]
        return (z - int(a[-1]) * self.char_tail) % MOD

    def power(self, exponent):
        assert exponent >= 0
        while len(self.powers) < exponent.bit_length():
            self.powers.append(self.mul(self.powers[-1], self.powers[-1]))
        value = self.one.copy()
        bit = 0
        while exponent:
            if exponent & 1:
                value = self.mul(value, self.powers[bit])
            bit += 1
            exponent >>= 1
        return value

    def trace(self, t):
        # tr(C^t)=1+2^t+2*T_L(t); return T_L(t) modulo 8.
        value = int(np.dot(self.power(t), self.sums)) % MOD
        numerator = (value - (1 + pow(2, t, MOD))) % MOD
        assert numerator % 2 == 0
        return numerator // 2

    def period(self, period):
        # d consecutive zero differences imply all later differences by CH.
        z = (self.power(START + period) - self.power(START)) % MOD
        for j in range(self.d):
            if int(np.dot(z, self.sums)) % MOD:
                return False, j
            z = self.times_x(z)
        return True, self.d


def main():
    start = time.time()
    r, c, m = R, C, (R - 1) // 2
    qs = (3, 29, 67, 2551, 8539)
    assert m == 3**2 * 29 * 67 * 2551 * 8539
    assert all(q > 1 and all(q % d for d in range(2, isqrt(q) + 1)) for q in qs)
    assert r % 4 == 3 and all(r % d for d in range(2, isqrt(r) + 1))
    assert c % 2 and all(c % d for d in range(2, isqrt(c) + 1)) and c < r
    assert LEVEL % 8 in (3, 5) and all(LEVEL % d for d in range(2, isqrt(LEVEL) + 1))
    assert pow(G, r - 1, r) == 1
    assert all(pow(G, (r - 1) // q, r) != 1 for q in (2,) + qs)

    J = Jump16()
    period = None
    for extra_twos in range(9):
        candidate = P * (1 << extra_twos)
        ok, checked = J.period(candidate)
        print("mod-16 period candidate", candidate, ok, checked, flush=True)
        if ok:
            period = candidate
            break
    assert period is not None, "no tested power-of-two multiple gives a mod-16 period"

    chi = int(pow((-7) % LEVEL, (LEVEL - 1) // 2, LEVEL) == 1)
    T1 = J.trace(1)

    def U_mod4(y):
        a = (y * pow(c, -1, r)) % r
        t = c * a
        if t % 2 == 0:
            t += c * r
        if t < 13:
            t += period
        assert t >= 13 and t % 2 == 1 and t % c == 0 and t % r == y
        # For odd t>=13, 2^t vanishes modulo 8 in the Deuring count formula.
        numerator = (-2 + T1 - J.trace(t) + 2 * chi) % 8
        assert numerator % 2 == 0
        return numerator // 2

    # Primitive sign projection: (1-X^m) product_{q|m}(1-X^(2m/q)).
    # Its reduction modulo 2 is the already established nonzero Phi_m^2
    # component; the coefficient at y=3 is odd (the 29-of-64 certificate).
    shifts = [m] + [2 * m // q for q in qs]
    multipliers = [
        pow(G, -sum(k * b for k, b in zip(shifts, bits)), r)
        for bits in product((0, 1), repeat=len(shifts))
    ]
    assert len(set(multipliers)) == 64
    coefficient = sum(U_mod4(3 * a % r) for a in multipliers) % 4
    assert coefficient % 2 == 1, ("primitive projection lost its odd coefficient", coefficient)

    # Two distinct p=-1 factors multiply to 2(1-X^m) modulo 4.
    # The odd primitive coefficient therefore becomes exactly 2 mod 4.
    two_sign_coefficient = (2 * coefficient) % 4
    assert two_sign_coefficient == 2
    print(
        "PASS: exact mod-16 trace recurrence; U mod 4 has odd primitive "
        "projection coefficient", coefficient, "; two -1 factors give",
        two_sign_coefficient, "mod 4; period", period,
        "seconds", round(time.time() - start, 2), flush=True
    )


if __name__ == "__main__":
    main()
