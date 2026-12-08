import Std

namespace StrictFactor10
def alpha : Rat := 5/8
def A : Rat := 4 - 2*alpha^2/(alpha+1)^2
def B : Rat := 2*alpha^2/(alpha+1)
def E : Rat := 4*(alpha+1)/(alpha+2)
def L : Rat := 4/alpha
def gap : Rat := 2*alpha/((alpha+1)^2*(alpha+2))

theorem coefficients : A = 626/169 ∧ B = 25/52 ∧ E = 52/21 ∧ L = 32/5 := by decide +kernel
theorem positive_coefficients : 0 < A ∧ 0 < B ∧ 0 < E := by decide +kernel
theorem max_bound : (A+E)/2 < 4 := by decide +kernel
theorem integral_bound : A/alpha + E/(alpha+1) < 8 := by decide +kernel
theorem left_endpoint : 0 < 10*alpha - A - E := by decide +kernel
theorem right_endpoint : 0 < 10*alpha - A - (2*alpha^2-B)*L - E/10 := by decide +kernel
theorem exp_endpoint : 10 < 1+L+L^2/2 := by decide +kernel
theorem reference_gap : 2/(alpha+1) + 2*alpha/(alpha+1)^2 - 4/(alpha+2) = gap ∧ gap = 640/3549 := by decide +kernel
theorem result_bound : 2-gap/(4+gap) = 7258/3709 ∧ 7258/3709 < (97/49 : Rat) := by decide +kernel

#print axioms coefficients
#print axioms positive_coefficients
#print axioms max_bound
#print axioms integral_bound
#print axioms left_endpoint
#print axioms right_endpoint
#print axioms exp_endpoint
#print axioms reference_gap
#print axioms result_bound
end StrictFactor10
