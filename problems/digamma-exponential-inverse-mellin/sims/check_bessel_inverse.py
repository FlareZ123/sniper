"""Numerical diagnostic for the proved Bessel-series inverse, not a proof.

Compares the explicit series to mpmath's de Hoog numerical Laplace inversion.
Also reports the analytic truncation bound (roundoff is not included in it).
Run with Python and mpmath; no network or data files required.
"""

import mpmath as mp

mp.mp.dps = 60


def bessel_inverse(p, t, nmax=360, jmax=70):
    p, t = mp.mpf(p), mp.mpf(t)
    bessels = [
        (p / t) ** (mp.mpf(j + 1) / 2)
        * mp.besseli(j + 1, 2 * mp.sqrt(p * t))
        for j in range(jmax + 1)
    ]
    zetas = [mp.mpf(0)] + [(-1) ** (k + 1) * mp.zeta(k + 1) for k in range(1, jmax + 1)]
    harmonic = mp.mpf(0)
    powers = [mp.mpf(0)] * (jmax + 1)
    result = mp.mpf(0)
    for n in range(nmax + 1):
        if n:
            inv = mp.mpf(1) / n
            harmonic += inv
            power = inv
            for k in range(1, jmax + 1):
                power *= inv
                powers[k] += power
        coeff = [mp.mpf(1)]
        for j in range(1, jmax + 1):
            coeff.append(-p / j * mp.fsum(
                k * (powers[k] + zetas[k]) * coeff[j - k]
                for k in range(1, j + 1)
            ))
        result += mp.exp(-p * harmonic - n * t) * mp.fsum(
            coeff[j] * bessels[j] for j in range(jmax + 1)
        )
    result *= mp.exp(p * mp.euler)
    x = mp.exp(-t)
    outer = mp.expm1(2 * p) / 2 * x ** (nmax + 1) / (nmax + 2) ** p
    inner = p * (2 * p) ** (jmax + 1) / mp.factorial(jmax + 2) / (1 - 2 * p / (jmax + 3))
    bound = mp.exp(p * mp.euler + mp.pi ** 2 * p / 3 + 2 * mp.sqrt(p * t)) / (1 - x) * (outer + inner)
    return result, bound


def main():
    cases = [(mp.mpf(1) / 2, mp.mpf(1) / 5), (1, 1), (3, 4)]
    for p, t in cases:
        nmax = 360 if t < 1 else 90
        value, trunc_bound = bessel_inverse(p, t, nmax=nmax)
        numerical_inverse = mp.invertlaplace(lambda s: mp.exp(-p * mp.digamma(s)), t, method="dehoog")
        error = abs(value - numerical_inverse)
        print("p=", mp.nstr(p, 8), "t=", mp.nstr(t, 8))
        print("  Bessel series:", mp.nstr(value, 40))
        print("  de Hoog:      ", mp.nstr(numerical_inverse, 40))
        print("  discrepancy:  ", mp.nstr(error, 8))
        print("  truncation bound:", mp.nstr(trunc_bound, 8))
        assert error < max(10 * trunc_bound, mp.mpf("1e-45"))
    print("PASS: diagnostic agreements; the manuscript supplies the proof.")


if __name__ == "__main__":
    main()
