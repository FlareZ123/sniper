"""Independent regressions for the composite-modulus finite-moment algorithm."""
from fractions import Fraction
from math import gcd
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import finite_moment_modular43 as fm


def direct_fraction_moment(N, A, B):
    """O(N^2) rational reference from the pair graph, no modular arithmetic."""
    M = N + 1
    S = A + B
    p, q = Fraction(A, S), Fraction(B, S)
    a = [Fraction(1), Fraction(1)]
    for j in range(2, 2 * M + 3):
        a.append(q * a[-1] + p * q * a[-2])
    t = 1 - p * p
    mean = q * sum((t**j for j in range(N // 2 + 1)), Fraction(0))
    mean += t * sum((t**j for j in range((N + 1) // 2)), Fraction(0))
    pair_sum = Fraction(0)
    for s in range(M):
        for n in range(s):
            d = s - n
            k, x = divmod(s + 1, d)
            y = d - x
            pair = (a[2*k+2]**(x//2) * (q*a[k])**(x%2)
                    * a[2*k]**(y//2) * (q*a[k-1])**(y%2))
            pair_sum += pair
    return mean + 2 * pair_sum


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
        for N in range(0, 29):
            expected = direct_fraction_moment(N, A, B)
            assert fm.exact(N, A, B) == expected
            if N <= 9:
                assert expected == Fraction(fm.brute(N, A, B), (A+B)**(N+1))
            # Exhaust every split for short cutoffs, including K>M.
            if N <= 12:
                for K in range(2, N + 4):
                    assert fm.exact(N, A, B, K) == expected
            # Exercise the split boundary and the no-high-block regime.
            if N in (0, 1, 2, 3, 7, 15, 23, 27):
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
    print("PASS: independent rational pair reference, exhaustive triangle, "
          "geometric, exact-moment, composite-ring, and unique-reconstruction checks")


if __name__ == "__main__":
    main()
