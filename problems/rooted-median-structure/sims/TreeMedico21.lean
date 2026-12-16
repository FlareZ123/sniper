import Std

namespace TreeMedico21

-- A coordinate remains constant on a segment with no selected edge.
theorem constantSegment {A : Type} (f : Nat → A) (a b : Nat)
    (hab : a ≤ b) (h : ∀ i, a ≤ i → i < b → f i = f (i+1)) :
    f a = f b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    rfl
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; rfl
    · have hle : a ≤ b := by omega
      have hh : f a = f b := ih hle (by intro i hai hib; exact h i hai (by omega))
      exact hh.trans (h b hle (by omega))

-- A cycle cannot change a coordinate at exactly one edge.
theorem oneChangeImpossible {A : Type} (f : Nat → A) (n i : Nat)
    (hi : i < n) (cycle : f 0 = f n)
    (h : ∀ j, j < n → j ≠ i → f j = f (j+1)) :
    f i = f (i+1) := by
  have h1 := constantSegment f 0 i (Nat.zero_le i) (by
    intro j _ hj; exact h j (by omega) (by omega))
  have h2 := constantSegment f (i+1) n (by omega) (by
    intro j hj hjn; exact h j hjn (by omega))
  exact h1.symm.trans (cycle.trans h2.symm)

-- If a closed walk changes a coordinate only twice, the ordered
-- changes must be reversals. Thus distinct unordered pairs cannot cancel.
theorem twoChangesReverse {A : Type} (f : Nat → A) (n i j : Nat)
    (hij : i < j) (hjn : j < n) (cycle : f 0 = f n)
    (h : ∀ t, t < n → t ≠ i → t ≠ j → f t = f (t+1)) :
    f i = f (j+1) ∧ f (i+1) = f j := by
  have h1 := constantSegment f 0 i (Nat.zero_le i) (by
    intro t _ ht; exact h t (by omega) (by omega) (by omega))
  have h2 := constantSegment f (i+1) j (by omega) (by
    intro t hti htj; exact h t (by omega) (by omega) (by omega))
  have h3 := constantSegment f (j+1) n (by omega) (by
    intro t hti htn; exact h t htn (by omega) (by omega))
  exact ⟨h1.symm.trans (cycle.trans h3.symm), h2⟩

-- Counting rule: the deficit is the sum of positive local shortfalls;
-- local surpluses can only strengthen the lower bound. If a forest has
-- at least one edge, its vertices strictly exceed its edges.
theorem deficitStrict (base target deficit surplus outside : Nat)
    (account : base + deficit = target + surplus)
    (forest : deficit + 1 ≤ outside) :
    target + 1 ≤ base + outside := by omega

theorem twoStepClamp {A : Type} (lo hi mid : A)
    (h : mid = lo ∨ mid = hi) (F : A → Prop)
    (hl : F lo) (hu : F hi) : F mid := by
  rcases h with h | h
  · rwa [h]
  · rwa [h]

-- Exact arithmetic of the all-distance-two partial-cube path lower bound.
theorem partialPathBound (k hull outside used : Nat)
    (hh : 3*k+1 ≤ hull) (hf : 4*k+used ≤ outside)
    (hu : 2 ≤ used) : 7*k+3 ≤ hull+outside := by omega
theorem partialPathEquality (k hull outside used : Nat)
    (hh : 3*k+1 ≤ hull) (hf : 4*k+used ≤ outside)
    (hu : 2 ≤ used) (he : hull+outside = 7*k+3) :
    hull = 3*k+1 ∧ outside = 4*k+2 ∧ used = 2 := by omega

#print axioms constantSegment
#print axioms oneChangeImpossible
#print axioms twoChangesReverse
#print axioms deficitStrict
#print axioms twoStepClamp
#print axioms partialPathBound
#print axioms partialPathEquality
end TreeMedico21
