import Std

/-! Li (2020), Conjecture 4: exact largest-part counts for ordered positive
    compositions of 2*n into n parts. The separate analytic manuscript proves
    eventual unimodality and infinitely many counterexamples to its mode claim.
    This file certifies the literal counting model and a counterexample at n=6. -/
namespace LiMode46

-- Weak compositions with all entries strictly below q. Subtracting one
-- from each positive part gives exactly this model.
def weakLists (q : Nat) : Nat → Nat → List (List Nat)
  | 0, s => if s = 0 then [[]] else []
  | n+1, s => (List.range (min q (s+1))).flatMap fun a =>
      (weakLists q n (s-a)).map (a :: ·)

def capped (q : Nat) : Nat → Nat → Nat
  | 0, s => if s = 0 then 1 else 0
  | n+1, s => ((List.range (min q (s+1))).map fun a => capped q n (s-a)).sum

def count (n c q : Nat) : Nat := capped q n (c*n) - capped (q-1) n (c*n)

theorem capped_eq_length (q n s : Nat) : capped q n s = (weakLists q n s).length := by
  induction n generalizing s with
  | zero => simp [capped, weakLists]; split <;> rfl
  | succ n ih =>
    simp [capped, weakLists, List.length_flatMap, ih]

def claim : Prop := ∀ n : Nat, 2 < n → ∃ q : Nat,
  0 < q ∧ (q = Nat.log2 n ∨ q = Nat.log2 n + 1) ∧
  ∀ r : Nat, 0 < r → count n 1 r ≤ count n 1 q

theorem count6 : (List.range 8).map (count 6 1) = [0,0,1,140,195,90,30,6] := by decide +kernel

theorem not_claim : ¬ claim := by
  intro h
  obtain ⟨q, _, hq, hmax⟩ := h 6 (by decide)
  have hlog : Nat.log2 6 = 2 := by decide
  rw [hlog] at hq
  rcases hq with h2 | h3
  · subst q
    have hb := hmax 4 (by decide)
    exact (by decide +kernel : ¬ count 6 1 4 ≤ count 6 1 2) hb
  · subst q
    have hb := hmax 4 (by decide)
    exact (by decide +kernel : ¬ count 6 1 4 ≤ count 6 1 (2+1)) hb

-- Rational endpoints for exp(1/2) and exp(-1) Taylor lower bounds.
-- The analytic proof justifies these bounds using the exponential series.
-- 79/48 + 11/30 > 2, checked without floating-point arithmetic.
theorem limiting_gap_rational : 79*30 + 11*48 > 2*48*30 := by decide

#print axioms capped_eq_length
#print axioms count6
#print axioms not_claim
#print axioms limiting_gap_rational
end LiMode46
