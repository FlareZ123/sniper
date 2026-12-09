import Std

namespace PureGrowingCount17

-- Multiplicative losses compose by the union bound.
theorem lossProduct (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    1-a-b ≤ (1-a)*(1-b) := by
  have h := Rat.mul_nonneg ha hb
  grind

theorem meanLoss (t : Rat) (ht : 0 ≤ t) (hmax : t ≤ 1/1024) :
    1-23*t ≤ (1-5*t)*(1-6*t)*(1-12*t) := by
  have h1 := lossProduct (5*t) (6*t) (by grind) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 ≤ 1-12*t by grind)
  have h3 := lossProduct (11*t) (12*t) (by grind) (by grind)
  grind

theorem foldedLoss (t : Rat) (ht : 0 ≤ t) (hmax : t ≤ 1/1024) :
    (1-30*t)*(1+6*t) ≤ (1-23*t)*(1-t) := by
  have h := Rat.mul_nonneg ht ht
  grind

theorem derivativeLoss (t : Rat) (ht : 0 ≤ t) :
    1-33*t ≤ (1-30*t)*(1-(5/2)*t) := by
  have h := Rat.mul_nonneg ht ht
  grind

-- Numerator and denominator of the uniform common-mass bound, in
-- t=1/r, x=1/d.  This verifies the explicit 50/r error.
theorem commonMass (t x : Rat) (ht : 0 ≤ t) (hmax : t ≤ 1/1024)
    (hx : 0 ≤ x) (hxmax : x ≤ 1/3) :
    (1+t*x)*(1+3*t+2*t*x) ≤ (1+50*t)*((1-33*t)*(1-t)*(1-t-t*x)) := by
  have htx := Rat.mul_le_mul_of_nonneg_left hxmax ht
  have htx0 := Rat.mul_nonneg ht hx
  have hA : 1+t*x ≤ 1+t := by grind
  have hB : 1+3*t+2*t*x ≤ 1+4*t := by grind
  have hC := Rat.mul_le_mul_of_nonneg_right hA (show 0 ≤ 1+3*t+2*t*x by grind)
  have hD := Rat.mul_le_mul_of_nonneg_left hB (show 0 ≤ 1+t by grind)
  have hsq := Rat.mul_le_mul_of_nonneg_right hmax ht
  have hE : (1+t)*(1+4*t) ≤ 1+6*t := by grind
  have hF := lossProduct (33*t) t (by grind) ht
  have hG := Rat.mul_le_mul_of_nonneg_right hF (show 0 ≤ 1-t-t*x by grind)
  have hH := lossProduct (34*t) (t+t*x) (by grind) (by grind)
  have hI : 1-36*t ≤ (1-33*t)*(1-t)*(1-t-t*x) := by grind
  have hJ := Rat.mul_le_mul_of_nonneg_left hI (show 0 ≤ 1+50*t by grind)
  have hK : 1+6*t ≤ (1+50*t)*(1-36*t) := by grind
  grind

theorem coarsePrefactor (t : Rat) (ht : 0 ≤ t) (hmax : t ≤ 1/1024) :
    (1+t)*(1+t) ≤ 2*(1-33*t) := by
  have hsq := Rat.mul_le_mul_of_nonneg_right hmax ht
  grind

-- The fourth-offset bound: (1-2/r)^4 >= 32/33.
theorem fourthOffset (t : Rat) (ht : 0 ≤ t) (hmax : t ≤ 1/1024) :
    32/33 ≤ (1-2*t)^4 := by
  have h := lossProduct (2*t) (2*t) (by grind) (by grind)
  have h0 : 0 ≤ 1-4*t := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right h (show 0 ≤ (1-2*t)*(1-2*t) by exact Rat.mul_nonneg (by grind) (by grind))
  have h2 := Rat.mul_le_mul_of_nonneg_left h h0
  have h3 := lossProduct (4*t) (4*t) (by grind) (by grind)
  have h4 : 32/33 ≤ 1-8*t := by grind
  simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
  grind

end PureGrowingCount17

#print axioms PureGrowingCount17.lossProduct
#print axioms PureGrowingCount17.meanLoss
#print axioms PureGrowingCount17.foldedLoss
#print axioms PureGrowingCount17.derivativeLoss
#print axioms PureGrowingCount17.commonMass
#print axioms PureGrowingCount17.coarsePrefactor
#print axioms PureGrowingCount17.fourthOffset
