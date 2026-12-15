import Std

namespace DaoMultipleBmy32Audit

def penalty8 (k : Nat) : Nat :=
  if k = 2 then 351 else if k = 3 then 648 else 8 * (33*k-36)

theorem pair_penalty_bound (k : Nat) (hk : k ≥ 2) :
    penalty8 k ≤ 264*(k-1)+120 := by
  unfold penalty8
  split <;> try omega
  split <;> omega

theorem double_quadruple_penalty (k l : Nat) (hk : k ≥ 2) (hl : l ≥ 2) :
    penalty8 k + penalty8 l + 312 ≤ 8*69+264*(k+l-2) := by
  have h1 := pair_penalty_bound k hk
  have h2 := pair_penalty_bound l hl
  omega

theorem double_tangent_euler_loss (k l : Nat) (hk : k ≥ 2) (hl : l ≥ 2) :
    12*(k+l+4)-46+1 = 27+12*(k+l-2) := by omega

theorem triple_euler_loss : 36-28+1 = 9 := by decide

theorem triple_bmy_net : 3*(8+1)-2*2*3 = 15 := by decide

theorem quadruple_bmy_net : 3*(26+1)-12 = 69 := by decide

theorem split_line_cost : 7+4-2 = 9 := by decide

theorem log_square_margin : 1587-6*96 = 1011 := by decide

theorem both_unit_relaxed_contact (k : Nat) (he : k%2=0) (hlo : k≥4) (hhi : k≤8) :
    1 ≤ k/2-1 ∧ k/2-1 ≤ 4 ∧ (k/2-1)+1 = k/2 := by omega

theorem order_two_relaxation : 2/2-1=0 := by decide

theorem at_most_one_high_contact (k l : Nat) (h : k=2 ∨ l=2) :
    (if k>2 then 1 else 0)+(if l>2 then 1 else 0) ≤ 1 := by
  rcases h with hk | hl
  · subst k
    by_cases hlt : l > 2 <;> simp [hlt]
  · subst l
    by_cases hlt : k > 2 <;> simp [hlt]

#print axioms pair_penalty_bound
#print axioms double_quadruple_penalty
#print axioms double_tangent_euler_loss
#print axioms triple_euler_loss
#print axioms triple_bmy_net
#print axioms quadruple_bmy_net
#print axioms split_line_cost
#print axioms log_square_margin
#print axioms both_unit_relaxed_contact
#print axioms order_two_relaxation
#print axioms at_most_one_high_contact

end DaoMultipleBmy32Audit
