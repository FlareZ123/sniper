#!/usr/bin/env python3
"""Exact replay of a Pell-parametrized integral four-block distance family."""


def poly_mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] += a * b
    return out


def family_member(x, y):
    assert y*y - 3*x*x == 6
    assert x > 0 and y > 0 and x % 2 == y % 2 == 1
    b = x * (2*x + y)
    d_num = x * (x + y) - 4
    r_num = 5*x*x + 3*x*y + 4
    assert d_num % 2 == r_num % 2 == 0
    d, r = d_num // 2, r_num // 2
    s, q = x + 1, x - 1
    assert b > 0 and d > 0 and r > 0 and q > 0 and s > 0

    # For a=c=1, P(t)=t(t+s)(t-q)(t-r).
    quotient_poly = [0, d*(b+1), -3*(b+1), -(b+d+2), 1]
    factored_poly = [0, 1]
    for factor in ([s, 1], [-q, 1], [-r, 1]):
        factored_poly = poly_mul(factored_poly, factor)
    assert quotient_poly == factored_poly

    # D+I has quotient roots 0,-s,q,r and local zero multiplicity b+d-2.
    # Subtracting one gives the full ordinary-distance spectrum.
    exceptional = (r-1, q-1, -s-1)
    minus_one_mult = b+d-1
    order = b+d+2
    assert len(exceptional) + minus_one_mult == order
    assert sum(exceptional) - minus_one_mult == 0
    assert all(isinstance(value, int) for value in exceptional)

    # The adjacency quotient's remaining cubic cannot have all-integer roots.
    A, B = b+d-1, b+2*d
    def F(z):
        return z**3 + z*z*A - z*B - b*d
    assert F(x) == -2*x*(x*x+x+x*y-y-2) < 0
    assert F(x+1) == 3*x**3 + (x*x)//2 + x*x*y + (3*x*y)//2 + x + 2 > 0
    for z in range(1, 20):
        assert F(z+1)-F(z) >= 4+2*b+d > 0
    return b, d, r, order, exceptional, minus_one_mult


def main():
    x, y = 5, 9
    for n in range(8):
        b, d, r, order, exceptional, minus_one_mult = family_member(x, y)
        print(f"n={n}: x={x}, y={y}, b={b}, d={d}, r={r}, order={order}, "
              f"exceptional_D_eigenvalues={exceptional}, -1_mult={minus_one_mult}")
        x_next, y_next = 2*x + y, 3*x + 2*y
        assert y_next*y_next - 3*x_next*x_next == y*y - 3*x*x == 6
        assert x_next > x and x_next % 2 == y_next % 2 == 1
        x, y = x_next, y_next
    print("PASS: eight distinct Pell family members have exact integral distance spectra")


if __name__ == "__main__":
    main()
