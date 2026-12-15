#!/usr/bin/env python3
"""Exact rational regression for the stationary-singleton height inequality."""
from fractions import Fraction as F

def check(m, a):
    assert 0 < m < a < 1
    q = 2*m*m*(a-m)/(1-m*m)
    gap = 8*a**3 - 27*q*(1-a*a)
    # Strictness comes from (1-a^2)/(1-m^2) < 1; the remaining
    # cubic bound is equivalent to (2a-3m)^2(a+3m) >= 0.
    assert gap > 0, (m, a, q, gap)
    assert 4*a**3 - 27*m*m*(a-m) == (2*a-3*m)**2*(a+3*m)
    assert q*(1-a*a) < 2*m*m*(a-m)
    assert 2*m*m*(a-m) <= 8*a**3/F(27)

def main():
    count = 0
    for den_m in range(2, 25):
        for num_m in range(1, den_m):
            m = F(num_m, den_m)
            for den_a in range(2, 25):
                for num_a in range(1, den_a):
                    a = F(num_a, den_a)
                    if m < a:
                        check(m, a)
                        count += 1
    # Equality in the cubic bound is included (m=2a/3); the final
    # inequality remains strict because a>m.
    check(F(1, 3), F(1, 2))
    print(f"PASS: {count} exact rational stationary pairs plus equality-bound case")

if __name__ == "__main__":
    main()
