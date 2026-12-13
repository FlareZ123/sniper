import Std
namespace MultiReserveCounterexample28

def lowMass (x : List Nat) (s : Nat) : Nat :=
  ((List.range (s + 1)).map (fun r => (2^r) * x.getD r 0)).sum

def dominates5 (x y : List Nat) : Bool :=
  (List.range 5).all (fun s => decide (lowMass x s >= lowMass y s))

def feasible : List (List Nat) :=
  [[1,0,1,4,1], [1,0,3,3,1], [1,2,0,4,1],
   [1,2,2,3,1], [1,2,4,4], [1,4,1,3,1]]

def y : List Nat := [1,2,4,4]
def z : List Nat := [1,4,1,3,1]

theorem no_common_dominator_in_enumerated_frontier :
    ¬ ∃ x ∈ feasible, dominates5 x y = true ∧ dominates5 x z = true := by
  decide

theorem witnesses_incomparable :
    dominates5 y z = false ∧ dominates5 z y = false := by
  decide

#print axioms no_common_dominator_in_enumerated_frontier
#print axioms witnesses_incomparable

end MultiReserveCounterexample28
