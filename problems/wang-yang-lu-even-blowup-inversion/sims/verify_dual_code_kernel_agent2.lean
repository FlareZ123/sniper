import Lean

def xor2 (a b : Bool) : Bool := Bool.xor a b

/--
If the columns of a binary generator matrix are pairwise distinct, no vector
supported on exactly two coordinates lies in its kernel.  This is the kernel
step used after collapsing the repeated pair-sum columns.
-/
theorem distinct_columns_no_weight_two {d r : Nat}
    (g : Fin d → Fin r → Bool) (hinj : Function.Injective g) :
    ∀ i j : Fin d, i ≠ j → ∃ k : Fin r, xor2 (g i k) (g j k) = true := by
  intro i j hij
  by_cases h : ∃ k : Fin r, xor2 (g i k) (g j k) = true
  · exact h
  · have heq : g i = g j := by
      funext k
      have hnot : ¬ xor2 (g i k) (g j k) = true := by
        intro hk
        exact h ⟨k, hk⟩
      cases hi : g i k <;> cases hj : g j k <;> simp [xor2, hi, hj] at hnot ⊢
    exact False.elim (hij (hinj heq))

/-- Distinct binary columns of height k number at most 2^k. -/
theorem distinct_column_count_bound {t k : Nat}
    (g : Fin t → Fin k → Bool) (hinj : Function.Injective g) : t ≤ 2^k := by
  have hcard : Fintype.card (Fin t) ≤ Fintype.card (Fin k → Bool) :=
    Fintype.card_le_of_injective g hinj
  simpa using hcard
