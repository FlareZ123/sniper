import Std

set_option warningAsError true

namespace AnnularCritic

-- Algebra of the lower block estimate. Use a normalized discrepancy e.
-- If (1+e)L >= c m - d, m <= a, a e = z,
-- then L >= c m - d - c z.
theorem lower_block (L c m a d e z : Rat)
    (hc : 0 ≤ c) (hm : 0 ≤ m) (ha : m ≤ a)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hz : a*e = z)
    (h : c*m-d ≤ (1+e)*L) : c*m-d-c*z ≤ L := by
  have ha0 : 0 ≤ a := Rat.le_trans hm ha
  have hz0 : 0 ≤ z := hz ▸ Rat.mul_nonneg ha0 he
  have hcz : 0 ≤ c*z := Rat.mul_nonneg hc hz0
  by_cases hh : c*m ≤ L
  · grind
  · have hh' : L ≤ c*m := by grind
    have h1 : e*L ≤ e*(c*m) := Rat.mul_le_mul_of_nonneg_left hh' he
    have h2 : m*e ≤ a*e := Rat.mul_le_mul_of_nonneg_right ha he
    have h3 : c*(m*e) ≤ c*(a*e) := Rat.mul_le_mul_of_nonneg_left h2 hc
    have h4 : e*L ≤ c*z := by
      calc
        e*L ≤ e*(c*m) := h1
        _ = c*(m*e) := by grind
        _ ≤ c*(a*e) := h3
        _ = c*z := by rw [hz]
    have h5 : (1+e)*L = L+e*L := by grind
    rw [h5] at h
    grind

-- Squared form of the backward radial speed floor.
theorem speed_floor_sq (r2 R2 b2 : Rat)
    (hr : 9*R2 ≤ 16*r2) (hb : 2*b2 ≤ R2) : r2 ≤ 9*(r2-b2) := by
  grind

-- A factor of at least 4/3 between successive size scales
-- preserves a four-times-last-scale sum bound.
theorem geometric_budget_step (s t total : Rat)
    (h : total ≤ 4*s) (hg : 4*s ≤ 3*t) : total+t ≤ 4*t := by
  grind

-- The deficit incurred by attaching an approximate inner optimum and
-- crossing an outer shell of length at most c*delta + error.
theorem shell_square_error (L c delta err : Rat)
    (hL : 0 ≤ L) (hc : 0 ≤ c) (hd : 0 ≤ delta) (_he : 0 ≤ err)
    (h : L ≤ c*delta+err) : L*L ≤ (c*delta+err)*(c*delta+err) := by
  have hpos : 0 ≤ c*delta+err := by
    have := Rat.mul_nonneg hc hd
    grind
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h hL)
    (Rat.mul_le_mul_of_nonneg_left h hpos)

-- A strictly larger latter half-wave has positive paired difference.
theorem pair_positive (a b : Rat) (h : a < b) : 0 < b-a := by grind

#print axioms lower_block
#print axioms speed_floor_sq
#print axioms geometric_budget_step
#print axioms shell_square_error
#print axioms pair_positive
end AnnularCritic
