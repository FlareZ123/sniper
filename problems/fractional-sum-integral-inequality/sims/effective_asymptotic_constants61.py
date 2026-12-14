"""Exact scalar comparisons in effective_asymptotic61.md."""
from fractions import Fraction as F

def main():
    checks={}
    checks["continuous_weight"] = F(20,19)**2 < F(10,9)
    checks["P_error"] = F(10,9)*F(1,7)/F(10,7) == F(1,9)
    checks["U_error"] = F(10,9)/F(5,2) == F(4,9)
    checks["tail_coefficient"] = F(8,231)*F(20,19) == F(160,4389) < F(1,18)
    checks["negative_remainder"] = F(1,9)+F(4,9)+F(1,18) == F(11,18) < 1
    checks["positive_remainder"] = F(4,7)*F(9167,735) == F(36668,5145) < 8
    checks["delta_derivative"] = F(2,21)*(2+F(10,3)) == F(32,63)
    checks["A_derivative"] = F(12,77)+F(4,7)*F(32,63)+F(6370,1089) == F(37326,5929) < 7
    checks["g_variation"] = F(23,4)/(1-F(23,3600)) == F(20700,3577) < 6
    checks["root_constant"] = F(6,81)+F(7,108)+F(1,150) == F(131,900)
    checks["root_error"] = (F(1,32)-F(1,81))*8 == F(49,324) > F(131,900)
    checks["log_lower"] = 3**8 < 10000
    checks["inverse_index_ratio"] = F(10001,320000) < F(1,31)
    checks["inverse_constant"] = F(10001,10000)/(18*100) < F(1,1000) < F(8,930)
    checks["inverse_product"] = F(1,81)+F(1,1000000) < F(1,64) and F(1,8)+F(1,9) == F(17,72) < F(1,4)
    checks["inverse_final"] = F(1,30)*F(1,4)*10*2 == F(1,6)
    for name,value in checks.items():
        assert value,name
    print(f"PASS: {len(checks)} exact scalar comparisons")
    print("Root error: |a_n-1/2-d/sqrt(n)| < log(n)/(32*n), n>=10000.")
    print("Inverse error: |N_first(1/2+delta)-d^2/delta^2| < log(1/delta)/(6*delta), 0<delta<=1/1000.")
    print("The analytic and staircase arguments are proved in the manuscript.")

if __name__ == "__main__":
    main()

