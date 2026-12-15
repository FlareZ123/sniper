import Std
set_option warningAsError true
set_option linter.unusedSectionVars false

namespace FractionalBasis24

-- A finite bracket partition cannot keep all sufficiently late adjacent pairs together.
theorem crossings (b : Nat → Nat)
    (hf : ∀ j, ∃ B, ∀ n, B ≤ n → b n ≠ j) (N : Nat) :
    ∃ n, N ≤ n ∧ b n ≠ b (n+1) := by
  by_cases h : ∃ n, N ≤ n ∧ b n ≠ b (n+1)
  · exact h
  · exfalso
    have hn : ∀ n, N ≤ n → b n = b (n+1) := by
      intro n hk
      by_cases he : b n = b (n+1)
      · exact he
      · exact False.elim (h ⟨n,hk,he⟩)
    have heq : ∀ k, b (N+k) = b N := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have e := hn (N+k) (by omega)
        exact e.symm.trans ih
    obtain ⟨B,hB⟩ := hf (b N)
    exact hB (N+B) (by omega) (heq B)

-- A uniformly bounded family of coordinate projections cannot separate
-- unit vectors in adjacent distinct brackets that converge in distance.
theorem normObstruction {M R : Type} [Zero M] [LE R] [LT R]
    [OfNat R 1] [Mul R] (d : M → M → R) (P : Nat → M → M)
    (v : Nat → M) (b : Nat → Nat) (C : R)
    (horder : ∀ x y : R, x ≤ y → ¬ y < x)
    (hf : ∀ j, ∃ B, ∀ n, B ≤ n → b n ≠ j)
    (hnorm : ∀ n, d (v n) 0 = 1)
    (hLip : ∀ j x y, d (P j x) (P j y) ≤ C * d x y)
    (hsep : ∀ n, b n ≠ b (n+1) →
       P (b n) (v n) = v n ∧ P (b n) (v (n+1)) = 0)
    (hclose : ∃ N, ∀ n, N ≤ n → C * d (v n) (v (n+1)) < 1) : False := by
  obtain ⟨N,hN⟩ := hclose
  obtain ⟨n,hn,hne⟩ := crossings b hf N
  obtain ⟨h1,h2⟩ := hsep n hne
  have h := hLip (b n) (v n) (v (n+1))
  rw [h1,h2,hnorm] at h
  exact horder _ _ h (hN n hn)

-- Each coordinate projection eventually annihilates a sequence whose bracket
-- labels have finite fibers. A weak limit then has all coordinates zero.
theorem eventualZero {M : Type} [Zero M] (P : Nat → M → M)
    (v : Nat → M) (b : Nat → Nat)
    (hf : ∀ j, ∃ B, ∀ n, B ≤ n → b n ≠ j)
    (hsep : ∀ j n, b n ≠ j → P j (v n) = 0) :
    ∀ j, ∃ N, ∀ n, N ≤ n → P j (v n) = 0 := by
  intro j
  obtain ⟨B,hB⟩ := hf j
  exact ⟨B,fun n hn => hsep j n (hB n hn)⟩

theorem weakLimitObstruction {M : Type} [Zero M] (P : Nat → M → M)
    (v : Nat → M) (b : Nat → Nat) (w : M)
    (hf : ∀ j, ∃ B, ∀ n, B ≤ n → b n ≠ j)
    (hsep : ∀ j n, b n ≠ j → P j (v n) = 0)
    (hWeak : ∀ j, (∃ N, ∀ n, N ≤ n → P j (v n) = 0) → P j w = 0)
    (hTotal : (∀ j, P j w = 0) → w = 0) (hne : w ≠ 0) : False := by
  apply hne
  apply hTotal
  intro j
  exact hWeak j (eventualZero P v b hf hsep j)

#print axioms crossings
#print axioms normObstruction
#print axioms eventualZero
#print axioms weakLimitObstruction
end FractionalBasis24
