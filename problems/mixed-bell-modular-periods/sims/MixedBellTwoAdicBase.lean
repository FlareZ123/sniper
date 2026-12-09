import Std

/-! Finite 2-adic base certificates for the exact mixed-Bell periods.
The coefficient action of (1+z)(d/dz+1) on degree < q,
with the top derivative boundary zero modulo q. The matrix is
column-oriented; baseColumn is (L^t-I)e_j modulo q. -/
namespace MixedBellTwoAdic

def step (q : Nat) (v : List Nat) : List Nat :=
  (List.range q).map fun i =>
    ((i+1) * v[i]! + (if i=0 then 0 else v[i-1]!) + (i+1)*(v[i+1]?.getD 0)) % q

def iter (q : Nat) : Nat → List Nat → List Nat
  | 0,v => v
  | t+1,v => step q (iter q t v)

def basis (q j : Nat) : List Nat := (List.range q).map fun i => if i=j then 1 else 0

def baseColumn (q t j : Nat) : List Nat :=
  let v := iter q t (basis q j)
  (List.range 4).map fun i => (v[i]! + q - (if i=j then 1 else 0)) % q

def rows (q t : Nat) : List (List Nat) :=
  (List.range 4).map fun i => (List.range q).map fun j => (baseColumn q t j)[i]!

def witness (q t i n : Nat) : Nat :=
  ((iter q (t+n) (basis q 0))[i]! + q - (iter q n (basis q 0))[i]!) % q

theorem base4 : rows 4 6 = [[2,2,0,0],[2,0,0,0],[0,2,2,2],[0,0,2,0]] := by decide

theorem base8 : rows 8 12 = [[4,0,0,0,0,0,0,0],[0,4,0,0,0,0,0,0],[4,0,4,0,0,0,0,0],[0,4,0,4,0,0,0,0]] := by decide

theorem base16 : rows 16 24 = [[8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[8,0,8,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,8,0,8,0,0,0,0,0,0,0,0,0,0,0,0]] := by decide

theorem witnesses4 : [witness 4 6 0 0,witness 4 6 1 0,witness 4 6 2 1,witness 4 6 3 2] = [2,2,2,2] := by decide

theorem witnesses8 : [witness 8 12 0 0,witness 8 12 1 1,witness 8 12 2 0,witness 8 12 3 1] = [4,4,4,4] := by decide

theorem witnesses16 : [witness 16 24 0 0,witness 16 24 1 1,witness 16 24 2 0,witness 16 24 3 1] = [8,8,8,8] := by decide

#print axioms base4
#print axioms base8
#print axioms base16
#print axioms witnesses4
#print axioms witnesses8
#print axioms witnesses16
end MixedBellTwoAdic
