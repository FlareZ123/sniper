import Std
namespace CompressedLayer94

-- All quantities below are rational finite counting weights or probabilities.
-- The induction invariant is cross-multiplied; no rounding or real arithmetic.
theorem blocking_budget (c e q t eta : Rat)
    ( _hc : 0 ≤ c) (_he : 0 ≤ e) (_ht : 0 ≤ t)
    (hη : 0 ≤ eta) (hη' : 4*eta ≤ 1)
    (h : c*e*t ≤ eta) (hq : (1-2*eta)*q = t) :
    c*e*q ≤ 2*eta := by
  have hpos : 0 < 1-2*eta := by grind
  have ha : c*e*q*(1-2*eta) ≤ eta := by
    grind
  have hb : eta ≤ 2*eta*(1-2*eta) := by
    have hh := Rat.mul_le_mul_of_nonneg_left hη' hη
    grind
  have hh : c*e*q*(1-2*eta) ≤ 2*eta*(1-2*eta) := Rat.le_trans ha hb
  exact Rat.le_of_mul_le_mul_right hh hpos

-- Inverse-odds step: p is the parent vacancy; a is its weighted addable-edge odds.
-- t is the ideal vacancy before the small loss of available child ports.
theorem induction_close (p t q a eta : Rat)
    (hp : 0 ≤ p) (ha : 0 ≤ a) (_ht : 0 ≤ t)
    (hη : 0 ≤ eta) (hη' : 4*eta ≤ 1)
    (htdef : (1+a)*t = 1) (hq : (1-2*eta)*q = t)
    (h : (1+(1-2*eta)*a)*p ≤ 1) : p ≤ q := by
  have hpos : 0 < 1+a := by grind
  have hpos' : 0 < 1-2*eta := by grind
  have h1 : (1+a)*((1-2*eta)*p) ≤ 1 := by
    have hh := Rat.mul_nonneg (show 0 ≤ 2*eta by grind) hp
    grind
  have h2 : (1+a)*((1-2*eta)*p) ≤ (1+a)*t := by grind
  have h3 := Rat.le_of_mul_le_mul_left h2 hpos
  have h4 : (1-2*eta)*p ≤ (1-2*eta)*q := by grind
  exact Rat.le_of_mul_le_mul_left h4 hpos'

#print axioms blocking_budget
#print axioms induction_close
end CompressedLayer94
