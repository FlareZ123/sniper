"""Exact rational margin check for the period-two Gaussian blocker."""
from fractions import Fraction as F

t_low, t_high = F(-19, 4), F(-11, 4)
mid_low, end_high = F(1), F(-31, 4)
assert end_high < t_low <= t_high < mid_low
assert -mid_low < -t_high <= -t_low < -end_high

t0_low, t0_high = F(-13, 4), F(-11, 4)
mid0_low, end0_high = F(11, 4), F(-23, 4)
assert end0_high < t0_low <= t0_high < mid0_low

assert F(3, 2) / 2 == F(3, 4)
print("PASS: period-two blocker margins and 3/4 block-density factor")
