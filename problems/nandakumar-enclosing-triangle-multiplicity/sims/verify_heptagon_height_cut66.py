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

# Exact interval-box example: the existing product expression does not
# reject this box by its natural interval upper bound, but the new height
# expression does. This demonstrates the intended preconditioning effect.
a_lo, a_hi = F(1, 3), F(2, 3)
q_lo, q_hi = F(1, 3), F(9, 10)
product_upper = (2*a_hi + q_hi)**3 - 27*q_lo
height_upper = 8*a_hi**3 - 27*q_lo*(1-a_hi**2)
root_lower = F(7, 10)
assert root_lower**3 > q_lo  # hence cube_root(q_lo) < 7/10
root_expression_upper_lower_bound = 2*a_hi + q_hi - 3*root_lower
assert root_expression_upper_lower_bound > 0
assert product_upper > 0, product_upper
assert height_upper < 0, height_upper
print(f"PASS: interval preconditioner rejects box; cubic-product upper={product_upper}, cube-root-product upper>{root_expression_upper_lower_bound}, height upper={height_upper}")
