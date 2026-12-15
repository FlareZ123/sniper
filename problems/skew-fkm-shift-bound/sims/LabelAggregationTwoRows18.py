#!/usr/bin/env python3
"""Exact rational regression for the low-row cross-label aggregate theorem."""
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
    cases = 0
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
                cases += 1

    three_cases = 0
    for a in range(0, 101):
        for B in range(2, 31):
            t = Fraction(1, B)
            c1, c2 = 1+t, 1+2*t
            U = (a+3)*(a+2)
            for T in (Fraction((a+3)*(a+4), 2), 2*(a+3)):
                z1 = -2*c1-c2+T
                z2 = c1*c2-c1*T+U
                assert z1 >= 0 and z2 >= 0, (a,B,T,z1,z2)
                three_cases += 1
    print(f"PASS: {cases} exact two-row (a,b,B) cases and {three_cases} exact three-row cases")


if __name__ == "__main__":
    main()
