import Std
set_option autoImplicit false
set_option warningAsError true
namespace PairBudget108

-- A finite quadratic maximum with upper bound t yields the Cauchy bound.
-- Here v is the tested potential drop, q its total energy.
theorem cauchy_from_variational (v q t : Rat) (ht : 0 < t)
    (hq : 0 ≤ q) (h : ∀ a : Rat, 2*a*v-a*a*q ≤ t) :
    v*v ≤ t*q := by
  by_cases hv : v = 0
  · subst v
    have h0 := Rat.mul_nonneg (Rat.le_of_lt ht) hq
    grind
  · let a := t/v
    have hs : a*v = t := Rat.div_mul_cancel hv
    have h1 := h a
    have hp : 0 ≤ v*v := by
      rcases Rat.nonneg_total v with hpos | hneg
      · exact Rat.mul_nonneg hpos hpos
      · have hh := Rat.mul_nonneg hneg hneg
        grind
    have h2 := Rat.mul_le_mul_of_nonneg_left h1 hp
    have he : v*v*(2*a*v-a*a*q) = 2*(a*v)*(v*v)-(a*v)*(a*v)*q := by grind
    rw [he, hs] at h2
    have h4 : 0 ≤ t*(t*q-v*v) := by grind
    apply Classical.byContradiction
    intro hn
    have hneg : t*q-v*v < 0 := by grind
    have hh := (Rat.mul_neg_iff_of_pos_left ht).2 hneg
    grind

-- Exact mask budget: s is a certified lower bound for the Schur correction.
theorem mask_budget (v a c s t : Rat) (ht : 0 < t)
    (hc : s ≤ c) (h : v*v ≤ t*(a-c)) :
    t*s ≤ t*a-v*v := by
  have hh := Rat.mul_le_mul_of_nonneg_left hc (Rat.le_of_lt ht)
  grind

-- The scaled bound is stronger than the unscaled additive budget whenever
-- the wired baseline is positive and no greater than the target.
theorem scaled_tighter (r t : Rat) (hr : 0 ≤ r) (ht : r ≤ t) :
    0 ≤ r*(t-r) ∧ r*(t-r) ≤ t*(t-r) := by
  have h0 : 0 ≤ t-r := by grind
  have h1 := Rat.mul_nonneg hr h0
  have h2 := Rat.mul_le_mul_of_nonneg_right ht h0
  grind

-- If a mask cost is at least the sum of per-stub lower bounds, then the
-- total lower bound survives arbitrary repeated singleton masks.
theorem sum_lower (xs : List (Rat × Rat)) (h : ∀ p ∈ xs, p.2 ≤ p.1) :
    (xs.map Prod.snd).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have hx := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons,List.sum_cons]
    grind

#print axioms cauchy_from_variational
#print axioms mask_budget
#print axioms scaled_tighter
#print axioms sum_lower
end PairBudget108
