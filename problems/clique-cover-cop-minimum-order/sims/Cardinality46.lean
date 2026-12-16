import Std
namespace Cardinality46

def countTrue : List Bool -> Nat
  | [] => 0
  | true :: xs => countTrue xs + 1
  | false :: xs => countTrue xs

def counter : List Bool -> Nat -> Prop
  | [], j => j = 0
  | x :: xs, j => j = 0 ∨ counter xs j ∨ (counter xs (j - 1) ∧ x = true)

def orGate (v x y : Bool) : Prop :=
  (!v || x || y) = true ∧ (v || !x) = true ∧ (v || !y) = true

def andGate (v x y : Bool) : Prop :=
  (v || !x || !y) = true ∧ (!v || x) = true ∧ (!v || y) = true

theorem orGate_exact (v x y : Bool) : orGate v x y ↔ v = (x || y) := by
  cases v <;> cases x <;> cases y <;> simp [orGate]

theorem andGate_exact (v x y : Bool) : andGate v x y ↔ v = (x && y) := by
  cases v <;> cases x <;> cases y <;> simp [andGate]

theorem counter_correct (xs : List Bool) :
    ∀ j, counter xs j ↔ j <= countTrue xs := by
  induction xs with
  | nil =>
      intro j
      cases j <;> simp [counter, countTrue]
  | cons x xs ih =>
      intro j
      cases x with
      | false =>
          cases j with
          | zero => simp [counter, countTrue]
          | succ j => simp [counter, countTrue, ih]
      | true =>
          cases j with
          | zero => simp [counter, countTrue]
          | succ j =>
              simp [counter, countTrue, ih, Nat.succ_le_succ_iff]
              intro h
              exact Nat.le_trans (Nat.le_succ j) h

theorem counter_forbids_overflow (xs : List Bool) (k : Nat)
    (h : ¬ counter xs (k + 1)) : countTrue xs <= k := by
  have hc := counter_correct xs (k + 1)
  have : ¬ (k + 1 <= countTrue xs) := by simpa [hc] using h
  omega

end Cardinality46
#print axioms Cardinality46.orGate_exact
#print axioms Cardinality46.andGate_exact
#print axioms Cardinality46.counter_correct
#print axioms Cardinality46.counter_forbids_overflow
