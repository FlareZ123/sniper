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


def decimal_spectrum_tv(t, k, extra=120):
    p0 = (-Decimal(2)).exp()
    probs = [Decimal(x.numerator) / Decimal(x.denominator) for x in t]
    poisson = [p0 * (Decimal(2) ** h) / Decimal(factorial(h))
               for h in range(k + extra)]
    l1 = sum(abs(probs[h] - poisson[h]) for h in range(k + 1))
    l1 += sum(poisson[k + 1:])
    return l1 / Decimal(2)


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
            A = Fraction(j * (j + 1), 2)
            B = Fraction(j * (j + 1) * (j * j + j + 2), 8)
            second_order_error = abs(product_value - (1 - A / k + B / (k * k)))
            assert k * k * second_order_error <= 3 * (j + 1) ** 6, (k, j)
        for j in range(k + 1, k + 6):
            A = Fraction(j * (j + 1), 2)
            B = Fraction(j * (j + 1) * (j * j + j + 2), 8)
            second_order_error = abs(1 - A / k + B / (k * k))
            assert k * k * second_order_error <= 3 * (j + 1) ** 6, (k, j)
        for r in range(1, k + 1):
            tail_from_spectrum = sum(t[r:], Fraction(0))
            tail_from_inversion = sum(((-1) ** (j - r) * comb(j - 1, r - 1) * a[j]
                                       for j in range(r, k + 1)), Fraction(0))
            assert tail_from_spectrum == tail_from_inversion, (k, r)

    getcontext().prec = 70
    e4 = Decimal(4).exp()
    for k in range(3, 101):
        _, t = spectrum(k)
        tv = decimal_spectrum_tv(t, k)
        tail = (Decimal(4) ** (k + 1) / Decimal(factorial(k + 1))
                * Decimal(k + 2) / Decimal(k - 2))
        bound = Decimal(6) * e4 / Decimal(k + 1) + tail / Decimal(2)
        assert tv <= bound + Decimal("1e-60"), (k, tv, bound)

    # Two-term coefficient, total-variation, and separated-tail asymptotics.
    for k, coefficient_tolerance, tv_tolerance in (
            (100, Decimal("0.015"), Decimal("0.010")),
            (200, Decimal("0.008"), Decimal("0.005")),
            (400, Decimal("0.004"), Decimal("0.003"))):
        _, t = spectrum(k)
        p0 = (-Decimal(2)).exp()

        def poisson(h):
            if h < 0:
                return Decimal(0)
            return p0 * Decimal(2) ** h / Decimal(factorial(h))

        for h in range(16):
            th = Decimal(t[h].numerator) / Decimal(t[h].denominator)
            ph = poisson(h)
            first = -ph * Decimal(h * (h - 3)) / Decimal(2)
            second = Decimal(2) * (poisson(h - 4) - Decimal(2) * poisson(h - 2)
                                   + poisson(h - 1))
            error = abs(Decimal(k) ** 2 * (th - ph - first / Decimal(k)) - second)
            assert error < coefficient_tolerance, (k, h, error)

        tv = decimal_spectrum_tv(t, k)
        first_tv = Decimal(4) * p0
        second_tv = Decimal(2) * p0
        scaled_error = abs(Decimal(k) ** 2 * (tv - first_tv / Decimal(k)) - second_tv)
        assert scaled_error < tv_tolerance, (k, scaled_error)

        for r in range(11):
            tau = sum((Decimal(x.numerator) / Decimal(x.denominator) for x in t[r:]),
                      Decimal(0))
            poisson_tail = sum((poisson(h) for h in range(r, k + 120)), Decimal(0))
            first_tail = -Decimal(2) * poisson(r - 2)
            second_tail = Decimal(2) * (poisson(r - 4) + poisson(r - 3) - poisson(r - 2))
            tail_error = abs(Decimal(k) ** 2 *
                             (tau - poisson_tail - first_tail / Decimal(k)) - second_tail)
            tail_tolerance = (Decimal("0.016") if k == 100 else
                              Decimal("0.008") if k == 200 else Decimal("0.004"))
            assert tail_error < tail_tolerance, (k, r, tail_error)

    print("PASS: composition identity k<=12; exact spectra, first/second product bounds, and tail inversion k<=100; TV bound k=3..100; two-term coefficient, TV, and separated-tail asymptotics k=100,200,400")


if __name__ == "__main__":
    verify()
