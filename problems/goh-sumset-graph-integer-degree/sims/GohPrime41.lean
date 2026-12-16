import Std

namespace GohPrime41

/-- The residue set is represented by a duplicate-free list of integers in [0,q). -/
def sumset (q : Nat) (A B : List Nat) : List Nat :=
  (A.flatMap (fun x => B.map (fun y => (x+y)%q))).eraseDups

def neighbors (q : Nat) (C S : List Nat) (x : Nat) : List Nat :=
  C.filter (fun y => x != y && !S.contains ((x+y)%q))

def valid (q : Nat) (B C : List Nat) (d s : Nat) : Prop :=
  B.Nodup ∧ C.Nodup ∧ B ≠ [] ∧ C ≠ [] ∧
  (B ++ C).all (fun x => x < q) = true ∧
  B.all (fun x => !C.contains x) = true ∧
  (sumset q (B++C) B).length = s ∧
  C.all (fun x => (neighbors q C (sumset q (B++C) B) x).length >= d) = true ∧
  C.any (fun x => (neighbors q C (sumset q (B++C) B) x).length == d) = true

def B41 : List Nat := [6,7,8,9,10,11,12,13,14]
def C41 : List Nat := [0,35,36,37,38,39,40]
def B43 : List Nat := [6,7,8,9,10,11,12,13,14,15]
def C43 : List Nat := [0,37,38,39,40,41,42]

theorem witness41 : valid 41 B41 C41 6 29 := by unfold valid; decide
theorem witness43 : valid 43 B43 C43 6 31 := by unfold valid; decide

theorem numerator41 : B41.length * 6 = 54 := by decide
theorem numerator43 : B43.length * 6 = 60 := by decide

#print axioms witness41
#print axioms witness43
#print axioms numerator41
#print axioms numerator43
end GohPrime41
