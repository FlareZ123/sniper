import Std

/- Rational thresholds in the analytic central parity proof. -/
def L : Rat := 14/5
def H : Rat := 29/10

theorem bootstrap_endpoint : (3-L)*L*(L-1) > 1 := by decide +kernel
theorem initial_gap_inside : 1/L + 2/L^2 < 1 := by decide +kernel
theorem deeper_shift_small : 1/L < (L-2)/(L-1) := by decide +kernel
theorem deeper_gap_inside : 1/(L-1)+1/L^3+1/(L^2*(L-1)) < 1 := by decide +kernel
theorem late_gap_bound : 2/L+1/L^2+2/(L^2*(L-1)) < 1 := by decide +kernel
theorem first_late_gap_inside : 2/L+1/L^2 < 1 := by decide +kernel
theorem stronger_bootstrap : 3-1/(L^2*(L-1)) > H := by decide +kernel
theorem two_shift_contradiction : (3-(H-2)/(3*(H-1)))/H < 1 := by decide +kernel
theorem measure_endpoint : ((21/5 : Rat)-1-1/((21/5 : Rat)-1)) > 12/(21/5 : Rat) := by decide +kernel
theorem excess_endpoint : (2-(2+1/(4 : Rat))/(4-1)) > (21/5 : Rat)-3 := by decide +kernel
theorem six_endpoint : 1-3/(6-1 : Rat) > 2/6 := by decide +kernel

#print axioms bootstrap_endpoint
#print axioms initial_gap_inside
#print axioms deeper_shift_small
#print axioms deeper_gap_inside
#print axioms late_gap_bound
#print axioms first_late_gap_inside
#print axioms stronger_bootstrap
#print axioms two_shift_contradiction
#print axioms measure_endpoint
#print axioms excess_endpoint
#print axioms six_endpoint
