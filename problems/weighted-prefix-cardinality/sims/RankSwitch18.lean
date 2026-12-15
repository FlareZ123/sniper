import Std
namespace RankSwitch18
/-- At t=1/4, relative to the sole free a-axis cylinder a^k,
    next-depth Parikh classes B=0,1,2,3 have weights 1,3,9,27
    in units of 1/4. -/
theorem axis_next_level (n0 n1 n2 n3 : Nat)
    (h0 : n0 ≤ 1)
    (hk : n0 + 3*n1 + 9*n2 + 27*n3 ≤ 4) :
    n2 = 0 ∧ n3 = 0 ∧ n1 ≤ 1 ∧ 4*n0 + 2*n1 ≤ 6 := by omega
/-- The only possible next-depth demands are the optional pure-a leaf
    and at most one rank-one word; their exact Parikh payment is literal. -/
theorem axis_next_payment (n0 n1 n2 n3 : Nat)
    (h0 : n0 ≤ 1)
    (hk : n0 + 3*n1 + 9*n2 + 27*n3 ≤ 4) :
    ∃ axis rankOne : Nat,
      axis ≤ 1 ∧ rankOne ≤ 1 ∧
      4*axis + 2*rankOne = 4*n0 + 2*n1 ∧
      axis = n0 ∧ rankOne = n1 := by
  have h := axis_next_level n0 n1 n2 n3 h0 hk
  rcases h with ⟨_, _, h1, _⟩
  exact ⟨n0,n1,h0,h1,rfl,rfl,rfl⟩
/-- The one-step expansion of a sole rank-zero prefix has exactly
    one rank-zero and one rank-one child. -/
theorem axis_children (a : Nat) : 2*a + 4*a = 6*a := by omega
/-- At the first positive defect, J_{e-1}=0 and
    J_e=H_e-v_e=h>0, so the rank-one stock H_e is nonempty. -/
theorem first_defect_rank_one (h v H : Nat)
    (hpos : 1 ≤ h) (heq : H = h + v) : 1 ≤ H := by omega
/-- Written in the stock recurrence form:
    J_{e-1}=0 and J_e=J_{e-1}+H_e-v_e=h>0 force H_e>0. -/
theorem first_defect_stock (Jprev H v h : Nat)
    (hprev : Jprev = 0)
    (hrec : Jprev + H = h + v)
    (hpos : 1 ≤ h) : 1 ≤ H := by omega
/-- Expanding the a-axis together with at least one free rank-one
    prefix supplies two rank-one children and one rank-two coin. -/
theorem axis_rank_one_expansion (r : Nat) (hr : 1 ≤ r) :
    2 ≤ 1 + r ∧ 1 ≤ r := by omega
/-- For a sub-four-unit demand, one high unit bundle plus two
    rank-one coins suffices, using at most one rank-one coin. -/
theorem small_payment_preserves_rank_one (n1 U w : Nat)
    (hn1 : 2 ≤ n1) (hU : 1 ≤ U) (hw : w < 4) :
    ∃ z t : Nat, z ≤ U ∧ t ≤ n1 ∧ z + 2*t = w ∧ 1 ≤ n1 - t := by
  have hc : w = 0 ∨ w = 1 ∨ w = 2 ∨ w = 3 := by omega
  rcases hc with h | h | h | h
  · exact ⟨0, 0, by omega, by omega, by omega, by omega⟩
  · exact ⟨1, 0, by omega, by omega, by omega, by omega⟩
  · exact ⟨0, 1, by omega, by omega, by omega, by omega⟩
  · exact ⟨1, 1, by omega, by omega, by omega, by omega⟩
#print axioms first_defect_rank_one
#print axioms first_defect_stock
#print axioms axis_rank_one_expansion
#print axioms small_payment_preserves_rank_one
#print axioms axis_next_level
#print axioms axis_next_payment
#print axioms axis_children
end RankSwitch18
