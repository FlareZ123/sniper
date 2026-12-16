#!/usr/bin/env python3
"""Exact scalar reproduction for effective_second_order61.md.

Integral differentiation, the actual-root expansion, and the analytic
inequalities are proved in the manuscript. This checks only their closed
rational and integer constants, without numerical roots or floating values.
"""
from fractions import Fraction as F

b = F(49, 100)
delta_first = F(1, 6) * (F(5, 3) + F(51, 100) * (2 + F(3, 4) * F(5, 3)))
delta_second = F(1, 6) * (2 * (2 + F(3, 4) * F(5, 3))
                         + F(51, 100) * (3 + F(3, 2) * 2 + F(9, 16) * F(5, 3)))
A_second = 2 * delta_first + F(51, 100) * delta_second + F(2000000, 117649)
g_second_half = 6 * (2 / b**3 + F(11, 2) / b**2 + F(185, 16) / b)
total = F(85, 9216) + F(55, 34992) + F(5, 31104) + F(1, 768)

checks = {
    "root_corridor_in_strip": F(1, 2) + F(1, 900) < F(51, 100),
    "log_index_cutoff": 3**8 == 6561 < 10000,
    "beta_power": 2**11 < 3**7,
    "Delta_first": delta_first == F(3989, 7200),
    "Delta_second": delta_second == F(16061, 9600),
    "A_second": A_second == F(6424544258917, 338829120000) < 20,
    "A_second_margin": 20 - A_second == F(352038141083, 338829120000),
    "C_cubic": g_second_half == F(89653875, 235298) < 400,
    "C_cubic_margin": 400 - g_second_half == F(4465325, 235298),
    "finite_root_residual": F(4, 5) + F(12, 100) == F(23, 25) < 1,
    "quadratic_replacement": F(1, 32) * (F(2, 9) + F(7, 12 * 8)) == F(85, 9216),
    "main_product": F(1, 729) * (F(1, 2) + F(1, 8) + F(400, 12 * 64)) == F(55, 34992),
    "A_remainder": F(10, 12 * 81 * 64) == F(5, 31104),
    "finite_remainder": F(1, 12 * 64) == F(1, 768),
    "total": total == F(27451, 2239488) < F(1, 64),
    "final_margin": F(1, 64) - total == F(7541, 2239488),
}
for name, passed in checks.items():
    if not passed:
        raise SystemExit("FAILED: " + name)
print(f"all {len(checks)} exact second-order scalar checks pass")
