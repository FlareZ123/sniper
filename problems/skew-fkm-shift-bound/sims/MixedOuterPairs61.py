#!/usr/bin/env python3
"""Exact certificates closing the mixed-density equal-four-row family.

Run with the inspected DenseOuterPairs61/DenseFourComplete61/DenseFour61
sources in the same directory. All proof decisions use integers/Fraction.
"""
from fractions import Fraction as F
from math import comb, factorial
from DenseOuterPairs61 import small, quotient


def scalar_checks():
    A = 98
    p = 24
    raw = [1]
    for i in range(1, p+1):
        nxt = [0]*(len(raw)+1)
        for j, a in enumerate(raw):
            nxt[j] += a*(A-i)
            nxt[j+1] += a*i
        raw = nxt
    fac = factorial(p)
    h = F(6**p*fac, raw[0])
    assert A*h < F(1, 50)
    assert all(F(29, 100*A)*raw[j-1] >= comb(p, j)*6**(p-j)*fac
               for j in range(1, p+1))
    assert F(99, 98)*F(40, 158)+F(101, 98)**3*F(40, 99)**4 < F(29, 100)
    assert 1-F(99, 98)*F(4, 9) > F(11, 20)
    assert F(58, 41) > F(7, 5)
    assert F(77, 100)-F(29, 100)*F(1, 50) > F(3, 4)
    assert 3*(F(1, 27)+F(8, 125)) > F(40, 158)
    t = F(40, 41)*(1-F(99, 98)*F(4, 9))
    c = F(149, 49)*F(6400, 6399)
    # Monotonicity of the one-variable residual, on [0,1/2].
    assert F(3, 2)**3/F(5, 2)**4 == F(216, 2500)
    assert 3*c*F(216, 2500) < 2*t
    assert t*F(4, 9)+F(1, 4)-c*F(16, 125)-F(29, 100)**2 > F(1, 100)
    # The non-pair quadratic kernel is now positive without a root comparison.
    assert F(40, 202) > F(1, 6)
    assert F(5, 2)*(1+F(7, 6)**3) > 6
    assert 98 >= 18
    assert F(1, 4)*F(4, 9)/F(41, 40) > F(1, 10)
    # e <= sum_{n<=4} 1/n! + 1/100 < 11/4.
    assert sum(F(1, factorial(n)) for n in range(5))+F(1, 100) < F(11, 4)
    # 16384/(5929 sqrt(7)) >26/25, checked without irrational arithmetic.
    assert (16384*25)**2 > 7*(5929*26)**2
    assert 26**2000 >= 3500*25**2000*2000**4*8001**3
    assert F(2001, 2000)**7 < F(26, 25)


def mass(m, x, z):
    A = 4*m-x-z-2
    d = 3*m-x-z+2
    n0 = factorial(4*m)//factorial(m)**4
    mu = factorial(m-1)**3//(factorial(x-1)*factorial(z-1))
    return n0*mu >= 100*d*(A-1)*A**(d-1)


def small_remainder():
    checked = 0
    for m in range(3, 40):
        for x in range(1, (m-1)//2+1):
            for z in range(m//2+1, m+1):
                assert small(m, x, z), (m, x, z)
                checked += 1
    assert checked == 4940
    return checked


def medium_remainder():
    fs = [factorial(i) for i in range(401)]
    certified = direct = 0
    for m in range(40, 100):
        numerator = fs[4*m]//fs[m]**4*fs[m-1]**3
        # A and d depend only on x+z; cache these large powers.
        den = {s: 100*(3*m-s+2)*(4*m-s-3)*(4*m-s-2)**(3*m-s+1)
               for s in range((m+1)//2+1, m+m//2+1)}
        for x in range(1, (m-1)//2+1):
            for z in range(m//2+1, m+1):
                if numerator >= den[x+z]*fs[x-1]*fs[z-1]:
                    certified += 1
                else:
                    assert small(m, x, z), (m, x, z)
                    direct += 1
    assert (certified, direct) == (75757, 153)
    return certified, direct


def large_remainder():
    # For fixed m, the conductor ratio decreases when either overlap
    # decreases: mu gains at most m whereas the new denominator gains
    # more than A>m, and d(A-1) increases. This corner controls the square.
    for m in range(100, 2000):
        assert mass(m, 1, (m+1)//2), m
    return 1900


def endpoint_diagnostics():
    cases = coordinates = 0
    for m in (40, 41, 60, 101):
        for x in sorted({1, max(1, m//4), (m-1)//2}):
            for z in sorted({m//2+1, (3*m+3)//4, m}):
                A = 4*m-x-z-2
                f = quotient(m, x, z, A, -1, 1)
                n0 = factorial(4*m)//factorial(m)**4
                mu = factorial(m-1)**3//(factorial(x-1)*factorial(z-1))
                assert all(100*c >= n0*mu*A for c in f[:-1])
                assert f[-1] >= 0
                cases += 1
                coordinates += len(f)
    return cases, coordinates


if __name__ == '__main__':
    scalar_checks()
    print('PASS 24 root comparisons, all correlated scalar margins, exact mass-tail base/ratio', flush=True)
    small_n = small_remainder()
    print('PASS small mixed carries', small_n, flush=True)
    medium_n, direct_n = medium_remainder()
    print('PASS intermediate conductor comparisons', medium_n, 'additional carries', direct_n, flush=True)
    print('PASS worst-parameter mass cases', large_remainder(), flush=True)
    cases, coordinates = endpoint_diagnostics()
    print('PASS analytic-region diagnostics', cases, 'shapes;', coordinates, 'endpoint coordinates', flush=True)
    print('PASS independent literal determinant evaluations', 2*(small_n+direct_n), flush=True)
