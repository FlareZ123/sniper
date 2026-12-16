import Std

/-! Finite rational certificates for the exact normalized-cap cancellation
and one-sided regression-transfer inequalities used by the separated
critical-window theorem. No stochastic limit is represented as formalized. -/
namespace TemporalDecorrelation12

/-- The normalized cap cost cancels any first-order change in retained
variance. The remaining penalty is a nonnegative square. -/
theorem cap_penalty (L a b : Rat) :
    L - a*b - (L-a*a)/2 = (L-b*b)/2 + (a-b)*(a-b)/2 := by
  grind

/-- Equal squared norms turn the inner-product deficit into a square. -/
theorem unit_deficit (xx yy xy : Rat) (hx : xx = 1) (hy : yy = 1) :
    xy-1 = -(xx+yy-2*xy)/2 := by grind

/-- Regression on a nonnegative profile cannot increase a positively
weighted feature, except for its explicitly bounded residual. -/
theorem one_feature_transfer (w r f e : Rat) (hw : 0 ≤ w)
    (hr : r ≤ 1) (hf : 0 ≤ f) :
    w*(r*f+e) ≤ w*f+w*e := by
  have h : r*f ≤ f := by
    have h' := Rat.mul_le_mul_of_nonneg_right hr hf
    simpa using h'
  have h' := Rat.mul_le_mul_of_nonneg_left h hw
  rw [Rat.mul_add]
  grind

/-- Abstract exact dot-product bound for a unit direction transfer.
The parallel part of the transfer is nonpositive; `err` bounds the
perpendicular residual dot product. -/
theorem direction_transfer (a q rr err : Rat)
    (ha : 0 ≤ a) (hq : 0 ≤ q) (hrr : rr ≤ err) :
    -(a*q)/2 + rr ≤ err := by
  have hprod := Rat.mul_nonneg ha hq
  grind

/-- A fixed positive regression variance turns a two-sided compact score
constraint into a lower bound on the unnormalized contrast. -/
theorem contrast_lower (h d H K rho : Rat) (hr : 0 ≤ rho)
    (hH : H ≤ h+d) (hK : h-d ≤ K) :
    (1-rho)*h-(1+rho)*d ≤ K-rho*H := by
  have hmul := Rat.mul_le_mul_of_nonneg_left hH hr
  grind

/-- On repeated directions the covariance cannot exceed the common
correlation envelope, once the nonnegative dot product is at most one. -/
theorem corr_envelope (rho r d : Rat) (hr : 0 ≤ r)
    (hprod : rho ≤ r*d) (hd : d ≤ 1) : rho ≤ r := by
  have h := Rat.mul_le_mul_of_nonneg_left hd hr
  grind

#print axioms cap_penalty
#print axioms unit_deficit
#print axioms one_feature_transfer
#print axioms direction_transfer
#print axioms contrast_lower
#print axioms corr_envelope
end TemporalDecorrelation12
