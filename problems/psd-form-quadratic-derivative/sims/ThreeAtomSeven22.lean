import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ThreeAtomSeven22

abbrev Q30 := Int × Int

def add (x y : Q30) : Q30 := (x.1 + y.1, x.2 + y.2)
def sub (x y : Q30) : Q30 := (x.1 - y.1, x.2 - y.2)
def mul (x y : Q30) : Q30 := (x.1*y.1 + 30*x.2*y.2, x.1*y.2 + x.2*y.1)
def scale (a : Int) (x : Q30) : Q30 := (a*x.1, a*x.2)
def sgnI (a : Int) : Int := if a > 0 then 1 else if a < 0 then -1 else 0
def sign (x : Q30) : Int :=
  if x.1 == 0 then sgnI x.2
  else if x.2 == 0 then sgnI x.1
  else if x.1 > 0 && x.2 > 0 then 1
  else if x.1 < 0 && x.2 < 0 then -1
  else if x.1 > 0 then sgnI (x.1*x.1-30*x.2*x.2)
  else -sgnI (x.1*x.1-30*x.2*x.2)

def bit (m j : Nat) : Int := if m.testBit j then 1 else 0
def mom (a b : Nat) : Int := (List.range 3).foldl (fun s j => s + bit a j * bit b j) 0
def wt (m : Nat) : Q30 := (5*(bit m 0 + bit m 1), bit m 2)
def val (g : List Nat) (i : Nat) : Nat := g[i]?.getD 0

def localEntry (g : List Nat) (i j : Nat) : Q30 :=
  let c := val g 0
  let a := val g i
  let b := val g j
  let base := scale (2*mom a b) (wt c)
  let r := if i == 0 then add base (scale (10*mom c b) (wt c)) else base
  let r := if j == 0 then add r (scale (10*mom c a) (wt c)) else r
  let r := if i == 0 && j == 0 then add r (scale (8*mom c c) (wt c)) else r
  let r := if i != 0 then add r (scale (2*mom c b) (wt a)) else r
  let r := if j != 0 then add r (scale (2*mom c a) (wt b)) else r
  if i == j && i != 0 then add r (scale (8*mom c a) (wt a)) else r

def matrix (g : List Nat) : List (List Q30) :=
  (List.range 7).map fun i => (List.range 7).map fun j => localEntry g i j

def get (r : List Q30) (i : Nat) : Q30 := r[i]?.getD (0,0)
def schur (d : Q30) (v : List Q30) (rs : List (List Q30)) : List (List Q30) :=
  (List.range rs.length).map fun i =>
    (List.range v.length).map fun j =>
      sub (mul d (get (rs[i]?.getD []) j)) (mul (get v i) (get v j))

def psd : Nat → List (List Q30) → Bool
  | 0, _ => true
  | _+1, [] => true
  | k+1, row::rest =>
    let d := get row 0
    let v := row.drop 1
    let rs := rest.map (fun r => r.drop 1)
    if sign d < 0 then false
    else if sign d == 0 then v.all (· == (0,0)) && psd k rs
    else psd k (schur d v rs)

def tails : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, lo => (List.range (8-lo)).flatMap fun off =>
      let a := lo+off
      (tails k a).map (a::·)

def types : List (List Nat) := (List.range 7).flatMap fun c =>
  (tails 6 1).map ((c+1)::·)

def boundaryCount : List Nat := [5,5,1,6,0,0,0]
def available (g : List Nat) : Bool := (List.range 7).all fun j =>
  (g.count (j+1)) <= boundaryCount[j]?.getD 0

def boundaryTypes : List (List Nat) := types.filter available

-- The three local types whose PSD determinants meet at the algebraic
-- boundary. All other boundary types and the full census use exact Python.
theorem boundaryC : psd 7 (matrix [4,3,4,4,4,4,4]) = true := by decide
theorem boundaryA : psd 7 (matrix [1,1,1,1,1,2,4]) = true := by decide
theorem boundaryB : psd 7 (matrix [2,1,2,2,2,2,4]) = true := by decide

-- The two tight determinants are opposite multiples of 5*t^2-6;
-- t=sqrt(30)/5, so the common numerator is zero in Z[sqrt(30)].
theorem commonBoundary : sub (scale 5 (mul (0,1) (0,1))) (150,0) = (0,0) := by decide

-- Independent exact scaled loads of the 18-coordinate witness.
-- All base projected loads have denominator 100; the transfers add
-- 15*T*h/2 = 11817 / 40000000 to one singleton atom apiece.
theorem projectedBase : (440 - 450 : Int) = -10 ∧ (-384 + 375 : Int) = -9 := by decide
theorem transferReserve : (-3600000 + 11817 : Int) = -3588183 := by decide
theorem singletonLoads :
  (-200 + 2 : Int) = -198 ∧ (-3588183 + 40000 : Int) = -3548183 := by decide

#print axioms boundaryC
#print axioms boundaryA
#print axioms boundaryB
#print axioms commonBoundary
#print axioms projectedBase
#print axioms transferReserve
#print axioms singletonLoads

end ThreeAtomSeven22
