import Std
set_option maxHeartbeats 1000000

-- Volume normalization substitutes the first radial moment in the
-- surface-area Taylor polynomial.
theorem surface_coefficient (n : Rat) :
    -(n-1)*(n-1)/2+(n-1)*(n-2)/2 = -(n-1)/2 := by grind

-- Centroid constraint cancels the first-order angular term.
theorem centroid_coefficient (n : Rat) :
    n*(n-1)/2 - n*n/2 = -n/2 := by grind

theorem affine_constant_cancellation (n : Rat) :
    (n-1)+1-n = 0 := by grind

-- L_e on coordinates: all coefficient terms cancel, leaving -e_i.
theorem coordinate_invariance (n z : Rat) :
    (n-1)*(1+z)+z+1-n*(1+z) = 0 := by grind

theorem weighted_potential (n z : Rat) :
    -((n-1)+n*z) = 1-n*(1+z) := by grind

theorem exponent_balance (n p : Rat) (h : (n-1)*p=n+1) :
    (n-1)*(2*(p-1))=4 := by grind

theorem exponent_split (n p t : Rat)
    (hp : (n-1)*p=n+1) (ht : (n+1)*t=n-1) :
    p*t=1 ∨ n=-1 := by
  have h : (n+1)*(p*t-1)=0 := by grind
  have hh := Rat.mul_eq_zero.mp h
  grind

theorem normalized_deficit (n F q : Rat)
    (hn : 0 < n) (hF : 0 < F) (h : F=1+q/2) :
    2*F*n*(F-1)=F*n*q := by grind

#print axioms surface_coefficient
#print axioms centroid_coefficient
#print axioms affine_constant_cancellation
#print axioms coordinate_invariance
#print axioms weighted_potential
#print axioms exponent_balance
#print axioms exponent_split
#print axioms normalized_deficit
