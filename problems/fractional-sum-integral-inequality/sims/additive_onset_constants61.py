#!/usr/bin/env python3
"""Exact scalar checks for additive_onset_window61.md.

The analytic inequalities, convex interpolation, and integral remainder
proof remain in the manuscript. These checks use only exact integers and
fractions, with no numerical roots or floating arithmetic.
"""
from fractions import Fraction as F

checks = {
    "broad_Delta": F(43, 450) / (1 - F(2, 100)) == F(43, 441),
    "broad_B": F(63, 20) / (1 - F(23, 400)) == F(1260, 377) < F(7, 2),
    "broad_W": F(4, 3) - F(51, 100) * F(43, 441) > F(32, 25) > F(5, 4),
    "broad_C": 4 * F(1260, 377) == F(5040, 377) < 14,
    "broad_slope": F(5, 4) * F(49, 100) == F(49, 80) > F(11, 18),
    "broad_slope_margin": F(49, 80) - F(11, 18) == F(1, 720),
    "broad_X": F(5, 56 * F(1, 100))**2 == F(15625, 196) > 79,
    "sqrt_twenty": F(9, 2)**2 > 20,
    "early_S": F(9, 2) * F(151, 100) * F(7, 2) < 24,
    "early_V": F(43, 441) + F(9167, 14700) == F(31801, 44100) < F(3, 4),
    "early_Q_factor": F(51, 100)**2 * F(151, 100) == F(392751, 1000000) < F(2, 5),
    "early_Z": F(24, 50) + F(2, 5) * F(3, 4) == F(39, 50) < 1,
    "broad_g20": 20 * (F(14, 100) * F(9, 2) - F(5, 4)) == -F(62, 5) < -F(14, 3),
    "broad_strong_slope": F(32, 25) * F(49, 100) == F(392, 625),
    "broad_left": F(392, 625) * 9 * (1 - F(9, 79)) > F(14, 3),
    "broad_left_margin": F(392, 625) * 9 * (1 - F(9, 79)) - F(14, 3) == F(9926, 29625),
    "small_Delta": F(43, 450) / (1 - F(2, 1000)) == F(430, 4491),
    "small_C": 4 * F(63, 20) / (1 - F(23, 4000)) == F(50400, 3977) < 13,
    "small_W": F(4, 3) - F(501, 1000) * F(430, 4491) > F(257, 200),
    "small_slope": F(257, 200) * F(499, 1000) == F(128243, 200000) > F(16, 25) > F(11, 18),
    "small_X": F(5, 52 * F(1, 1000))**2 > 9000,
    "broad_Gamma": (2 * F(51, 100) + 1 + F(51, 151)) / 6 < F(2, 5),
    "broad_Sigma": F(10000, 49 * 149) + F(1, 2) < F(15, 8),
    "small_Gamma": (2 * F(501, 1000) + 1 + F(501, 1501)) / 6 < F(39, 100),
    "small_Sigma": F(1000000, 499 * 1499) + F(1, 2) < F(147, 80),
    "sqrt_two": F(17, 12)**2 > 2,
    "log_two": 1 + F(3, 4) + F(3, 4)**2 / 2 > 2,
    "left_power": 4 * F(17, 12) / (1 - F(3, 400)) == F(6800, 1191) < F(23, 4),
    "left_kernel": F(151, 100) * F(23, 4) < F(35, 4),
    "sqrt_right_base": F(29, 20)**2 > F(21, 10),
    "right_log": F(8, 3) > F(21, 10),
    "right_power": F(441, 100) * F(29, 20) / (1 - F(1, 100)) == F(12789, 1980) < F(13, 2),
    "broad_V": F(35, 4) * F(2, 5) + F(13, 2) * F(51, 100) * F(15, 8) == F(15545, 1600),
    "broad_remainder": F(51, 100) * F(15545, 1600) - F(100, 251) < F(14, 3),
    "small_left_V": F(35, 4) * F(39, 100) == F(273, 80),
    "small_right_V": F(13, 2) * F(501, 1000) * F(147, 80) == F(957411, 160000) < 6,
    "small_total_V": F(273, 80) + 6 == F(753, 80),
    "small_remainder": F(501, 1000) * F(753, 80) - F(1000, 2501) < F(13, 3),
    "small_g20": 20 * (F(13, 1000) * 5 - F(5, 4)) == -F(237, 10) < -F(13, 3),
    "small_left": F(16, 25) * 7 * (1 - F(7, 9000)) > F(13, 3),
}
for name, passed in checks.items():
    if not passed:
        raise SystemExit("FAILED: " + name)
print(f"all {len(checks)} exact additive-window scalar checks pass")
