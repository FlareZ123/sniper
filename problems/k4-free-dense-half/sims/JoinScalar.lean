import Lean
namespace JoinScalar

def pLo (k : Nat) : Nat := [0,0,0,370,370,375,375,380,380,380][k]!
def pHi (k : Nat) : Nat := [0,0,0,445,440,430,425,420,420,415][k]!
def rhoNum (k : Nat) : Nat := 290 + (10-k) + (10-k)^2
-- rho <= rhoNum/841, p endpoints given in thousandths.
def endpointCheck (k : Nat) : Bool :=
  let r := rhoNum k
  let l := pLo k
  let u := pHi k
  decide (6498 * (2*841*l*(1000-l)+r*l*l) < 425*8*841*1000^2 ∧
          6498 * (841*u*1000-(1682-r)*u*u) < 425*2*841*1000^2 ∧
          841*1000 < 2*(1682-r)*u ∧ l ≤ u ∧ u ≤ 500)

theorem endpoint_checks : ([3,4,5,6,7,8,9].all endpointCheck) = true := by decide

def adj (k i j : Nat) : Nat :=
  let n := 3*k-1
  let d := (j+n-i)%n
  if k ≤ d ∧ d ≤ 2*k-1 then 1 else 0

def B (k i j : Nat) : Nat :=
  let n := 3*k-1
  let d := (j+n-i)%n
  if d=0 ∨ d=k ∨ d=2*k-1 then 1 else 0

def matrixCheck (k : Nat) : Bool :=
  let ids := List.range (3*k-1)
  ids.all (fun i => ids.all (fun j =>
    decide ((ids.map (fun h => adj k i h * B k h j)).sum = (if i=j then 2 else 1))))

theorem matrix_checks : ([3,4,5,6,7,8,9].all matrixCheck) = true := by decide

def fold (k i : Nat) : Nat := i-1-(if i>k-1 then 1 else 0)-(if i>2*k-1 then 1 else 0)
def foldCheck (k : Nat) : Bool :=
  let ids := (List.range (3*k-1)).drop 1
  ids.all (fun i => ids.all (fun j =>
    decide (fold k i < 3*(k-1)-1 ∧ (adj k i j=1 → adj (k-1) (fold k i) (fold k j)=1))))

theorem fold_checks : ([2,3,4,5,6,7,8,9].all foldCheck) = true := by decide

theorem heavy_strict : (7*6498 : Nat) < 425*108 ∧ (6498 : Nat) < 425*16 := by decide

theorem int128_safety :
  6498*((1000*29*2^30)^2 : Nat) < 2^127 ∧
  850*((1000*29*2^30)^2 : Nat) < 2^127 ∧
  1000*29*2^30 < (2^63 : Nat) ∧
  (1000*29*2^30 : Nat)%19 ≠ 0 := by decide

theorem interval_safety : (16*2^40 : Nat) < 2^63 ∧ (16*2^40 : Nat)^2 < 2^127 := by decide

theorem leaf_accounting : (17907 : Nat)=2*(6+3132+3017+18+2781)-1 ∧
    (77777 : Nat)=2*38896-15 ∧ (116202 : Nat)=2*58108-14 ∧
    (118707 : Nat)=2*59359-11 ∧ (4566 : Nat)=2*2288-10 := by decide

#print axioms endpoint_checks
#print axioms matrix_checks
#print axioms fold_checks
#print axioms heavy_strict
#print axioms int128_safety
#print axioms interval_safety
#print axioms leaf_accounting
end JoinScalar
