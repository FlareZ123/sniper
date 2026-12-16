import Std

namespace OuyangCounterexample14

def holes : List Nat := [1,8,9,16]
def A : List Nat := (List.range 18).filter (fun a => !holes.contains a)
def B : List Nat := List.range 14

def forbiddenSums : List Nat := [0,1,2,3,8,9,21,22,27,28,29,30]
def forbidden (a b : Nat) : Bool := forbiddenSums.contains (a+b)
def degree (b : Nat) : Nat := (A.filter (fun a => forbidden a b)).length

def T : List Nat := ((A.flatMap (fun a =>
  (B.filter (fun b => !(forbidden a b))).map (fun b => a+b))).eraseDups)

def degreeVector : List Nat := B.map degree

theorem set_sizes : A.length = 14 ∧ B.length = 14 := by decide
theorem no_duplicate_sets : A.Nodup ∧ B.Nodup ∧ T.Nodup := by decide
theorem exact_degrees : degreeVector = List.replicate 14 3 := by decide
theorem degree_bound : B.all (fun b => degree b ≤ 3) = true := by decide
theorem exact_sumset : ((List.range 31).filter T.contains) =
  [4,5,6,7,10,11,12,13,14,15,16,17,18,19,20,23,24,25,26] := by decide
theorem conjecture_fails :
  T.length < A.length + B.length - 1 - (5*3/2 : Nat) := by decide
theorem exact_loss : A.length + B.length - 1 - T.length = 8 := by decide

#print axioms set_sizes
#print axioms no_duplicate_sets
#print axioms exact_degrees
#print axioms degree_bound
#print axioms exact_sumset
#print axioms conjecture_fails
#print axioms exact_loss
end OuyangCounterexample14
