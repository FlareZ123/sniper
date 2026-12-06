import Std

namespace SingletonParity43
abbrev C := Fin 4

def add (a b : C) : C := ⟨(a.val ^^^ b.val) % 4, by omega⟩
def zero : C := 0
def det (a b : C) : Bool :=
  ((a.val.testBit 0 && b.val.testBit 1) != (a.val.testBit 1 && b.val.testBit 0))
def pair (s t z : C) : Prop := z = t ∨ z = add t s

theorem add_assoc : ∀ a b c : C, add (add a b) c = add a (add b c) := by decide
theorem add_comm : ∀ a b : C, add a b = add b a := by decide
theorem add_self : ∀ a : C, add a a = zero := by decide
theorem add_zero : ∀ a : C, add a zero = a := by decide
theorem zero_add : ∀ a : C, add zero a = a := by decide
theorem det_add : ∀ a b c : C, det a (add b c) = (det a b != det a c) := by decide
theorem det_zero : ∀ a : C, det a zero = false := by decide
theorem det_diff : ∀ a b : C, a ≠ zero → b ≠ zero → (det a b = true ↔ a ≠ b) := by decide
theorem coset_equal : ∀ s t u z : C, s ≠ zero → det s (add t u) = false → (pair s t z ↔ pair s u z) := by unfold pair; decide
theorem coset_complement : ∀ s t u z : C, s ≠ zero → det s (add t u) = true → (pair s t z ↔ ¬ pair s u z) := by unfold pair; decide

def sumC : List C → C
  | [] => zero
  | a :: xs => add a (sumC xs)
def parity : List Bool → Bool
  | [] => false
  | a :: xs => a != parity xs

theorem sum_append (a b : List C) : sumC (a ++ b) = add (sumC a) (sumC b) := by
  induction a with
  | nil => simp [sumC, zero_add]
  | cons h t ih => simp only [List.cons_append, sumC, ih, add_assoc]

theorem sum_perm {a b : List C} (h : a.Perm b) : sumC a = sumC b := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [sumC, ih]
  | swap x y l => simp only [sumC, ← add_assoc]; rw [add_comm y x]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem sum_pairs (a : List C) : sumC (a.flatMap (fun x => [x,x])) = zero := by
  induction a with
  | nil => rfl
  | cons h t ih => simp [List.flatMap_cons, sumC, ih, ← add_assoc, add_self]

theorem det_sum (s : C) (xs : List C) : det s (sumC xs) = parity (xs.map (det s)) := by
  induction xs with
  | nil => simp [sumC, parity, det_zero]
  | cons a xs ih => simp [sumC, parity, det_add, ih]

-- Endpoint colours inside a chord interval: double occurrences cancel.
theorem crossing_parity (s : C) (inside crossing paired : List C)
    (h : inside.Perm (crossing ++ paired.flatMap (fun x => [x,x]))) :
    det s (sumC inside) = parity (crossing.map (det s)) := by
  rw [sum_perm h, sum_append, sum_pairs, add_zero, det_sum]

-- Two distinct types in each layer, one shared: a red exceptional bit x
-- and a blue exceptional bit y disagree iff at least one is true.
def redType (x : Bool) : C := if x then 2 else 1
def blueType (y : Bool) : C := if y then 3 else 1

theorem cross_type : ∀ x y : Bool, det (redType x) (blueType y) = (x || y) := by decide

theorem parity_const_true (xs : List Bool) : parity (xs.map (fun _ => true)) = (xs.length % 2 == 1) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, parity, ih, List.length_cons]
    have h : xs.length % 2 = 0 ∨ xs.length % 2 = 1 := by omega
    rcases h with h | h <;> simp [h, Nat.add_mod]

theorem cross_even (x : Bool) (ys : List Bool) (h : ys.length % 2 = 0) :
    parity (ys.map (fun y => det (redType x) (blueType y))) = (!x && parity ys) := by
  cases x
  · simp [cross_type]
  · simp [cross_type, parity_const_true, h]

-- The fixed-a obstruction in the seven-label example. The exact six-chord
-- adjacency rows are 44,52,27,53,46,27; twists are chords 2 and 5.
def diff (x y : Fin 3) : Bool := x != y

def badExample (a b c d e f : Fin 3) : Bool :=
  !(diff a c != (diff a d != diff a f)) &&
  !(diff b c != (diff b e != diff b f)) &&
  (diff c a != (diff c b != (diff c d != diff c e))) &&
  !(diff d a != (diff d c != (diff d e != diff d f))) &&
  !(diff e b != (diff e c != (diff e d != diff e f))) &&
  (diff f a != (diff f b != (diff f d != diff f e)))

theorem seven_label_no_type_assignment : ∀ a b c d e f : Fin 3, badExample a b c d e f = false := by decide

#print axioms crossing_parity
#print axioms coset_equal
#print axioms coset_complement
#print axioms cross_even
#print axioms seven_label_no_type_assignment
end SingletonParity43
