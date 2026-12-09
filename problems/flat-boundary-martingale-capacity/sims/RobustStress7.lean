import Std

namespace RobustStress7

def k (tau r u : Rat) : Rat := (if 0 ≤ r-u then r-u else 0) - (if 0 ≤ (1-tau)*r-u then (1-tau)*r-u else 0)

theorem k_bounds (tau r u : Rat) (ht0 : 0 ≤ tau) (ht1 : tau ≤ 1)
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (hu0 : 0 ≤ u) (hu1 : u ≤ 1) :
    0 ≤ k tau r u ∧ k tau r u ≤ tau*r ∧ k tau r u ≤ tau ∧
      k tau r u ≤ 1-u := by
  have htr := Rat.mul_nonneg ht0 hr0
  have htrle := Rat.mul_nonneg ht0 (show 0 ≤ 1-r by grind)
  have hbase : (1-tau)*r-u ≤ r-u := by grind
  unfold k
  by_cases h : 0 ≤ r-u
  · rw [if_pos h]
    by_cases h' : 0 ≤ (1-tau)*r-u
    · rw [if_pos h']
      grind
    · rw [if_neg (show ¬ 0 ≤ (1-tau)*r-u by grind)]
      grind
  · rw [if_neg (show ¬ 0 ≤ r-u by grind), if_neg (show ¬ 0 ≤ (1-tau)*r-u by grind)]
    grind

theorem k_endpoint (tau u : Rat) (ht0 : 0 ≤ tau) (ht1 : tau ≤ 1)
    (hu0 : 0 ≤ u) (hu1 : u ≤ 1) : k tau 1 u = (if tau ≤ 1-u then tau else 1-u) := by
  unfold k
  rw [if_pos (show 0 ≤ 1-u by grind)]
  by_cases h : 0 ≤ (1-tau)*1-u
  · rw [if_pos h, if_pos (show tau ≤ 1-u by grind)]
    grind
  · rw [if_neg (show ¬ 0 ≤ (1-tau)*1-u by grind), if_neg (show ¬ tau ≤ 1-u by grind)]
    grind

theorem k_zero (tau r u : Rat) (ht0 : 0 ≤ tau) (hr0 : 0 ≤ r) (hru : r ≤ u) :
    k tau r u = 0 := by
  have htr := Rat.mul_nonneg ht0 hr0
  unfold k
  split <;> split <;> grind

theorem collar_positive (a c t : Rat) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (ht : 0 ≤ t) (hct : c*t ≤ a/2) :
    a-c*t ≥ a/2 := by grind

theorem absorb_error (eps c delta err : Rat) (he : 0 ≤ eps) (hc : 0 ≤ c)
    (hd : 0 ≤ delta) (h : err ≤ eps*c*delta/2) :
    eps*c*delta-err ≥ eps*c*delta/2 := by grind

#print axioms k_bounds
#print axioms k_endpoint
#print axioms k_zero
#print axioms collar_positive
#print axioms absorb_error
end RobustStress7
