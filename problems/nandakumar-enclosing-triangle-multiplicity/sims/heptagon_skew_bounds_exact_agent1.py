#!/usr/bin/env python3
"""Independent exact-rational regressions for the central heptagon skew bounds."""
from fractions import Fraction as F


def f(x):
    return x * (3 - x) / (1 + x)


def q(x):
    return 4 * x**3 / (1 + x)**2


def common(H, J, a):
    Q = H * J
    B = (H - J) ** 2
    C = (1 - a) ** 2 + B
    product_margin = (2 * a + Q) ** 3 - 27 * Q
    chord_margin = (1 - Q - C) ** 3 - 27 * Q * C
    assert product_margin > 0
    assert 1 - Q - C > 0
    assert chord_margin > 0
    return Q, B, C, product_margin, chord_margin


def smaller_height_below(H, J, a, m_lower):
    # f is strictly increasing on (0,1); f(m_lower)<a implies m_s>m_lower.
    assert 0 < m_lower < 1 and f(m_lower) < a
    S2_lower = 4 * m_lower**3 / (1 + m_lower) ** 2
    assert min(H, J) ** 2 < S2_lower
    return S2_lower - min(H, J) ** 2


def lower_secant_witness():
    H, J, a = F(1, 4), F(23, 100), F(3, 5)
    Q, B, C, _, _ = common(H, J, a)
    x = F(29, 100)
    assert F(27, 512) < Q < F(3, 8)
    assert Q < q(x)
    Pi = 4 * Q**2 + (a**2 + 18 * a - 27) * Q + 4 * a**3
    assert Pi == -F(1343, 40000) < 0
    a0_upper = f(x)
    M = (2 * a0_upper + 18) * Q + 12 * a0_upper**2
    lower = (F(3, 8) - Q) * (-Pi) / M
    assert lower == F(315367289, 164455066400)
    assert lower - B == F(6239631561, 4111376660000) > 0
    assert common(H, J, a)[3] == F(27903527, 64000000)
    assert common(H, J, a)[4] == F(229374248661, 1000000000000)
    assert smaller_height_below(H, J, a, F(7, 25)) == F(111, 160000)
    print("PASS lower-secant exact witness")


def upper_secant_fixed_witness():
    H, J, a = F(19, 50), F(3, 20), F(151, 250)
    Q, B, C, product_margin, chord_margin = common(H, J, a)
    x = F(29, 100)
    assert Q < q(x) and a < f(x)
    upper = (4 * x / (1 + x) ** 2 - Q) * (f(x) - a)
    assert upper == F(3589543031, 1073344500000)
    assert B - upper == F(53190381019, 1073344500000) > 0
    assert product_margin == F(3882277, 8000000)
    assert chord_margin == F(1117779072085161, 15625000000000000)
    assert smaller_height_below(H, J, a, F(2, 7)) > 0
    print("PASS fixed-threshold upper-secant exact witness")


def upper_secant_adaptive_witness():
    H, J, a = F(3, 10), F(13, 100), F(109, 200)
    Q, B, C, product_margin, chord_margin = common(H, J, a)
    x = F(1, 4)
    assert Q == F(39, 1000) < q(x) == F(1, 25)
    assert f(x) - a == F(1, 200)
    upper = (4 * x / (1 + x) ** 2 - Q) * (f(x) - a)
    assert upper == F(601, 200000)
    assert B - upper == F(5179, 200000) > 0
    assert product_margin == F(386069689, 1000000000)
    assert chord_margin == F(8497112183027, 64000000000000)
    assert smaller_height_below(H, J, a, F(6, 25)) > 0
    print("PASS adaptive-grid lower-Q upper-secant exact witness")



def lower_secant_adaptive_witness():
    H, J, a = F(1, 5), F(9, 50), F(13, 25)
    Q, B, C, product_margin, chord_margin = common(H, J, a)
    x, r = F(6, 25), F(33, 100)
    assert Q == F(9, 250) < F(27, 512)
    assert q(x) == F(864, 24025) < Q
    assert r**3 < Q < r
    assert f(x) - a == F(11, 775)
    lower = (r - Q) * (f(x) - a)
    assert lower == F(1617, 387500)
    assert lower - B == F(731, 193750) > 0
    # The upper-secant grid does not reject this datum.
    xu = F(1, 4)
    upper = (4 * xu / (1 + xu)**2 - Q) * (f(xu) - a)
    assert upper == F(453, 25000) and B < upper
    assert product_margin == F(4277609, 15625000)
    assert chord_margin == F(2653401537, 15625000000)
    assert smaller_height_below(H, J, a, F(231, 1000)) == F(519669, 3788402500)
    print("PASS adaptive-grid lower-Q lower-secant exact witness")


def upper_secant_pi_witness():
    H, J, a = F(1, 4), F(1, 16), F(2, 5)
    Q, B, C, product_margin, chord_margin = common(H, J, a)
    x = F(29, 100)
    Pi = 4 * Q**2 + (a**2 + 18 * a - 27) * Q + 4 * a**3
    deriv = (2 * a + 18) * Q + 12 * a**2
    assert Pi == -F(6387, 128000)
    assert deriv == F(1771, 800)
    assert Q < q(x)
    upper = (4 * x / (1 + x)**2 - Q) * (-Pi) / deriv
    assert upper == F(1545140911, 100595066880)
    assert B - upper == F(1991404409, 100595066880) > 0
    # The coarser x=1/4 upper-grid bound does not reject this datum.
    xu = F(1, 4)
    upper_grid = (4 * xu / (1 + xu)**2 - Q) * (f(xu) - a)
    assert upper_grid == F(2997, 32000) and B < upper_grid
    assert product_margin == F(3955581, 32768000)
    assert chord_margin == F(9924163011, 262144000000)
    assert smaller_height_below(H, J, a, F(1, 7)) == F(9, 1792)
    print("PASS derivative upper-secant exact witness")

if __name__ == "__main__":
    lower_secant_witness()
    upper_secant_fixed_witness()
    upper_secant_adaptive_witness()
    lower_secant_adaptive_witness()
    upper_secant_pi_witness()
