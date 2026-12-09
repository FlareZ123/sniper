import Std

namespace Path5
abbrev F := Fin 5

def points : List F := [0,1,2,3,4]
def atRank (a b c d e : F) (i : F) : F := [a,b,c,d,e][i.val]'(by simpa using i.isLt)
def edge (p : F → F) (i j : F) : Bool := decide ((i < j ∧ p j < p i) ∨ (j < i ∧ p i < p j))
def deg (p : F → F) (i : F) : Nat := (points.filter (edge p i)).length
def triangle (p : F → F) : Bool := points.any fun i => points.any fun j => points.any fun k => edge p i j && edge p j k && edge p k i

def pathCandidate (p : F → F) : Bool :=
  points.all (fun i => points.all (fun j => decide (i = j ∨ p i ≠ p j))) &&
  (points.filter (fun i => deg p i == 1)).length == 2 &&
  (points.filter (fun i => deg p i == 2)).length == 3 && !triangle p

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem path5_permutations : ∀ a b c d e : F,
    pathCandidate (atRank a b c d e) = true →
    ([a,b,c,d,e] = [1,3,0,4,2] ∨ [a,b,c,d,e] = [2,0,4,1,3]) := by
  decide

#print axioms path5_permutations
end Path5
