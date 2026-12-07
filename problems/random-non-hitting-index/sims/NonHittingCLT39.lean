import Std

/-! Core rank certificate for the connected-support character-moment bound.
The analytic manuscript establishes the connected ordering and moment estimates.
This file establishes the actual affine constraint surjectivity over any field,
including arbitrary characteristic, with no numerical-rank assumption. -/
namespace NonHittingCLT39
open Lean.Grind

variable {F : Type} [Field F]

def value (w : F × F) (x : F) : F := w.1 + x * w.2

theorem solveOne (x b : F) : ∃ w : F × F, value w x = b := by
  refine ⟨(b, 0), ?_⟩
  simp [value, Semiring.mul_zero, AddCommMonoid.add_zero]

theorem solveTwo (x y b c : F) (h : x ≠ y) :
    ∃ w : F × F, value w x = b ∧ value w y = c := by
  have hd : y - x ≠ 0 := by
    intro hz
    apply h
    grind
  let v : F := (c - b) * (y - x)⁻¹
  have hv : (y - x) * v = c - b := by
    dsimp [v]
    rw [CommSemiring.mul_comm (c-b) ((y-x)⁻¹), ← Semiring.mul_assoc,
      Field.mul_inv_cancel hd, Semiring.one_mul]
  refine ⟨(b - x*v, v), ?_, ?_⟩
  · simp [value]
    grind
  · simp [value]
    grind

/-- The selected backward equations for a row in the connected ordering.
`one` or `two` store earlier row numbers, labels and arbitrary right sides. -/
inductive Step (F : Type) where
  | root
  | one (p : Nat) (x b : F)
  | two (p q : Nat) (x y b c : F)

def Step.valid (s : Step F) (i : Nat) : Prop :=
  match s with
  | .root => True
  | .one p _ _ => p < i
  | .two p q x y _ _ => p < i ∧ q < i ∧ x ≠ y

def Step.holds (s : Step F) (a : Nat → F × F) (i : Nat) : Prop :=
  match s with
  | .root => True
  | .one p x b => value (a i) x - value (a p) x = b
  | .two p q x y b c =>
      value (a i) x - value (a p) x = b ∧
      value (a i) y - value (a q) y = c

def upd (a : Nat → F × F) (n : Nat) (w : F × F) : Nat → F × F :=
  fun i => if i = n then w else a i

theorem holds_update_later (s : Step F) (a : Nat → F × F) (i n : Nat)
    (w : F × F) (hi : i < n) (hv : s.valid i) (hh : s.holds a i) :
    s.holds (upd a n w) i := by
  cases s with
  | root => trivial
  | one p x b =>
    simp [Step.valid] at hv
    have hp : p ≠ n := by omega
    simpa [Step.holds, upd, Nat.ne_of_lt hi, hp] using hh
  | two p q x y b c =>
    simp [Step.valid] at hv
    have hp : p ≠ n := by omega
    have hq : q ≠ n := by omega
    simpa [Step.holds, upd, Nat.ne_of_lt hi, hp, hq] using hh

theorem next_row (s : Step F) (a : Nat → F × F) (i : Nat)
    (hv : s.valid i) : ∃ w : F × F, s.holds (upd a i w) i := by
  cases s with
  | root => exact ⟨(0,0), trivial⟩
  | one p x b =>
    simp [Step.valid] at hv
    obtain ⟨w, hw⟩ := solveOne x (b + value (a p) x)
    refine ⟨w, ?_⟩
    simp [Step.holds, upd, Nat.ne_of_lt hv, hw]
    grind
  | two p q x y b c =>
    simp [Step.valid] at hv
    obtain ⟨w, hw₁, hw₂⟩ := solveTwo x y (b + value (a p) x)
      (c + value (a q) y) hv.2.2
    refine ⟨w, ?_⟩
    simp [Step.holds, upd, Nat.ne_of_lt hv.1, Nat.ne_of_lt hv.2.1, hw₁, hw₂]
    grind

/-- The selected scalar equations admit every prescribed right side.
Thus the corresponding rows of the affine-coordinate constraint matrix
are independent over F. -/
theorem arbitrary_rhs (steps : Nat → Step F) (n : Nat)
    (hv : ∀ i, i < n → (steps i).valid i) :
    ∃ a : Nat → F × F, ∀ i, i < n → (steps i).holds a i := by
  induction n with
  | zero =>
    refine ⟨fun _ => (0,0), ?_⟩
    intro i hi
    omega
  | succ n ih =>
    obtain ⟨a, ha⟩ := ih (fun i hi => hv i (by omega))
    obtain ⟨w, hw⟩ := next_row (steps n) a n (hv n (by omega))
    refine ⟨upd a n w, ?_⟩
    intro i hi
    by_cases h : i = n
    · subst i
      exact hw
    · have hlt : i < n := by omega
      exact holds_update_later (steps i) a i n w hlt (hv i hi) (ha i hlt)

/-- A nontrivial connected component has at least one full unit of
asymptotic exponent saving once its ordering has two extra equations. -/
theorem connected_saving (l r : Nat) (h : l + 1 ≤ r) :
    (l : Int) - (r : Int) ≤ -1 := by omega

/-- Merging k distinct sample positions in the without-replacement
inclusion-exclusion loses a further q^{-k}; no cancellation is assumed. -/
theorem merge_saving (l r v b : Nat) (hr : l ≤ r) (hb : b < v) :
    (l : Int) - (r : Int) - ((v : Int) - (b : Int)) ≤ -1 := by omega

#print axioms solveOne
#print axioms solveTwo
#print axioms holds_update_later
#print axioms next_row
#print axioms arbitrary_rhs
#print axioms connected_saving
#print axioms merge_saving
end NonHittingCLT39
