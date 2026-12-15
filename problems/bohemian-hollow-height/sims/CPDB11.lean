import Std

/- Exact Laplace-expansion coefficient computation for CPDB Conjecture 11.
   Coefficients are in increasing degree. The matrix is xI-H, with
   H[i,j]=1 for i=j+1, 2 for j=i+1,i+2,i+6, and 0 otherwise. -/
namespace CPDB11

def addPoly : List Int → List Int → List Int
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x+y) :: addPoly xs ys

def scalePoly (a : Int) (xs : List Int) : List Int := xs.map (a * ·)

def hEntry (i j : Nat) : Int :=
  if i == j + 1 then 1
  else if j == i + 1 || j == i + 2 || j == i + 6 then 2
  else 0

/-- Laplace expansion in the first remaining row. `fuel` equals number of
    remaining columns, and `cols` lists them in original order. At a diagonal
    entry the polynomial x multiplies by shifting coefficients; a nonzero
    off-diagonal entry multiplies by -H[i,j]. A zero entry is skipped. -/
def laplace : Nat → Nat → List Nat → List Int
  | 0, _, _ => [1]
  | fuel+1, i, cols =>
    (cols.zipIdx).foldl (fun acc (j,pos) =>
      let sign : Int := if pos % 2 == 0 then 1 else -1
      if i == j then
        addPoly acc (0 :: scalePoly sign (laplace fuel (i+1) (cols.eraseIdx pos)))
      else
        let a := - hEntry i j
        if a == 0 then acc
        else addPoly acc (scalePoly (sign*a) (laplace fuel (i+1) (cols.eraseIdx pos)))) []

def characteristic (n : Nat) : List Int := laplace n 0 (List.range n)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem exact_characteristic : characteristic 8 = [-8,-100,-56,80,60,-12,-14,0,1] := by
  decide

/-- The coefficient of x strictly exceeds the conjectured bound in modulus. -/
theorem coefficient_counterexample : (characteristic 8)[1]! = -100 ∧ (characteristic 8)[1]!.natAbs > 96 := by
  rw [exact_characteristic]
  decide

#print axioms exact_characteristic
#print axioms coefficient_counterexample
end CPDB11
