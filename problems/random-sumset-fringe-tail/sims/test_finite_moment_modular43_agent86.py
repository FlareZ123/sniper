"""Independent regressions for the composite-modulus finite-moment algorithm."""
from fractions import Fraction
from math import gcd
from pathlib import Path
import random
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import finite_moment_modular43 as fm


def check_triangle():
    # Exhaust every pair of residues for several non-fields, including
    # zero divisors and nilpotent-looking inputs, against literal integer sums.
    for mod in (4, 6, 8, 9, 10, 12, 16, 25):
        def q(x):
            return fm.Q(x % mod, 0, 0, mod)
        for U in range(mod):
            for V in range(mod):
                for k in (1, 2, 3, 5):
                    for bound in range(-2, 22):
                        expected = 0
                        if bound >= 0:
                            for i in range(bound // (k + 1) + 1):
                                for j in range((bound - (k + 1) * i) // k + 1):
                                    expected += pow(U, i, mod) * pow(V, j, mod)
                        assert fm.triangle(q(U), q(V), k, bound) == expected % mod


def check_geometric():
    for mod in (4, 8, 9, 12, 25, 49):
        def q(x):
            return fm.Q(x % mod, 0, 0, mod)
        for base in range(mod):
            for n in range(41):
                power, total = fm.power_geom(q(base), n)
                assert power == pow(base, n, mod)
                assert total == sum(pow(base, j, mod) for j in range(n)) % mod


def check_exact_moments():
    cases = [(1, 1), (1, 2), (2, 1), (2, 3), (3, 7), (4, 9), (7, 5)]
    for A, B in cases:
        for N in range(0, 25):
            numerator = fm.integer_reference(N, A, B)
            expected = Fraction(numerator, (A + B) ** (N + 1))
            assert fm.exact(N, A, B) == expected
            if N <= 9:
                assert numerator == fm.brute(N, A, B)
            # Exercise the split boundary and the no-high-block regime.
            if N in (0, 1, 2, 3, 7, 15, 23):
                for K in (2, 3, 5, N + 2):
                    assert fm.exact(N, A, B, K) == expected


def check_composite_moduli():
    # The moduli are deliberately composite; no prime-field assumptions.
    for A, B in ((1, 2), (2, 3), (3, 7), (4, 9)):
        for N in range(0, 19):
            M = N + 1
            mod = 101**2 * 103
            assert gcd(mod, fm.forbidden(A, B) * fm.factorial(M + 2)) == 1
            expected = fm.integer_reference(N, A, B) % mod
            for K in (2, 3, max(2, M)):
                assert fm.scaled_mod_moment(N, A, B, mod, K) == expected
    # Here lambda*rho = -2/9 is congruent to 1 modulo 11. Thus
    # 1-lambda*rho is a nonunit modulo 11^2; geometric sums must avoid it.
    assert fm.scaled_mod_moment(7, 1, 2, 11**2, 2) == fm.integer_reference(7, 1, 2) % 121


def check_modulus_reconstruction():
    for N, A, B in ((0, 1, 1), (1, 1, 2), (8, 2, 3), (17, 4, 9), (31, 7, 5)):
        M = N + 1
        mod = fm.safe_modulus(N, A, B)
        bound = M * M * (A + B) ** M
        assert mod > bound
        assert gcd(mod, fm.forbidden(A, B) * fm.factorial(M + 2)) == 1
        x = fm.scaled_mod_moment(N, A, B, mod)
        assert 0 <= x < mod
        assert x == fm.integer_reference(N, A, B)


def main():
    fm.regression()
    check_triangle()
    check_geometric()
    check_exact_moments()
    check_composite_moduli()
    check_modulus_reconstruction()
    print("PASS: independent exhaustive triangle, geometric, exact-moment, "
          "composite-ring, and unique-reconstruction regressions")


if __name__ == "__main__":
    main()
