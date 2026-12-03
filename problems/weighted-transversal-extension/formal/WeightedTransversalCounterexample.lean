import Lean

namespace WeightedTransversalCounterexample

-- The mark set is {0,1,2}; the four unmarked colors are {3,4,5,6}.
def edges : List (List Nat) :=
  [[0,3,5], [0,4,6], [1,3,6], [1,4,5], [2,3,4], [2,5,6],
   [3,4,5], [3,4,6], [3,5,6], [4,5,6]]

def marks : List Nat := [0,1,2]

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (fun t => x :: t)

def hits (a : List (List Nat)) (t : List Nat) : Bool :=
  a.all (fun e => e.any (fun v => t.contains v))

def minimal (a : List (List Nat)) (t : List Nat) : Bool :=
  hits a t && t.all (fun v => !(hits a (t.filter (fun u => u != v))))

def transversals (a : List (List Nat)) : List (List Nat) :=
  (subsets (List.range 7)).filter (minimal a)

def scaledWeight (a : List (List Nat)) : Nat :=
  ((transversals a).map (fun t => 3 ^ (7 - t.length))).sum

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem exact_counterexample :
    edges.length = 10 ∧
    edges.all (fun e => e.length == 3) = true ∧
    marks.length = 3 ∧
    (transversals edges).length = 10 ∧
    (transversals (marks :: edges)).length = 6 ∧
    (transversals edges).all (fun t => t.length == 3) = true ∧
    (transversals (marks :: edges)).all (fun t => t.length == 3) = true ∧
    scaledWeight edges = 810 ∧
    scaledWeight (marks :: edges) = 486 ∧
    5 * scaledWeight (marks :: edges) = 3 * scaledWeight edges := by decide

#print axioms exact_counterexample

end WeightedTransversalCounterexample
