import Lean

namespace AbsentAxis8

def PairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def top (i : Nat) (mixed : Bool) : Nat := i + if mixed then 1 else 0

def pairMatches (f : Nat → Nat) (i j : Nat) (s u : Bool) : Prop :=
  PairEq (f i) (f (top i s)) (f j) (f (top j u))

-- If the first residue is separated from both low successors, stripping a
-- coordinate from a mixed first block (length at most two) preserves first
-- rank one exactly.
theorem separated_strip (f : Nat → Nat) (i : Nat) (s : Bool)
    (h12 : f 1 ≠ f 2) (h13 : f 1 ≠ f 3)
    (hi : 1 ≤ i) (hi2 : i ≤ 2) (hm : pairMatches f 1 i true s) :
    i = 1 ∧ s = true := by
  have h : i = 1 ∨ i = 2 := by omega
  rcases h with rfl | rfl <;> cases s <;> simp_all [pairMatches, PairEq, top]

-- A full first block cannot occur when a lift to an absent primary
-- coordinate has length at most three and is not full at length one.
theorem separated_no_scalar_first (f : Nat → Nat) (i : Nat) (s : Bool)
    (h12 : f 1 ≠ f 2) (h13 : f 1 ≠ f 3)
    (hi : 1 ≤ i) (hi3 : i ≤ 3) (noFull : i = 1 → s = true) :
    ¬ pairMatches f 1 i false s := by
  have h : i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases h with rfl | rfl | rfl <;> cases s <;> simp_all [pairMatches, PairEq, top]

-- A first departure from a constant initial residue interval blocks
-- every length-two prefix transition with the indicated lower length.
theorem two_step_prefix_block (f : Nat → Nat) (c t : Nat) (s u : Bool)
    (ht : 3 ≤ t) (low : ∀ k, 1 ≤ k → k < t → f k = c)
    (depart : f t ≠ c) : ¬ pairMatches f (t-2) t s u := by
  have h1 : f (t-2) = c := low _ (by omega) (by omega)
  have h2 : f (top (t-2) s) = c := low _ (by cases s <;> simp [top] <;> omega)
    (by cases s <;> simp [top] <;> omega)
  simp [pairMatches, PairEq, h1, h2, Ne.symm depart]

-- A top-grade cut at a first departure may be crossed in two steps
-- only by the scalar-to-scalar length-two jump; that is blocked by
-- the preceding prefix lemma.
theorem crossing_forces_two_step (f : Nat → Nat) (c t i j : Nat) (s u : Bool)
    (ht : 3 ≤ t) (hi : 1 ≤ i) (_hj : 1 ≤ j)
    (low : ∀ k, 1 ≤ k → k < t → f k = c) (depart : f t ≠ c)
    (below : top i s < t) (above : t ≤ top j u)
    (topBound : top j u ≤ top i s + 2) (lenBound : j ≤ i+2)
    (hm : pairMatches f i j s u) :
    i = t-1 ∧ j = t+1 ∧ s = false ∧ u = false := by
  have h1 : f i = c := low _ hi (by cases s <;> simp [top] at below <;> omega)
  have h2 : f (top i s) = c := low _ (by cases s <;> simp [top] <;> omega) below
  have h3 : f j = c := by
    rcases hm with h | h
    · exact h.1.symm.trans h1
    · exact h.2.symm.trans h2
  have h4 : f (top j u) = c := by
    rcases hm with h | h
    · exact h.2.symm.trans h2
    · exact h.1.symm.trans h1
  have jNe : j ≠ t := fun e => depart (e ▸ h3)
  have hNe : top j u ≠ t := fun e => depart (e ▸ h4)
  cases s <;> cases u <;> simp [top] at * <;> omega

-- Inverse Fourier reconstruction with constant nonzero-primary fibers
-- leaves one sheet containing every such fiber and the other none.
-- Their within-sheet valencies cannot be equal.
theorem fiber_valency (p Q r : Nat) (hp : 3 ≤ p) (hQ : 1 ≤ Q)
    (full : (p-1)*Q ≤ r) (empty : r ≤ Q-1) : False := by
  have h : 1*Q ≤ (p-1)*Q := Nat.mul_le_mul_right Q (by omega)
  omega

#print axioms separated_strip
#print axioms separated_no_scalar_first
#print axioms two_step_prefix_block
#print axioms crossing_forces_two_step
#print axioms fiber_valency

end AbsentAxis8
