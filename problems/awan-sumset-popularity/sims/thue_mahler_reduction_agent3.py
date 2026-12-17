"""Finite exact regressions for the binary-form-plus-linear reduction.

These tests check the elementary divisibility reduction only. They do not
attempt to verify Evertse's global Thue–Mahler theorem.
"""
import math
import unittest


def F(x, y):
    # X^3 - 2 Y^3 is irreducible over Q by the rational-root test.
    return x**3 - 2*y**3


def prime_divisors(n):
    n = abs(n)
    out = set()
    p = 2
    while p*p <= n:
        if n % p == 0:
            out.add(p)
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        out.add(n)
    return out


def check_reduction(x, y, c):
    assert F(x, y) + c*y == 0
    if x == 0 and y == 0:
        raise ValueError("origin is handled separately")
    g = math.gcd(abs(x), abs(y))
    u, v = x//g, y//g
    assert math.gcd(abs(u), abs(v)) == 1
    assert v != 0
    G = g*g
    assert G % abs(v) == 0
    assert (c*v) % G == 0
    d = math.gcd(G, abs(c))
    scale = G//d
    assert v % scale == 0
    t = v//scale
    assert t != 0 and d % abs(t) == 0  # A=F(1,0)=1, so t | A*d.
    assert F(u, v) == -(c//d)*t
    assert F(u, v) != 0
    assert prime_divisors(F(u, v)).issubset(prime_divisors(c))
    assert G*F(u, v) == -c*v
    return g, u, v, d, t


class ReductionTests(unittest.TestCase):
    def test_constructed_nonzero_solutions(self):
        tested = 0
        for x in range(-8, 9):
            if x == 0:
                ys = range(-5, 6)
            else:
                n = abs(x)**3
                divisors = [d for d in range(1, n+1) if n % d == 0]
                ys = sorted({s*d for d in divisors for s in (-1, 1)})
            for y in ys:
                if y == 0:
                    continue
                numerator = -F(x, y)
                if numerator % y:
                    continue
                c = numerator//y
                if c == 0:
                    continue
                check_reduction(x, y, c)
                tested += 1
        self.assertGreater(tested, 100)

    def test_unimodular_normalization(self):
        for a in range(-12, 13):
            for b in range(-12, 13):
                if math.gcd(abs(a), abs(b)) != 1 or (a == 0 and b == 0):
                    continue
                found = None
                for x in range(-30, 31):
                    for y in range(-30, 31):
                        if a*x + b*y == 1:
                            found = (x, y)
                            break
                    if found:
                        break
                self.assertIsNotNone(found)
                x, y = found
                ux, uy = b, -a
                self.assertEqual(ux*y - x*uy, 1)
                self.assertEqual(a*ux + b*uy, 0)
                self.assertEqual(a*x + b*y, 1)

    def test_only_origin_has_y_zero(self):
        for x in range(-20, 21):
            if F(x, 0) == 0:
                self.assertEqual(x, 0)


if __name__ == "__main__":
    unittest.main(verbosity=2)
