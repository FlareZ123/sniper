"""Exact rational certificates for the three forbidden-curve rectangles."""
from fractions import Fraction as F

def power_bounds(x, n, d, bits=80):
    """For positive rational x and positive integers n,d, enclose x**(n/d)."""
    z = x**n
    Q = 1 << bits
    lo, hi = 0, Q * max(2, 1 + int(x)**n)
    assert hi**d * z.denominator > Q**d * z.numerator
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m**d * z.denominator <= Q**d * z.numerator:
            lo = m
        else:
            hi = m
    assert lo**d * z.denominator <= Q**d * z.numerator
    assert hi**d * z.denominator > Q**d * z.numerator
    return F(lo,Q), F(hi,Q)

def main():
    for a,b,z in [(F(9,8),F(2),F(1,3)),
                  (F(5,4),F(5,2),F(3,7)),
                  (F(13,10),F(27,10),F(7,15))]:
        _, u = power_bounds(z,b.numerator,b.denominator)
        _, v = power_bounds(2-z,a.numerator,a.denominator)
        gap = 2*(1-u)-v
        assert gap > 0
        print(a,b,z,"exact residual lower bound",gap)
    assert 2**32 > 3**7*5**9
    assert 2**27 > 3**17
    print("PASS")
if __name__ == "__main__":
    main()
