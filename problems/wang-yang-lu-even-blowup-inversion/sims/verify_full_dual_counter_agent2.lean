import Lean

/-
The SAT patch tracks three unary state bits:
  ge1: at least one input term is true;
  ge2: at least two input terms are true;
  ge3: at least three input terms are true.
On a new term x, the transition is
  ge1' = ge1 ∨ x
  ge2' = ge2 ∨ (x ∧ ge1)
  ge3' = ge3 ∨ (x ∧ ge2).
The emitted clause ¬ge2 ∨ ge3 therefore forbids exactly two true terms.
-/

def countTrue : List Bool → Nat
  | [] => 0
  | true :: xs => countTrue xs + 1
  | false :: xs => countTrue xs

def ge1 : List Bool → Bool
  | [] => false
  | true :: _ => true
  | false :: xs => ge1 xs

def ge2 : List Bool → Bool
  | [] => false
  | true :: xs => ge2 xs || ge1 xs
  | false :: xs => ge2 xs

def ge3 : List Bool → Bool
  | [] => false
  | true :: xs => ge3 xs || ge2 xs
  | false :: xs => ge3 xs

theorem ge1_spec (xs : List Bool) : ge1 xs = decide (1 ≤ countTrue xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | false => exact ih
    | true => simp [ge1, countTrue]

theorem ge2_spec (xs : List Bool) : ge2 xs = decide (2 ≤ countTrue xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | false => exact ih
    | true =>
      change (ge2 xs || ge1 xs) = decide (2 ≤ countTrue xs + 1)
      rw [ih, ge1_spec]
      cases h : countTrue xs <;> simp

theorem ge3_spec (xs : List Bool) : ge3 xs = decide (3 ≤ countTrue xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | false => exact ih
    | true =>
      change (ge3 xs || ge2 xs) = decide (3 ≤ countTrue xs + 1)
      rw [ih, ge2_spec]
      cases h : countTrue xs with
      | zero => simp
      | succ k =>
        cases k with
        | zero => simp
        | succ k => simp

theorem not_exactly_two (xs : List Bool) :
    (!ge2 xs || ge3 xs) = decide (countTrue xs ≠ 2) := by
  rw [ge2_spec, ge3_spec]
  cases h : countTrue xs with
  | zero => simp
  | succ k =>
    cases k with
    | zero => simp
    | succ k =>
      cases k with
      | zero => simp
      | succ k => simp
