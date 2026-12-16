import Std

/- Rational scalar core of the heavy-column lift. The real moment construction,
   implicit p normalization and correspondence are proved in the manuscript. -/
namespace HeavyColumn90

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

-- Elementary monotonicity of a product on the nonnegative quadrant.
theorem product_le (a b A B : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hA : a ≤ A) (hB : b ≤ B) : a*b ≤ A*B := by
  have hAn : 0 ≤ A := Rat.le_trans ha hA
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hA hb)
    (Rat.mul_le_mul_of_nonneg_left hB hAn)

theorem square_le (a A : Rat) (ha : 0 ≤ a) (hA : a ≤ A) :
    a*a ≤ A*A := product_le a a A A ha ha hA hA

-- The actual central-moment cost bound, for normalized quantities:
-- d=D_H/k, u=R/D_H, g=W_non/W_H, v=(e_S-5)D_S/D_H,
-- j=J_S/(k W_H), a=7+441/(16d).
theorem heavy_margin (d u g v j a : Rat)
    (hd : 6 ≤ d) (hu : 0 ≤ u) (hu1 : u ≤ 101/100)
    (hR : 69/10 ≤ u*d)
    (hg : 0 ≤ g) (hg1 : g ≤ 6/5)
    (hv0 : -1/84 ≤ v) (hv1 : v ≤ 1/84)
    (hj : 0 ≤ j) (hj1 : j ≤ 1/2)
    (ha : 0 ≤ a) (ha1 : a ≤ 12) :
    a*g + 21*u + 2*(11/2-5*u-v)^2 - 29/2 - 8*d + j < -4 := by
  have hprod := product_le a g 12 (6/5) ha hg ha1 hg1
  have hc : 0 ≤ 11/2-5*u-v := by grind
  by_cases hsmall : u ≤ 1/2
  · have hnd : 0 ≤ d := by grind
    have hmult := Rat.mul_le_mul_of_nonneg_right hsmall hnd
    have hbig : 69/5 ≤ d := by grind
    have hc1 : 11/2-5*u-v ≤ 23/4 := by grind
    have hsq := square_le (11/2-5*u-v) (23/4) hc hc1
    have heq : (11/2-5*u-v)^2 = (11/2-5*u-v)*(11/2-5*u-v) := by grind
    rw [heq]
    grind
  · have hc1 : 11/2-5*u-v ≤ 13/4 := by grind
    have hsq := square_le (11/2-5*u-v) (13/4) hc hc1
    have heq : (11/2-5*u-v)^2 = (11/2-5*u-v)*(11/2-5*u-v) := by grind
    rw [heq]
    grind

-- Quantitative bounds for the near-half rare-coordinate adjustment.
theorem normalization_ratio (h : Rat) (hh : 0 ≤ h) (hh1 : h ≤ 1/57) :
    (1+171/55*h)*(1+3*h/2) ≤ 1+5*h := by
  have hs := Rat.mul_le_mul_of_nonneg_left hh1 hh
  grind

theorem rare_coefficients (h l z : Rat) (hh : 0 ≤ h) (hh1 : h ≤ 1/57)
    (hl : 0 ≤ l) (hl1 : l ≤ 9*h) (hz : 0 ≤ z) (hz1 : z ≤ 45/2*h) :
    9/2 ≤ 5+l-z ∧ 5+l-z ≤ 21/4 := by grind

theorem singleton_det_margin (p h : Rat) (hp : 0 ≤ p) (hp1 : p ≤ 1/57)
    (hh : 97/2 ≤ h) : (1-2*p)*h*(2/5) > 1/4 := by
  have h1 : (55/57 : Rat) ≤ 1-2*p := by grind
  have h2 : (0 : Rat) ≤ 55/57 := by decide +kernel
  have h3 : 0 ≤ h := by grind
  have hp0 := Rat.mul_le_mul_of_nonneg_right h1 h3
  have hp1' := Rat.mul_le_mul_of_nonneg_left hh h2
  have h4 := Rat.le_trans hp1' hp0
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 (show (0:Rat) ≤ 2/5 by decide +kernel)
  grind

theorem scalar_bounds :
    (7*(57/62 : Rat)>6) ∧
    (7-5/228 : Rat) > 69/10 ∧
    (1+1/2793 : Rat) < 101/100 ∧
    (21/152 : Rat) < 1/7 ∧
    (729/(32*57) : Rat) < 1/2 ∧
    (101/100 : Rat)*(101/100+1/48) < 6/5 ∧
    (7+441/(16*6) : Rat) < 12 ∧
    (11/2-5*(101/100)-1/84 : Rat) > 2/5 ∧
    (2*(56/62) : Rat) > 9/5 := by decide +kernel

#print axioms product_le
#print axioms heavy_margin
#print axioms normalization_ratio
#print axioms rare_coefficients
#print axioms singleton_det_margin
#print axioms scalar_bounds
end HeavyColumn90
