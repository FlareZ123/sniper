import Std

namespace TaggedThreeAll39

-- The degree-sum optimisation: splitting a degree into a new leading
-- degree-one factor and reducing an old entry increases the weighted sum.
theorem split_gain (t i : Nat) (hi : i < t) (old new : Nat)
    (h : new + 2^i = old + 2^t) : old < new := by
  have hpow : 2^i < 2^t := Nat.pow_lt_pow_right (by decide) hi
  omega

theorem h3_budget (m : Nat) (hm : 8 ≤ m) : m + 6 ≤ 2*m+1 := by omega

theorem h2_budget (m : Nat) (hm : 1 ≤ m) : m - 1 + 2 ≤ m+1 := by omega

-- The n=4m parameterization makes every bound linear.
theorem cyclic_rank_two_budget (m D : Nat) (hD : 4*m + (m+1) < D)
    (hfree : D ≤ 8*m-4-(3*m-2)) : False := by omega

theorem one_linear_rank_one_budget (m D cost : Nat)
    (hm : 8 ≤ m) (hD : 5*m+1 < D)
    (hbase : D+cost ≤ 6*m-3) (hnonscalar : 2*m-2 ≤ cost) : False := by omega

theorem no_linear_large_single (m D cost : Nat)
    (hm : 8 ≤ m) (hD : 5*m+1 < D)
    (hbase : D+cost ≤ 8*m-4) (hlarge : 3*m-4 ≤ cost) : False := by omega

theorem no_linear_pair_budget (m D cost : Nat)
    (hm : 8 ≤ m) (hD : 5*m+1 < D)
    (hbase : D+cost ≤ 8*m-4)
    (hpair : 3*m-3 ≤ cost ∨ 4*m-5 ≤ cost) : False := by omega

theorem rank_one_pair_same_functional (n d m : Nat)
    (hn : n=4*m) (hm : 8 ≤ m) (hd : d+2 ≤ n)
    (hd' : d ≤ m) :
    n-d-2 - (m-d+1) = 3*m-3 := by
  -- Need d<=m so the middle subtraction does not truncate.
  omega

-- If d>=3, a completely free row in dimension d gives exactly 4 times
-- an odd integer when the other two rows are independent.
theorem free_row_count (q : Nat) (hq : 1 ≤ q) :
    ∃ a : Nat, 2^(q+2)-4 = 4*(2*a+1) := by
  obtain ⟨k, rfl⟩ : ∃ k, q = k+1 := ⟨q-1, by omega⟩
  refine ⟨2^k-1, ?_⟩
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  simp only [Nat.pow_succ]
  omega

theorem equality_budget (n Q s v D : Nat) (hs : s + Q < n) (hv : v ≤ 1)
    (hl : n*(v+1) ≤ D+s)
    (h0 : v=0 → D≤Q) (h1 : v=1 → D≤n+Q) : False := by
  have hv' : v=0 ∨ v=1 := by omega
  rcases hv' with rfl | rfl
  · simp at hl
    have := h0 rfl
    omega
  · simp at hl
    have := h1 rfl
    omega

#print axioms split_gain
#print axioms h3_budget
#print axioms h2_budget
#print axioms cyclic_rank_two_budget
#print axioms one_linear_rank_one_budget
#print axioms no_linear_large_single
#print axioms no_linear_pair_budget
#print axioms rank_one_pair_same_functional
#print axioms free_row_count
#print axioms equality_budget
end TaggedThreeAll39
