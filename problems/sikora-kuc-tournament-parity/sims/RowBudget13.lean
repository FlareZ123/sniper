import Std

/-! Finite scalar bounds in row-budget threshold exclusion. -/
namespace RowBudget13

theorem minority_tail_term (p eta : Nat) (h : p ≤ eta) :
    p*p ≤ eta*p := Nat.mul_le_mul_right p h

theorem threshold_supply (minority distance thresholdMin : Nat)
    (h : 2*thresholdMin ≤ 2*minority+distance) :
    2*thresholdMin-distance ≤ 2*minority := by omega

theorem majority_correction (original switchRate : Nat)
    (h : switchRate ≤ 2*original) : original+switchRate ≤ 3*original := by omega

theorem mixed_difference_bound (a ap b bp : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hap : -1 ≤ ap ∧ ap ≤ 1)
    (hb : -1 ≤ b ∧ b ≤ 1) (hbp : -1 ≤ bp ∧ bp ≤ 1) :
    -4 ≤ (a-ap)*(b-bp) ∧ (a-ap)*(b-bp) ≤ 4 := by
  have fa : a = -1 ∨ a = 0 ∨ a = 1 := by omega
  have fap : ap = -1 ∨ ap = 0 ∨ ap = 1 := by omega
  have fb : b = -1 ∨ b = 0 ∨ b = 1 := by omega
  have fbp : bp = -1 ∨ bp = 0 ∨ bp = 1 := by omega
  rcases fa with rfl | rfl | rfl <;>
    rcases fap with rfl | rfl | rfl <;>
    rcases fb with rfl | rfl | rfl <;>
    rcases fbp with rfl | rfl | rfl <;> decide

theorem score_change_bound (d0 d1 cost : Nat)
    (h : d0 ≤ d1+cost) (hg : 2*d1 < d0) : d0 < 2*cost := by omega

theorem interaction_exponent (g gain loss : Nat)
    (hg : 4*gain ≥ g) (hl : 32*loss < g) : 8*loss < gain := by omega

#print axioms minority_tail_term
#print axioms threshold_supply
#print axioms majority_correction
#print axioms mixed_difference_bound
#print axioms score_change_bound
#print axioms interaction_exponent
end RowBudget13
