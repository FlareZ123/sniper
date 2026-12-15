import Std

/-! Scoped algebraic certificates for the generalized fractional Green
    operator completeness proof. Neither the Hankel integral, entire-function
    estimates, nor the Banach-space interpretation is formalized here. -/
namespace FractionalCompleteness46

-- A derivative chain is contained in the iterated kernel. `B j` represents
-- j times T; it commutes with A and sends zero to zero.
def iter {X : Type} (A : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => iter A n (A x)

theorem iter_commute {X : Type} (A B : X → X)
    (comm : ∀ x, A (B x) = B (A x)) (n : Nat) (x : X) :
    iter A n (B x) = B (iter A n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [iter, comm, ih]

theorem derivative_chain {X : Type} (A : X → X) (zero : X)
    (v : Nat → X) (B : Nat → X → X)
    (base : A (v 0) = zero)
    (comm : ∀ j x, A (B j x) = B j (A x))
    (zero_preserved : ∀ j, B j zero = zero)
    (chain : ∀ j, A (v (j+1)) = B j (v j)) (j : Nat) :
    iter A (j+1) (v j) = zero := by
  induction j with
  | zero => simpa [iter] using base
  | succ j ih =>
    change iter A (j+1) (A (v (j+1))) = zero
    rw [chain, iter_commute A (B j) (comm j), ih, zero_preserved]

-- A polynomial Q of positive top degree d cannot have all the lower
-- shift remainders vanish if the first coefficient g(1) is nonzero.
-- This is exactly the triangular condition in the analytic proof.
theorem shift_remainder_top (d : Nat) (hd : 0 < d)
    (c g : Nat → Rat) (hg : g 1 ≠ 0)
    (h : ∀ k, k < d →
      ((List.range' (k+1) (d-k)).map fun j => c j * g (j-k)).sum = 0) :
    c d = 0 := by
  have hh := h (d-1) (by omega)
  have he : d-1+1 = d := by omega
  have hl : d-(d-1) = 1 := by omega
  rw [he, hl] at hh
  simp [List.range', Rat.add_zero] at hh
  rw [hl] at hh
  exact (Rat.mul_eq_zero.mp hh).resolve_right hg

-- Finite bracket labels necessarily have crossings arbitrarily late.
theorem late_crossing (label : Nat → Nat)
    (boundedFiber : ∀ k, ∃ N, ∀ n, N ≤ n → label n ≠ k)
    (M : Nat) : ∃ n, M ≤ n ∧ label n ≠ label (n+1) := by
  by_cases h : ∃ n, M ≤ n ∧ label n ≠ label (n+1)
  · exact h
  · have adj (n : Nat) (hn : M ≤ n) : label n = label (n+1) := by
      by_cases he : label n = label (n+1)
      · exact he
      · exact False.elim (h ⟨n, hn, he⟩)
    have const (j : Nat) : label (M+j) = label M := by
      induction j with
      | zero => rfl
      | succ j ih =>
        have hj := adj (M+j) (by omega)
        exact hj.symm.trans ih
    obtain ⟨N, hN⟩ := boundedFiber (label M)
    exact False.elim (hN (M+N) (by omega) (const N))

#print axioms derivative_chain
#print axioms shift_remainder_top
#print axioms late_crossing
end FractionalCompleteness46
