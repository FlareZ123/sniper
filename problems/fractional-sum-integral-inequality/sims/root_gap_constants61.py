"""Exact scalar checks for explicit_root_gap_tail61.md; no analytic imports.

This checks the rational/power comparisons used in the proof. It is not a
certificate of the real integrals, differentiations, or mean value theorem.
"""

from fractions import Fraction as F


def main():
    checks = {}
    checks["beta_power"] = 2**8 * 4**7 < 9**7
    checks["derivative_power"] = 2**11 < 3**7
    checks["log_two_exp_lower"] = 1 + F(3, 4) + F(3, 4) ** 2 / 2 > 2
    checks["last_cell_ratio"] = F(20, 19) ** 3 < F(7, 6)
    checks["last_cell_log_integral"] = F(49, 9) - F(49, 100) == F(4459, 900)
    checks["q_last_cell_coefficient"] = F(176, 343) * F(4459, 1350) == F(784784, 463050) < 2
    checks["s_value_coefficient"] = F(11, 7) * F(21, 4) == F(33, 4)
    checks["s_derivative_coefficient"] = F(23, 2) + F(2, 3) == F(73, 6)
    checks["q_derivative_constant"] = F(4, 3) + F(2, 60) == F(41, 30) < F(7, 5)
    checks["adjacent_ratio"] = F(120, 59) < F(21, 10)
    checks["weighted_s_derivative"] = F(73, 6) * F(21, 10) == F(511, 20)
    checks["z_root_coefficient"] = F(33, 2) + F(2, 5) == F(169, 10)
    checks["z_derivative120"] = F(511, 20) < F(31, 10) * 11
    checks["z_derivative60"] = F(511, 20) < F(41, 10) * 7
    checks["increment120"] = F(12, 35) * F(120, 121) - F(1, 6) == F(881, 5082) > F(1, 6)
    checks["final120"] = 6 * 20 * F(121, 120) == 121
    checks["increment60"] = F(12, 35) * F(60, 61) - F(1, 3) == F(5, 1281)
    checks["final60"] = F(5, 1281) / (21 * F(61, 60)) == F(300, 1640961) > F(1, 6000)
    for name, result in checks.items():
        assert result, name
    print(f"PASS: {len(checks)} exact scalar comparisons")
    print("Analytic tail: a_n-a_(n+1)>1/(121*n*sqrt(n)) for all n>=120")
    print("All integral, derivative, and sign bridges are proved in the manuscript, not by this script.")


if __name__ == "__main__":
    main()
