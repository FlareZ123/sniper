import Std

namespace FixedPartitionAgent1

theorem duplicate_le_missing (m missing singleton repeated uses : Nat)
    (labels : missing + singleton + repeated = m)
    (cells : singleton + uses = m) (multiple : 2 * repeated ≤ uses) :
    repeated ≤ missing := by omega

theorem majority_account (E s single dup missingMass : Rat)
    (htri : s ≤ E + single + dup)
    (hs : single + missingMass ≤ E)
    (hd : dup ≤ missingMass) : s ≤ 2 * E := by grind

theorem sq_le (s : Rat) (h0 : 0 ≤ s) (h1 : s ≤ 1) : s*s ≤ s := by
  have h := Rat.mul_le_mul_of_nonneg_right h1 h0
  simpa [Rat.one_mul] using h

theorem perturbation_bound (L b s D : Rat)
    (hL : 0 ≤ L) (hb : 0 ≤ b) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hSD : s ≤ 2*D) : (L*b)*(s*s) ≤ (L*b)*(2*D) := by
  apply Rat.mul_le_mul_of_nonneg_left _ (Rat.mul_nonneg hL hb)
  exact Rat.le_trans (sq_le s hs hs1) hSD

theorem near_optimal_impurity (c b D gap error tau : Rat)
    (hc : 0 < c) (hgap : c*D ≤ gap) (hnear : gap ≤ tau+2*error)
    (htau : tau ≤ c*(b/128)) (herr : 2*error ≤ c*(b/128)) :
    D ≤ b/64 := by
  apply Rat.le_of_mul_le_mul_left _ hc
  have h : c*D ≤ c*(b/128)+c*(b/128) := by grind
  have he : c*(b/128)+c*(b/128) = c*(b/64) := by
    rw [← Rat.mul_add]
    congr 1
    grind
  exact he ▸ h

theorem witness_survives (b D r weighted residual : Rat)
    (hb : 0 < b) (hD : D ≤ b/32)
    (hw : weighted ≥ b/4-2*D) (he : r ≤ b/32)
    (hr : residual ≥ weighted-r) : residual/2 > b/16 := by grind

#print axioms duplicate_le_missing
#print axioms majority_account
#print axioms sq_le
#print axioms perturbation_bound
#print axioms near_optimal_impurity
#print axioms witness_survives
end FixedPartitionAgent1
