import Std

namespace Rank5Reprice26

def rowEval (r : List (Nat × Nat)) (q : Nat → Nat) : Nat :=
  (r.map (fun p => p.1 * q p.2)).sum

theorem rowScaleBound (r : List (Nat × Nat)) (f q : Nat → Nat) (c : Nat)
    (h : ∀ i, f i ≤ c * q i) : rowEval r f ≤ c * rowEval r q := by
  induction r with
  | nil => simp [rowEval]
  | cons p r ih =>
    have hp : p.1 * f p.2 ≤ p.1 * (c * q p.2) := Nat.mul_le_mul_left _ (h _)
    simp only [rowEval, List.map_cons, List.sum_cons] at ih ⊢
    have hp' : p.1 * f p.2 ≤ c * (p.1 * q p.2) := by
      simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hp
    rw [Nat.mul_add]
    exact Nat.add_le_add hp' ih

def pathEval (rows : Nat → List (Nat × Nat)) (q : Nat → Nat) : Nat → Nat → Nat
  | 0, i => q i
  | n+1, i => rowEval (rows i) (pathEval rows q n)

-- If the integer row potential proves M q <= d q, every iterated
-- weighted path count is bounded with the same potential, exactly.
theorem pathPotential (rows : Nat → List (Nat × Nat)) (q : Nat → Nat) (d : Nat)
    (h : ∀ i, rowEval (rows i) q ≤ d * q i) (n i : Nat) :
    pathEval rows q n i ≤ d^n * q i := by
  induction n generalizing i with
  | zero => simp [pathEval]
  | succ n ih =>
    have h1 := rowScaleBound (rows i) (pathEval rows q n) q (d^n) ih
    have h2 := Nat.mul_le_mul_left (d^n) (h i)
    simp only [pathEval]
    exact Nat.le_trans h1 (by simpa [Nat.pow_succ, Nat.mul_assoc] using h2)

-- The integer floor of each candidate coefficient remains valid when
-- exact nonnegative rational masses have a shared integer denominator.
theorem floorMass (xs : List (Nat × Nat)) (den : Nat) (_hden : 0 < den)
    (h : ∀ p ∈ xs, den * p.1 ≤ p.2) :
    den * (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add hp ht

-- The branch on the first selected word covers every Boolean assignment.
theorem firstSelected (xs : List Bool) :
    (∀ x ∈ xs, x = false) ∨ ∃ l r, xs = l ++ true :: r ∧ ∀ x ∈ l, x = false := by
  induction xs with
  | nil => exact Or.inl (by simp)
  | cons x xs ih =>
    cases x with
    | true => exact Or.inr ⟨[], xs, rfl, by simp⟩
    | false =>
      rcases ih with h | ⟨l,r,he,hl⟩
      · exact Or.inl (by
          intro y hy
          rcases List.mem_cons.mp hy with he | ht
          · exact he
          · exact h y ht)
      · refine Or.inr ⟨false :: l, r, by simp [he], ?_⟩
        intro y hy
        rcases List.mem_cons.mp hy with he | ht
        · exact he
        · exact hl y ht

end Rank5Reprice26
