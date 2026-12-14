import Std

-- Exact rational comparisons used in the analytic proof; not a formalization
-- of the geometric or power-series argument.
namespace FermatWeberSmall18

def A : Rat := 1/10
def S0 : Rat := 87/50
def eps0 : Rat := 3/10
def x0 : Rat := 36/85
def b0 : Rat := 13/20
def K : Rat := (4-A)/(2*(2-A)^3)
def kappa : Rat := K*S0
def C0 : Rat := 3-(7/2)*x0+x0^2

theorem kappa_value : kappa = 3393/6859 := by decide +kernel
theorem kappa_lower : (1/4 : Rat) ≤ kappa := by decide +kernel
theorem low_projection_positive : 0 < 1-A^2/4-A^2*kappa/2 := by decide +kernel
theorem low_projection_square : 2*kappa < (1-A^2/4-A^2*kappa/2)^2 := by decide +kernel
theorem large_epsilon : (5/2)*A+(5*A^2+(35/16)*A^3/(1-A))/eps0 < S0/4 := by decide +kernel
theorem eigen_projection : (S0-eps0)/(4-2*eps0) = x0 := by decide +kernel
theorem b0_bound : b0^2 < x0 := by decide +kernel
theorem sign_bound : (4/5 : Rat)^2 < 1-eps0 := by decide +kernel
theorem sign_contradiction : 2*A < 3*(4/5 : Rat)-1 := by decide +kernel
theorem C0_value : C0 = 12261/7225 := by decide +kernel

def smallBound : Rat :=
  (3*(1-x0)/(2*b0)+5/2)*A +
  ((2+3*A^2*(1-x0))*C0+2)*A^2/(2-eps0) +
  2*A^3/((2-eps0)*(2*b0)) +
  35*A^2/(16*(2*b0)*(1-A))

theorem small_epsilon_value : smallBound = 1061565721253/2442989250000 := by decide +kernel
theorem small_epsilon : smallBound < S0/4 := by decide +kernel

end FermatWeberSmall18
#print axioms FermatWeberSmall18.kappa_value
#print axioms FermatWeberSmall18.kappa_lower
#print axioms FermatWeberSmall18.low_projection_positive
#print axioms FermatWeberSmall18.low_projection_square
#print axioms FermatWeberSmall18.large_epsilon
#print axioms FermatWeberSmall18.eigen_projection
#print axioms FermatWeberSmall18.b0_bound
#print axioms FermatWeberSmall18.sign_bound
#print axioms FermatWeberSmall18.sign_contradiction
#print axioms FermatWeberSmall18.C0_value
#print axioms FermatWeberSmall18.small_epsilon_value
#print axioms FermatWeberSmall18.small_epsilon
