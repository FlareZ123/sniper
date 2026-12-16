import Std
namespace UnambiguousCircuitAgent29

/-- The suffix sets at every cut except between the swapped labels are unchanged. -/
theorem swap_cut_coeff (a b x : Nat) (tail : Nat → Nat) :
    ((if x = a then 1 else 0) + ((if x = b then 1 else 0) + tail x)) =
    ((if x = b then 1 else 0) + ((if x = a then 1 else 0) + tail x)) := by
  omega

/-- The new middle suffix can be created by one addition, with no repeated input. -/
theorem new_suffix_binary (a : Nat) (tail : Nat → Nat)
    (hzero : tail a = 0) (hbin : ∀ x, tail x ≤ 1) :
    ∀ x, (if x = a then 1 else 0) + tail x ≤ 1 := by
  intro x
  by_cases hx : x = a
  · subst x; simp [hzero]
  · simp [hx, hbin x]

/-- Disjoint children yield a disjoint sum. -/
theorem combine_binary (a b : Nat → Nat)
    (ha : ∀ x, a x ≤ 1) (hb : ∀ x, b x ≤ 1)
    (hd : ∀ x, a x = 0 ∨ b x = 0) : ∀ x, a x + b x ≤ 1 := by
  intro x
  rcases hd x with h | h <;> simp [h, ha x, hb x]

/-- If the four weak incidence comparisons give opposite relative orders,
    monotonicity forces equality at both sample coordinates. -/
theorem boundary_equalities (f1 f2 g1 g2 y1 y2 : Int)
    (hmon : f1 - f2 ≤ g1 - g2)
    (h11 : y1 ≤ f1) (h21 : f2 ≤ y1)
    (h12 : g1 ≤ y2) (h22 : y2 ≤ g2) :
    f1 = f2 ∧ f1 = y1 ∧ g1 = g2 ∧ g1 = y2 := by
  omega

/-- Two distinct parallel lines or one nonconstant difference cannot vanish
    at both distinct coordinates.  The caller supplies strict monotonicity. -/
theorem no_diagonal_at_distinct_samples (f1 f2 g1 g2 y1 y2 : Int)
    (hstrict : f1 - f2 < g1 - g2 ∨ f1 - f2 = g1 - g2 ∧ f1 ≠ f2)
    (h11 : y1 ≤ f1) (h21 : f2 ≤ y1)
    (h12 : g1 ≤ y2) (h22 : y2 ≤ g2) : False := by
  rcases hstrict with h | ⟨h, hne⟩
  · omega
  · omega

#print axioms swap_cut_coeff
#print axioms new_suffix_binary
#print axioms combine_binary
#print axioms boundary_equalities
#print axioms no_diagonal_at_distinct_samples
end UnambiguousCircuitAgent29
