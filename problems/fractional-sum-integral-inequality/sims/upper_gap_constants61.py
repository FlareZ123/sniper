#!/usr/bin/env python3
"""Exact scalar checks used in the analytic upper adjacent-gap proof.

The variable-dependent integral, derivative, and monotonicity arguments
remain in explicit_root_gap_upper61.md; these are finite coefficient checks.
"""
from fractions import Fraction as F
from math import factorial

checks = {
    "global_root_log_margin": F(2, 5) > F(3, 8),
    "middle_kernel": F(21, 10)**2 < 5,
    "two_power": 2**18 < 6**7,
    "middle_cell_ratio": 6 * F(21, 20)**3 < 7,
    "middle_cell_coefficient": 5 * 7 * F(4, 7) / 6 == F(10, 3),
    "Q_coefficient": F(176, 343) * F(10, 3) == F(1760, 1029) < 2,
    "Q_increment_split": F(2, 7) + F(3, 14) == F(1, 2),
    "real_index_power": 120**3 > 7**7,
    "S_growth_coefficient": F(1, 2) + F(1, 7) + F(4, 833) == F(1079, 1666) < F(2, 3),
    "log_eleven": sum((F(5, 2)**j) / factorial(j) for j in range(6)) == F(8963, 768) > 11,
    "square_root_ratio_at_cutoff": 100 * 121 < 121 * 120,
    "exponent_loss": F(5, 22) * F(11, 10) == F(1, 4),
    "S_lower_coefficient": F(9, 4) * F(120, 121)**2 == F(32400, 14641) > F(11, 5),
    "Z_upper_coefficient": 1 + F(2, 3 * 120) + F(1, 5) == F(217, 180),
    "derivative_coefficient": F(22, 5) - F(217, 180) * F(5, 11) == F(7627, 1980) > F(15, 4),
    "gap_coefficient": F(4, 15) * (F(2, 3) + F(1, 240)) == F(161, 900) < F(1, 5),
}
for name, passed in checks.items():
    if not passed:
        raise SystemExit("FAILED: " + name)
print(f"all {len(checks)} exact analytic upper-gap scalar checks pass")
