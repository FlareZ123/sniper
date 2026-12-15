import Std
namespace Rank7Witness54
-- Exact integer matrix and rank-seven factorization, valid after reduction
-- into every field. The checked triangular principal block gives rank >= 7.
def A : List (List Int) := [
  [1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0],
  [0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1],
  [0, 1, 0, 1, 0, 0, 0, 0, 1, -1, 0, 0, 0],
  [1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, -1],
  [1, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1, 0],
  [0, 0, 0, 0, 0, 0, 1, -1, -1, 0, -1, 1, 0],
  [0, 0, 0, -1, 1, 0, 0, 1, 0, 1, 1, 0, 0],
  [0, 0, -1, 0, 0, 1, 0, 0, 1, -1, 0, -1, 0],
  [0, -1, 0, 0, -1, 1, 0, 0, 0, 1, 0, 0, 1],
  [1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0],
  [-1, 0, -1, 0, -1, 0, 0, -1, 0, 0, 0, 1, 0],
  [0, 0, 0, 0, 0, 1, 1, 0, 0, 0, -1, 0, 1]
]
def U : List (List Int) := [
  [1, 0, 1, 1, 0, 0, 0],
  [0, 1, 0, 0, 0, 1, 0],
  [0, 0, 1, 0, 0, 0, 1],
  [0, 1, 0, 1, 0, 0, -1],
  [1, 0, 0, 0, 0, 0, 0],
  [1, -1, 0, 0, 1, 0, 0],
  [0, 0, 0, 0, 0, 1, 0],
  [0, 0, 0, -1, 0, 0, 1],
  [0, 0, -1, 0, 1, 0, -1],
  [0, -1, 0, 0, 1, 0, 1],
  [1, 0, 0, 1, 1, 0, 0],
  [-1, 0, -1, 0, 0, 0, 0],
  [0, 0, 0, 0, 1, 1, 0]
]
def V : List (List Int) := [
  [1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, -1],
  [0, 1, 0, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0],
  [0, 0, 1, 0, 0, 0, 0, 1, 0, 0, -1, -1, 1],
  [0, 0, 0, 1, -1, 0, 0, -1, 0, 0, 0, 1, 0],
  [0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 0, -1, 1],
  [0, 0, 0, 0, 0, 0, 1, -1, -1, 0, -1, 1, 0],
  [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0]
]
def get (M : List (List Int)) (i j : Nat) : Int := (M[i]!)[j]!
def indices := List.range 13
def inner (i j : Nat) : Int := ((List.range 7).map (fun k => get U i k * get V k j)).sum
def edge (i j : Nat) : Bool := i != j && get A i j != 0
def acyclicOrder : List Nat := [0, 3, 2, 9, 12, 1, 6]
def triangular : List Nat -> Bool
  | [] => true
  | x :: xs => xs.all (fun y => !edge y x) && triangular xs
theorem dimensions : A.length = 13 ∧ A.all (fun row => row.length == 13) = true ∧ U.length = 13 ∧ U.all (fun row => row.length == 7) = true ∧ V.length = 7 ∧ V.all (fun row => row.length == 13) = true := by decide
theorem rankFactorization : (indices.all (fun i => indices.all (fun j => get A i j == inner i j))) = true := by decide
theorem entriesSigned : (indices.all (fun i => indices.all (fun j => [-1,0,1].contains (get A i j)))) = true := by decide
theorem diagonalOne : (indices.all (fun i => get A i i == 1)) = true := by decide
theorem noTwoCycle : (indices.all (fun i => indices.all (fun j => !(edge i j && edge j i)))) = true := by decide
theorem noThreeCycle : (indices.all (fun i => indices.all (fun j => indices.all (fun k => !(edge i j && edge j k && edge k i))))) = true := by decide
theorem lowerBound : acyclicOrder.length = 7 ∧ acyclicOrder.eraseDups.length = 7 ∧ acyclicOrder.all (fun i => indices.contains i) = true ∧ triangular acyclicOrder = true := by decide
#print axioms dimensions
#print axioms rankFactorization
#print axioms entriesSigned
#print axioms diagonalOne
#print axioms noTwoCycle
#print axioms noThreeCycle
#print axioms lowerBound
end Rank7Witness54
