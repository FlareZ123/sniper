import Std
set_option warningAsError true

namespace MinEdgeCoverage106

/-- The six residual multicyclic cells below the 20-edge frontier. -/
def predecessor (n k : Nat) : Prop :=
  (n = 15 ∧ (k = 3 ∨ k = 4 ∨ k = 5)) ∨
  (n = 16 ∧ (k = 3 ∨ k = 4)) ∨ (n = 17 ∧ k = 3)

/-- The exact frontier of the four remaining orders. -/
def frontier (n k : Nat) : Prop :=
  (n = 15 ∧ k = 6) ∨ (n = 16 ∧ k = 5) ∨
  (n = 17 ∧ k = 4) ∨ (n = 18 ∧ k = 3)

/-- Exhaustive arithmetic split after excluding small order, degree <= 8,
    and vertex cover <= 5. k is the connected cycle rank. -/
theorem residual_partition (n m a k : Nat)
    (hn : 13 ≤ n) (hm : m ≤ 20) (ha : 9 ≤ a)
    (hc : a + 6 ≤ n) (hk : k + n = m + 1) :
    15 ≤ n ∧ n ≤ 21 ∧
    (k ≤ 2 ∨ predecessor n k ∨ frontier n k) := by
  simp only [predecessor, frontier]
  omega

/-- Every residual predecessor cell has m <= 19. -/
theorem predecessor_bound (n m k : Nat) (h : predecessor n k)
    (hk : k + n = m + 1) : m ≤ 19 := by
  simp only [predecessor] at h
  omega

/-- Every residual frontier cell has exactly 20 edges. -/
theorem frontier_bound (n m k : Nat) (h : frontier n k)
    (hk : k + n = m + 1) : m = 20 := by
  simp only [frontier] at h
  omega

/-- Three of the frontier cells are precisely in A66's box/matrix range;
    the last is the order-18 rank-three cell. -/
theorem frontier_split (n a k : Nat) (h : frontier n k)
    (ha : 9 ≤ a) (hc : a + 6 ≤ n) :
    (n = 15 ∧ a = 9) ∨
    (n = 16 ∧ (a = 9 ∨ a = 10)) ∨
    (n = 17 ∧ (a = 9 ∨ a = 10 ∨ a = 11)) ∨
    (n = 18 ∧ k = 3 ∧ 9 ≤ a ∧ a ≤ 12) := by
  simp only [frontier] at h
  omega

/-- Conditional assembly, with each analytic/computational bridge explicit.
    This is a scope theorem, not an assertion of the hypotheses by Lean. -/
theorem connected_assembly
    (stable : Nat → Nat → Nat → Nat → Prop)
    (smallOrder : ∀ n m a k, n ≤ 12 → stable n m a k)
    (smallAlpha : ∀ n m a k, 13 ≤ n → m ≤ 20 → a ≤ 8 → stable n m a k)
    (smallCover : ∀ n m a k, 13 ≤ n → m ≤ 20 → n ≤ a + 5 → stable n m a k)
    (lowRank : ∀ n m a k, 15 ≤ n → n ≤ 21 → m ≤ 20 → 9 ≤ a → a + 6 ≤ n → k ≤ 2 → stable n m a k)
    (earlier : ∀ n m a k, predecessor n k → m ≤ 19 → 9 ≤ a → a + 6 ≤ n → stable n m a k)
    (middle : ∀ n m a k, 15 ≤ n → n ≤ 17 → m = 20 → 9 ≤ a → a + 6 ≤ n → stable n m a k)
    (last : ∀ n m a k, n = 18 → m = 20 → k = 3 → 9 ≤ a → a ≤ 12 → stable n m a k)
    (n m a k : Nat) (hm : m ≤ 20) (hk : k+n=m+1) : stable n m a k := by
  by_cases hn : n ≤ 12
  · exact smallOrder n m a k hn
  have hn' : 13 ≤ n := by omega
  by_cases ha : a ≤ 8
  · exact smallAlpha n m a k hn' hm ha
  have ha' : 9 ≤ a := by omega
  by_cases hc : n ≤ a+5
  · exact smallCover n m a k hn' hm hc
  have hc' : a+6 ≤ n := by omega
  obtain ⟨hl,hu,hr⟩ := residual_partition n m a k hn' hm ha' hc' hk
  rcases hr with h | h | h
  · exact lowRank n m a k hl hu hm ha' hc' h
  · exact earlier n m a k h (predecessor_bound n m k h hk) ha' hc'
  · have he := frontier_bound n m k h hk
    by_cases h17 : n ≤ 17
    · exact middle n m a k hl h17 he ha' hc'
    · simp only [frontier] at h
      exact last n m a k (by omega) he (by omega) ha' (by omega)

theorem member_le_sum (e : Nat) (es : List Nat) (h : e ∈ es) : e ≤ es.sum := by
  induction es with
  | nil => simp at h
  | cons a as ih =>
    simp only [List.mem_cons, List.sum_cons] at h ⊢
    rcases h with rfl | hm
    · omega
    · have h' := ih hm
      omega

/-- Component factorization reduces a right-half-plane root to one factor. -/
theorem component_reduction (bad : List Nat → Prop)
    (factor : ∀ es, bad es → ∃ e ∈ es, bad [e])
    (lower : ∀ e, bad [e] → 21 ≤ e)
    (es : List Nat) (h : bad es) : 21 ≤ es.sum := by
  obtain ⟨e,he,hb⟩ := factor es h
  exact Nat.le_trans (lower e hb) (member_le_sum e es he)

#print axioms residual_partition
#print axioms predecessor_bound
#print axioms frontier_bound
#print axioms frontier_split
#print axioms connected_assembly
#print axioms member_le_sum
#print axioms component_reduction

end MinEdgeCoverage106
