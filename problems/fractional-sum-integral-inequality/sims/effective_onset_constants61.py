"""Exact scalar comparisons used in effective_onset_window61.md.
The integral and root-sign arguments are proved in the manuscript.
"""
from fractions import Fraction as F

def main():
    checks = {}
    pi_lo = 4*(F(1,2)-F(1,24)+F(1,3)-F(1,81))
    pi_hi = 4*(F(1,2)-F(1,24)+F(1,160)+F(1,3)-F(1,81)+F(1,1215))
    checks["pi_bounds"] = pi_lo == F(505,162) > F(31,10) and pi_hi == F(6115,1944) < F(63,20)
    checks["sqrt2_cell"] = F(7,5)**2 < 2 and F(1250,36288) < F(1,25)
    checks["delta_half"] = F(1,25) + F(1,18) == F(43,450)
    checks["beta_power"] = 2**11 < 3**7
    checks["beta_log_derivative"] = F(3,2)*(F(3,2)+F(7,3)) == F(23,4)
    s_lo_test = F(1501,1000)*F(63,20)*F(4000,3977)
    checks["S_lower_test_upper"] = s_lo_test == F(94563,19885) < F(24,5)
    v_lo_test = F(43,450)*F(500,499) + F(9167,7350000)
    checks["V_lower_test_upper"] = v_lo_test == F(1067222999,11002950000) < F(1,10)
    checks["Q_multiplier"] = F(51,100)**2*F(151,100) == F(392751,1000000) < F(2,5)
    checks["lower_Z"] = F(24,25) + F(1,25) == 1
    checks["log10000"] = F(8,3)**5 > 100
    checks["arcsin_boundary"] = 99**2 < 9999
    s_hi_test = F(3,2)*F(9999,10000)*F(89,90)*(F(31,10)-F(2,99))
    checks["S_upper_test_lower"] = s_hi_test == F(27407461,6000000) > F(9,2)
    checks["upper_Z"] = F(2,9)*F(9,2) == 1
    checks["onset_tail_cutoff"] = F(1,100*F(1,1000)**2) == 10000 and F(1,81*F(1,1000)**2) > 10000
    for name,result in checks.items():
        assert result, name
    print(f"PASS: {len(checks)} exact scalar comparisons")
    print("Claim: 1/(10sqrt(n)) < a_n-1/2 < 1/(9sqrt(n)) for all n>=10000.")
    print("The analytic and root-sign bridges are proved in the manuscript.")

if __name__ == "__main__":
    main()

