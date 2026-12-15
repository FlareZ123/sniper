"""Exact rational moment/Taylor checks for a triangular Gaussian spectrum."""
from fractions import Fraction as F

mass_factor = 2 * F(1, 2)
second_moment_factor = 2 * (F(1, 3) - F(1, 4))
a_squared = F(6)
assert mass_factor == 1
assert second_moment_factor == F(1, 6)
assert a_squared * second_moment_factor == 1

coeff_t2 = -a_squared / 12
coeff_t4 = a_squared ** 2 / 360
coeff_t6 = -a_squared ** 3 / 20160
assert coeff_t2 == F(-1, 2)
assert coeff_t4 == F(1, 10)
assert coeff_t6 == F(-3, 280)
assert -2 * coeff_t2 == 1

print("PASS: triangular spectrum has unit mass and unit derivative variance")
print("covariance Taylor coefficients:", coeff_t2, coeff_t4, coeff_t6)
