import Std

namespace RadialCapacityAgent33

/-- The order inequality behind a weighted tail mean: if all earlier ratios
are at least all later ratios, the later average cannot exceed the full one. -/
theorem tail_cross (A B C D : Rat)
    (h : B*C <= A*D) : B*(C+D) <= (A+B)*D := by
  grind

/-- Two successive coordinate cuts compose their cross-product comparisons. -/
theorem cut_compose (V0 V1 V2 P0 P1 P2 : Rat)
    (hP : 0 < P1) (h0 : 0 <= P0) (h2 : 0 <= P2)
    (h01 : V1*P0 <= V0*P1) (h12 : V2*P1 <= V1*P2) :
    V2*P0 <= V0*P2 := by
  have hA := Rat.mul_le_mul_of_nonneg_right h12 h0
  have hB := Rat.mul_le_mul_of_nonneg_right h01 h2
  have hC : (V2*P0)*P1 <= (V0*P2)*P1 := by
    grind
  exact Rat.le_of_mul_le_mul_right hC hP

/-- Local vertical slice ratio r * (1-(b/r)^q)/q decreases when r
and its reciprocal normal factor both decrease. This lemma isolates the
multiplicative step after the one-variable integral comparison. -/
theorem slice_product_monotone (u v c d : Rat)
    (hu : 0 <= u) (huv : u <= v) (hc : 0 <= c) (hcd : c <= d) :
    u*c <= v*d := by
  have h1 := Rat.mul_le_mul_of_nonneg_right huv hc
  have hv : 0 <= v := Rat.le_trans hu huv
  have h2 := Rat.mul_le_mul_of_nonneg_left hcd hv
  exact Rat.le_trans h1 h2

/-- Signed radial split: target magnitude R at probabilities
(1+r/R)/2 and (1-r/R)/2 has mean r.  Avoid division by using wR=r. -/
theorem sign_split (r R w : Rat) (h : w*R = r) :
    ((1+w)/2)*R + ((1-w)/2)*(-R) = r := by
  grind

/-- Four independent signs give the original first coordinate; the other
coordinate has the same proof with the blocks exchanged. -/
theorem two_block_first (r R w v : Rat) (h : w*R = r) :
    ((1+w)/2)*((1+v)/2)*R + ((1+w)/2)*((1-v)/2)*R +
    ((1-w)/2)*((1+v)/2)*(-R) + ((1-w)/2)*((1-v)/2)*(-R) = r := by
  grind

/-- Equal-weight midpoint construction in a block with a perpendicular
unit direction: coordinate means are exact. -/
theorem midpoint (r d : Rat) : ((r+d)+(r-d))/2 = r := by grind

/-- Secant sign argument uses nonnegative products on each side. -/
theorem product_sign (a b : Rat) (h : (0 <= a ∧ 0 <= b) ∨ (a <= 0 ∧ b <= 0)) :
    0 <= a*b := by
  rcases h with hp | hn
  · exact Rat.mul_nonneg hp.1 hp.2
  · have ha : 0 <= -a := by grind
    have hb : 0 <= -b := by grind
    have hh := Rat.mul_nonneg ha hb
    grind

#print axioms tail_cross
#print axioms cut_compose
#print axioms slice_product_monotone
#print axioms sign_split
#print axioms two_block_first
#print axioms midpoint
#print axioms product_sign

end RadialCapacityAgent33
