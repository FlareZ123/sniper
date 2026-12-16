import Std

namespace ClusterNoImport19

/-- The gap-rank coupling uses cumulative masses and the cursor index. -/
def gapCount (passive : Bool) (mass cursor cut : Nat) : Nat :=
  if cursor ≤ cut then mass + (cut - cursor) + (if passive then 1 else 0) else 0

theorem gap_monotone (passive : Bool) (a b c d i : Nat)
    (hm : b ≤ a) (hc : c ≤ d) :
    gapCount passive b d i ≤ gapCount passive a c i := by
  unfold gapCount
  by_cases hd : d ≤ i
  · have hci : c ≤ i := Nat.le_trans hc hd
    simp only [if_pos hd, if_pos hci]
    omega
  · simp only [if_neg hd, Nat.zero_le]

/-- The same left-ranked gap in two cumulative arrays has its earlier cut
    in the array with at least as many gaps at every cut. -/
theorem selected_cut (rank j k : Nat) (a b : Nat → Nat)
    (hdom : ∀ i, b i ≤ a i) (hj : ∀ i, i < j → a i < rank)
    (hk : rank ≤ b k) : j ≤ k := by
  by_cases h : j ≤ k
  · exact h
  · have hlt : k < j := by omega
    have h1 := hj k hlt
    have h2 := hdom k
    omega

/-- Removing the first high subtracts one from every positive cumulative mass. -/
theorem deletion_monotone (a b : Nat) (h : b ≤ a) : b - 1 ≤ a - 1 := by omega

/-- Reinserting a pair at an earlier cut preserves cumulative mass order. -/
theorem birth_monotone (a b j k i : Nat) (hm : b ≤ a) (hk : j ≤ k) :
    b - 1 + (if k ≤ i then 2 else 0) ≤ a - 1 + (if j ≤ i then 2 else 0) := by
  split <;> split <;> omega

theorem import_monotone (a b j k i : Nat) (hm : b ≤ a) (hk : j ≤ k) :
    b + (if k ≤ i then 2 else 0) ≤ a + (if j ≤ i then 2 else 0) := by
  split <;> split <;> omega

/-- A suspended frame's eventual total number of exports. -/
theorem frame_balance (u e d h : Nat) (eq : h + d = 1 + u + 2*e) (hz : h = 0) :
    d = 1 + u + 2*e := by omega

/-- The terminal stack of incomplete frames has one fewer incomplete edge. -/
theorem tree_cut_slots (r h a : Nat) (hr : 1 ≤ h) (hh : h ≤ r)
    (he : a + (h-1) = r-1) : a = r-h := by omega

/-- Length and export identity for a complete no-import block. -/
theorem complete_length (r u d : Nat) (h : d = u+r) :
    r+u+d = 2*(u+r) := by omega

/-- Earlier openings have already taken at most their full local lengths. -/
theorem capacity_bound (m elapsed spent : Nat) (h : elapsed ≤ 2*spent) :
    m + elapsed ≤ m + 2*spent := by omega

/-- Scalar bound used to compare the augmented matching tail at m=1. -/
theorem ratio_bound (u d : Nat) : 2*u+1 ≤ 2*(u+d+1) := by omega

/-- The binomial coefficient factor in the extremal count is bounded
    factorwise, not through an asymptotic approximation. -/
theorem factorial_ratio_factor (v j : Nat) : 2*v+j ≤ 2*(v+j) := by omega

#print axioms gap_monotone
#print axioms selected_cut
#print axioms deletion_monotone
#print axioms birth_monotone
#print axioms import_monotone
#print axioms frame_balance
#print axioms tree_cut_slots
#print axioms complete_length
#print axioms capacity_bound
#print axioms ratio_bound
#print axioms factorial_ratio_factor

end ClusterNoImport19
