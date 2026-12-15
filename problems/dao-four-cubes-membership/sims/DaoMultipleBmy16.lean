import Std

namespace DaoMultipleBmy16

def penalty8 (k : Nat) : Nat :=
  if k = 2 then 351 else if k = 3 then 648 else 8 * (33*k-36)

theorem pair_penalty_bound (k : Nat) (hk : k ≥ 2) :
    penalty8 k ≤ 264*(k-1)+120 := by
  unfold penalty8
  split <;> try omega
  split <;> omega

theorem double_quadruple_penalty (k l : Nat) (hk : k ≥ 2) (hl : l ≥ 2) :
    penalty8 k + penalty8 l + 39*8 ≤ 69*8+264*(k+l-2) := by
  have h1 := pair_penalty_bound k hk
  have h2 := pair_penalty_bound l hl
  omega

theorem triple_boundary_net : 3*(8+1)-2*2*3 = 15 := by decide

theorem quadruple_boundary_net : 3*(26+1)-12 = 69 := by decide

theorem split_line_cost : 7+4-2 = 9 := by decide

theorem weighted_pair_order (a : Nat) (ha : a ≥ 1) : 3*a ≥ 3 := by omega

theorem smooth_double_support (m : Nat) (h : 2*m = m+1) : m=1 := by omega

theorem double_quadruple_model (k a : Nat) (h : k=2*a) (ha : a≥1) (hb : a≤4) :
    k%2=0 ∧ k≤8 ∧ (k>2 → 1≤a-1 ∧ a-1≤4) := by omega

theorem line_budget_relaxation (a b : Nat) (ht : a=1 ∨ b=1) :
    (if a>1 then 1 else 0)+(if b>1 then 1 else 0) ≤ 1 := by
  split <;> split <;> omega

theorem log_square_positive (loss : Nat) (h : loss ≤ 6*96) : 1587 > loss := by omega

#print axioms pair_penalty_bound
#print axioms double_quadruple_penalty
#print axioms triple_boundary_net
#print axioms quadruple_boundary_net
#print axioms split_line_cost
#print axioms weighted_pair_order
#print axioms smooth_double_support
#print axioms double_quadruple_model
#print axioms line_budget_relaxation
#print axioms log_square_positive

end DaoMultipleBmy16
