import Std

namespace GohOrdinary113

def sumset (p : Nat) (A B : List Nat) : List Nat :=
  (A.flatMap (fun x => B.map (fun y => (x+y)%p))).eraseDups

def neighbors (p : Nat) (C S : List Nat) (x : Nat) : List Nat :=
  C.filter (fun y => x != y && !S.contains ((x+y)%p))

def valid (p : Nat) (B C : List Nat) (d s : Nat) : Prop :=
  B.Nodup ∧ C.Nodup ∧ B ≠ [] ∧ C ≠ [] ∧
  (B ++ C).all (fun x => x < p) = true ∧
  B.all (fun x => !C.contains x) = true ∧
  (sumset p (B++C) B).length = s ∧
  C.all (fun x => (neighbors p C (sumset p (B++C) B) x).length >= d) = true ∧
  C.any (fun x => (neighbors p C (sumset p (B++C) B) x).length == d) = true

def B59 : List Nat := List.range 12
def C59 : List Nat := (List.range 10).map (· + 20)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness59 : valid 59 B59 C59 9 41 := by unfold valid; decide

theorem numerator59 : B59.length * 9 = 108 := by decide

def B67 : List Nat := List.range 14
def C67 : List Nat := (List.range 11).map (· + 23)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness67 : valid 67 B67 C67 10 47 := by unfold valid; decide

theorem numerator67 : B67.length * 10 = 140 := by decide

/-- The cardinality budget behind the ordinary saturation lemma.
The geometric identification of usable and excluded labels is in the manuscript. -/
theorem partition_length {α : Type} (P : α → Bool) (xs : List α) :
    (xs.filter P).length + (xs.filter (fun x => !P x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : P x <;> simp [h] <;> omega

theorem excluded_budget {α : Type} (P : α → Bool) (xs : List α)
    (a k : Nat) (good : a ≤ (xs.filter P).length) (cap : xs.length ≤ a+k) :
    (xs.filter (fun x => !P x)).length ≤ k := by
  have eq := partition_length P xs
  omega

#print axioms witness59
#print axioms numerator59
#print axioms witness67
#print axioms numerator67
#print axioms partition_length
#print axioms excluded_budget
end GohOrdinary113
