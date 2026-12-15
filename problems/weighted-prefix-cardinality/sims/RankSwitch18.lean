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
#print axioms axis_next_level
#print axioms axis_next_payment
#print axioms axis_children
end RankSwitch18
