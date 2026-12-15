#!/usr/bin/env python3
"""Exact rational regression for the m<=3 cross-label aggregate theorem."""
from fractions import Fraction


def add(a, b):
    out = [Fraction(0)] * max(len(a), len(b))
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] += x
    return trim(out)


def scale(a, c):
    return trim([Fraction(c) * x for x in a])


def mul(a, b):
    out = [Fraction(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i+j] += x*y
    return trim(out)


def trim(a):
    while len(a) > 1 and a[-1] == 0: a.pop()
    return a


def binom_poly(n):
    p = [Fraction(1)]
    for i in range(1, n+1):
        p = mul(p, [Fraction(1), Fraction(1, i)])
    return p


def coeffwise_ge(a, b):
    n = max(len(a), len(b))
    return all((a[i] if i < len(a) else 0) >=
               (b[i] if i < len(b) else 0) for i in range(n))


def main():
    two_row_cases = 0
    for a in range(0, 31):
        for b in range(0, 31):
            A = a+b
            pa, pb, pA = binom_poly(a), binom_poly(b), binom_poly(A)
            product = mul(pa, pb)
            assert coeffwise_ge(product, pA), (a,b,"binomial product")
            assert 2*(a+1)*(b+1) <= (A+1)*(A+2), (a,b,"scalar")
            A0 = scale(pA, Fraction(1, (A+1)*(A+2)))
            A1 = scale(product, Fraction(1, (a+1)*(b+1)))
            assert coeffwise_ge(A1, scale(A0, 2)), (a,b,"twofold reserve")
            for B in (1, 2, 3, 7, 17, A+1 if A+1 else 1):
                c = Fraction(B+1, B)
                z1 = add(A1, scale(A0, -c))
                assert all(x >= 0 for x in z1), (a,b,B,"finite-conductor z coefficient",z1)
                two_row_cases += 1

    three_row_cases = 0
    for a in range(0, 16):
        for b in range(0, 16):
            for c in range(0, 16):
                A = a+b+c
                Q = binom_poly(A)
                T0 = scale(Q, Fraction(1, (A+1)*(A+2)*(A+3)))
                T1 = scale(mul(binom_poly(a), binom_poly(b+c)),
                           Fraction(1, (a+1)*(b+c+1)*(b+c+2)))
                T2 = scale(mul(binom_poly(a+b), binom_poly(c)),
                           Fraction(1, (a+b+1)*(a+b+2)*(c+1)))
                T3 = scale(mul(mul(binom_poly(a), binom_poly(b)), binom_poly(c)),
                           Fraction(1, (a+1)*(b+1)*(c+1)))
                assert coeffwise_ge(T1, scale(T0, 3)), (a,b,c,"T1 reserve")
                assert coeffwise_ge(T2, scale(T0, 3)), (a,b,c,"T2 reserve")
                Tsum = add(T1, T2)
                for B in (2, 3, 7, 17, A+2):
                    t = Fraction(1, B)
                    c1, c2 = 1+t, 1+2*t
                    z1 = add(Tsum, scale(T0, -(2*c1+c2)))
                    z2 = add(add(scale(T0, c1*c2), scale(Tsum, -c1)), T3)
                    assert all(x >= 0 for x in z1), (a,b,c,B,"z coefficient",z1)
                    assert all(x >= 0 for x in z2), (a,b,c,B,"z^2 coefficient",z2)
                    three_row_cases += 1
    print(f"PASS: {two_row_cases} exact two-row (a,b,B) cases and {three_row_cases} exact three-row (a,b,c,B) cases")


if __name__ == "__main__":
    main()
