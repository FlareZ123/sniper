from decimal import Decimal, getcontext
from fractions import Fraction
from math import comb, factorial


def a_closed(k, j):
    if j > k:
        return Fraction(0)
    value = Fraction(2**j, factorial(j))
    for i in range(j):
        value *= Fraction(k - j + 1 + 2 * i, k + 1 + i)
    return value


def a_compositions(k, j):
    if j > k:
        return Fraction(0)
    gaps = k - j + 1
    total = 0

    def visit(left, parts, weight):
        nonlocal total
        if parts == 1:
            total += weight * comb(2 * left, left)
            return
        for x in range(left + 1):
            visit(left - x, parts - 1, weight * comb(2 * x, x))

    visit(j, gaps, 1)
    return Fraction(factorial(k) * total, factorial(k + j))


def spectrum(k):
    a = [a_closed(k, j) for j in range(k + 1)]
    t = []
    for h in range(k + 1):
        t.append(sum(((-1) ** (j - h) * comb(j, h) * a[j]
                      for j in range(h, k + 1)), Fraction(0)))
    return a, t


def verify():
    for k in range(1, 13):
        for j in range(k + 1):
            assert a_closed(k, j) == a_compositions(k, j), (k, j)

    for k in range(1, 101):
        a, t = spectrum(k)
        assert all(x >= 0 for x in t), k
        assert sum(t, Fraction(0)) == 1, k
        for j in range(k + 1):
            product_value = Fraction(1)
            for i in range(j):
                product_value *= Fraction(k - j + 1 + 2 * i, k + 1 + i)
            assert 1 - product_value <= Fraction(j * (j + 1), 2 * (k + 1))

    getcontext().prec = 70
    e4 = Decimal(4).exp()
    for k in range(3, 101):
        _, t = spectrum(k)
        probs = [Decimal(x.numerator) / Decimal(x.denominator) for x in t]
        poisson = [(-Decimal(2)).exp() * (Decimal(2) ** h) / Decimal(factorial(h))
                   for h in range(k + 120)]
        l1 = sum(abs(probs[h] - poisson[h]) for h in range(k + 1))
        l1 += sum(poisson[k + 1:])
        tail = (Decimal(4) ** (k + 1) / Decimal(factorial(k + 1))
                * Decimal(k + 2) / Decimal(k - 2))
        bound = Decimal(12) * e4 / Decimal(k + 1) + tail
        assert l1 <= bound + Decimal("1e-60"), (k, l1, bound)

    print("PASS: composition identity k<=12; exact spectra k<=100; TV bound k=3..100")


if __name__ == "__main__":
    verify()
