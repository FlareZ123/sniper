import Std

namespace LocalGlue124

-- Scalar part of the block cross-addition estimate; graphon integration is analytic.
theorem crossBound (M e s t u F F0 eps : Rat)
    (_he : 0 ≤ e) (_hs : 0 ≤ s) (hep : 0 ≤ eps)
    (hS : s ≤ eps*e) (ht : t ≤ (1+eps)*s) (hu : u ≤ eps*s)
    (hlin : 2*(1-eps)*M*e + 2*s - 3*t - u ≤ F-F0) :
    F0 + (2*(1-eps)*M-(1+4*eps)*eps)*e ≤ F := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hS (c := 1+4*eps) (by grind)
  grind

theorem localMargin (M eps : Rat)
    (_hM : 0 < M) (hM' : M ≤ 1) (he : 0 ≤ eps)
    (he' : eps ≤ 1/4) (he'' : eps ≤ M/32) :
    (15/8 : Rat)*M ≤ 2*(1-eps)*M-(1+4*eps)*eps := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hM' (c := 2*eps) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left he' (c := 4*eps) (by grind)
  grind

theorem glue (F F0 e slope gin gout : Rat)
    (h1 : gin ≤ F0) (h2 : F0+slope*e ≤ F)
    (h3 : gout ≤ gin+slope*e) : gout ≤ F := by grind

-- The square-root modulus used for the within-profile-interval slope estimate.
theorem rootModulus (a b : Rat) (_ha : 0 ≤ a) (hb : 0 ≤ b) (hab : b ≤ a) :
    (a-b)*(a-b) ≤ a*a-b*b := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ a-b) hb
  grind

#print axioms crossBound
#print axioms localMargin
#print axioms glue
#print axioms rootModulus
end LocalGlue124
