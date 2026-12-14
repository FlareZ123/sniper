import Std

namespace RankGap115

/-- The transformation taking x to x^2 in the contrast variable. -/
theorem contrast_square (v : Rat) (h : 1+v*v ≠ 0) :
    (1+v*v)*(2*v/(1+v*v)) = 2*v := by
  grind

/-- Algebra of the normalized two-copy minimum inequality. -/
theorem minimum_factor (b t k : Rat) :
    (1+b*t)^2-(1+b*(t*t+k*t)) = b*t*(2+(b-1)*t-k) := by
  grind

/-- A rank-gap deficit cannot satisfy the normalized recurrence at an interior minimum. -/
theorem interior_contradiction (b t k : Rat)
    (hb : 0 < b) (hk : 2 <= k) (hbk : b < k-1)
    (ht : 0 < t) (ht1 : t < 1)
    (hrec : 0 <= (1+b*t)^2-(1+b*(t*t+k*t))) : False := by
  rw [minimum_factor] at hrec
  have hbt : 0 < b*t := Rat.mul_pos hb ht
  have hfactor : 0 <= 2+(b-1)*t-k := by
    by_cases hn : 0 <= 2+(b-1)*t-k
    · exact hn
    · exfalso
      have hneg : 2+(b-1)*t-k < 0 := by grind
      have hh := (Rat.mul_neg_iff_of_pos_left hbt).2 hneg
      grind
  by_cases h : b <= 1
  · have hh := Rat.mul_le_mul_of_nonneg_left (show b-1 <= 0 by grind) (show 0 <= t by grind)
    have he : b < 1 ∨ 2 < k := by grind
    rcases he with he | he
    · have hhh := (Rat.mul_neg_iff_of_pos_right ht).2 (show b-1 < 0 by grind)
      grind
    · grind
  · have hh := Rat.mul_pos (show 0 < b-1 by grind) (show 0 < 1-t by grind)
    have he : (b-1)*(1-t) = b-1-(b-1)*t := by grind
    grind

#print axioms contrast_square
#print axioms minimum_factor
#print axioms interior_contradiction
end RankGap115
