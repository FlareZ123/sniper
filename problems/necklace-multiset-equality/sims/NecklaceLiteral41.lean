import Std
namespace NecklaceLiteral41

/-- Words of exact length n over digit alphabet 0,...,q-1. -/
def words (q : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (words q n).flatMap fun w => (List.range q).map fun a => a::w

def weight (w : List Nat) : Nat := w.sum

def moment (w : List Nat) : Nat :=
  ((w.zipIdx).map fun (a,i) => a*i).sum

def rotate (w : List Nat) (j : Nat) : List Nat := w.drop j ++ w.take j

def rotations (w : List Nat) : List (List Nat) := (List.range w.length).map (rotate w)

def cop (w : List Nat) : Nat := w.length / (rotations w).eraseDups.length

def leastRotation (w : List Nat) : Bool :=
  (rotations w).all fun z => decide (w ≤ z)

def multisets (n k r q : Nat) : Nat :=
  ((words q n).filter fun w => weight w == k && moment w % n == r).length

def necklaces (n k r q : Nat) : Nat :=
  ((words q n).filter fun w => weight w == k && leastRotation w && r % cop w == 0).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ternary_exception : multisets 6 6 2 3 = necklaces 6 6 2 3 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ternary_nonexception : multisets 6 6 1 3 ≠ necklaces 6 6 1 3 := by decide

#print axioms ternary_exception
#print axioms ternary_nonexception
end NecklaceLiteral41
