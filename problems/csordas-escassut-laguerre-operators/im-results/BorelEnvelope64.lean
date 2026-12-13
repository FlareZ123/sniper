import Std
namespace BorelEnvelope64

-- Each positive/negative normalized factorial quotient is a product of
-- factors in [0,1]; this checks the inductive multiplication step.
theorem unit_product (a b : Rat) (ha : 0 <= a) (ha' : a <= 1)
    (hb : 0 <= b) (hb' : b <= 1) : 0 <= a*b ∧ a*b <= 1 := by
  constructor
  · exact Rat.mul_nonneg ha hb
  · calc
      a*b <= 1*b := Rat.mul_le_mul_of_nonneg_right ha' hb
      _ = b := by grind
      _ <= 1 := hb'

theorem positive_index_step (r j : Nat) : r <= r+j+1 := by omega

theorem negative_index_step (r j : Nat) (h : j <= r) :
    r-j <= r ∧ r-j+j = r := by omega

-- The exact difference of squared moduli of a conjugate pair at heights
-- y+a and y-a; positivity is what shrinks a horizontal zero strip.
theorem pair_height_difference (x y a v : Rat) :
    (x*x+(y+a-v)*(y+a-v))*(x*x+(y+a+v)*(y+a+v))
    -(x*x+(y-a-v)*(y-a-v))*(x*x+(y-a+v)*(y-a+v))
    = 8*y*a*(x*x+y*y+a*a-v*v) := by grind

theorem pair_height_positive (x y a v : Rat) (hy : 0 < y)
    (ha : 0 < a) (h : v*v < y*y+a*a) :
    0 < 8*y*a*(x*x+y*y+a*a-v*v) := by
  have hx : 0 <= x*x := by
    by_cases h : 0 <= x
    · exact Rat.mul_nonneg h h
    · have hnx : 0 <= -x := by grind
      have hh := Rat.mul_nonneg hnx hnx
      grind
  have hinner : 0 < x*x+y*y+a*a-v*v := by grind
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by decide : (0:Rat) < 8) hy) ha) hinner

-- Choosing the orientation of a real symbol prevents exponential cancellation.
theorem no_drift_cancellation (b e c : Rat) (hb : 0 < b)
    (he : 0 <= e) (hc : 0 <= c) : 0 < b+c*e := by
  have hh := Rat.mul_nonneg hc he
  grind

theorem origin_survival_bound (r d h n : Nat) (hm : 2+n <= r+d+h) :
    n <= r+d+h-2 := by omega

-- Deficit of the derivative index, possibly of either sign.
theorem derivative_index (m k h J : Int) (hJ : J = m+k) :
    m-(J-h) = h-k := by omega

-- A large total anchored mass cannot be supplied by a bounded near head
-- and a bounded Gaussian if the far part stays below the chosen heat mass.
theorem mass_threshold (S g n far heat cap : Rat)
    (hS : S = g+n+far) (hg : g < heat) (hn : n <= cap)
    (hbig : heat+cap+heat+1 <= S) : heat+1 < far := by grind

#print axioms unit_product
#print axioms positive_index_step
#print axioms negative_index_step
#print axioms pair_height_difference
#print axioms pair_height_positive
#print axioms no_drift_cancellation
#print axioms origin_survival_bound
#print axioms derivative_index
#print axioms mass_threshold
end BorelEnvelope64
