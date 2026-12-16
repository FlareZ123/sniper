"""Exact scalar checks for effective_first_correction61.md; no root oracle."""
from fractions import Fraction as F

CHECKS = {
    "left_second_derivative": F(251,100)*F(35,4)<22,
    "left_moment": F(17,98)+F(43,200)<F(2,5),
    "right_coefficient": F(51,100)*F(251,100)*F(13,2)<9,
    "right_sum": 9*(F(1,2)+F(100,147))<11,
    "gamma_tail": F(1,6)+F(51,6000)+F(51,60000)+F(51,9000)<F(1,5),
    "gamma_tail_scaled": F(151,100)*F(1,5)*F(21,10)<1,
    "delta_tail_scaled": F(441,100)*(F(51,6000)+F(51,900))<F(1,3),
    "sigma_tail": F(1051,4000)<F(1,3),
    "continuous_taylor": F(151,200)*F(20,19)**3<1,
    "continuous_weight": F(2,249)+F(2,7)<1,
    "final_error": F(51,100)*20+1<12,
    "B2_upper": F(51,100)*F(151,100)*F(2,5)+F(51,100)**2*F(15,8)<F(4,5),
    "B2_shift": F(4,5)/F(49,80)<F(4,3),
    "g_slope_upper": F(102,151)<F(7,10),
    "g_second": F(21,20)*F(79,70)<F(6,5),
    "X_lower_power": 79**3>6**7,
    "window_error": F(81,10)+F(474,35)<22,
    "window_slope": 36*F(49,80)>22,
    "n_lower_power": 20**3>3**7,
}

if __name__ == "__main__":
    assert all(CHECKS.values()), CHECKS
    print(f"PASS: {len(CHECKS)} exact scalar checks")
