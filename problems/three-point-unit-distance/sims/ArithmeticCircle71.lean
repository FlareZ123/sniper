import Std
open Lean.Grind

section
variable {R : Type} [CommRing R]

theorem valuation_lift_identity (a t p k : R) :
  1-a*(t+p*k)^2 = (1-a*t^2)-2*a*t*p*k-a*p^2*k^2 := by grind

theorem cross_conjugate_coeff (a b r s : R)
  (h1 : a*r=b*s) (h2 : b*r=a*s) :
  (a-b)*(r+s)=0 := by grind
end

section
variable {R : Type} [Field R]
theorem distinct_conjugate_coeff (a b r s : R)
  (h : a ≠ b) (h1 : a*r=b*s) (h2 : b*r=a*s) : r+s=0 := by
  have hz := cross_conjugate_coeff a b r s h1 h2
  grind

theorem simple_root_nonzero_derivative (a t : R) (htwo : (2:R) ≠ 0)
    (h : a*t*t=1) : 2*a*t ≠ 0 := by grind
end

#print axioms valuation_lift_identity
#print axioms cross_conjugate_coeff
#print axioms distinct_conjugate_coeff
#print axioms simple_root_nonzero_derivative
