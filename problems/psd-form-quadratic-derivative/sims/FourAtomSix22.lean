import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace FourAtomSix22

abbrev Matrix := List (List Int)
def bit (m j : Nat) : Int := if m.testBit j then 1 else 0
def mom (a b : Nat) : Int := (List.range 4).foldl (fun s j => s + bit a j * bit b j) 0
def wt (w : List Int) (m : Nat) : Int :=
  (List.range 4).foldl (fun s j => s + w[j]?.getD 0 * bit m j) 0
def val (g : List Nat) (i : Nat) : Nat := g[i]?.getD 0

def entry (w : List Int) (g : List Nat) (i j : Nat) : Int :=
  let c := val g 0
  let a := val g i
  let b := val g j
  2 * wt w c * mom a b +
  (if i == 0 then 10 * wt w c * mom c b else 2 * wt w a * mom c b) +
  (if j == 0 then 10 * wt w c * mom c a else 2 * wt w b * mom c a) +
  (if i == j then 8 * wt w a * mom c a else 0)

def matrix (w : List Int) (g : List Nat) : Matrix :=
  (List.range 6).map fun i => (List.range 6).map fun j => entry w g i j

def get (r : List Int) (i : Nat) : Int := r[i]?.getD 0
def schur (d : Int) (v : List Int) (rs : Matrix) : Matrix :=
  (List.range rs.length).map fun i => (List.range v.length).map fun j =>
    d * get (rs[i]?.getD []) j - get v i * get v j

def psd : Nat → Matrix → Bool
  | 0, _ => true
  | _+1, [] => true
  | k+1, row::rest =>
    let d := get row 0
    let v := row.drop 1
    let rs := rest.map (fun r => r.drop 1)
    if d < 0 then false
    else if d == 0 then v.all (· == 0) && psd k rs
    else psd k (schur d v rs)

def masks (d : List Nat) : List Nat := (List.range 15).filter fun j => d[j]?.getD 0 > 0

def dec (d : List Nat) (m : Nat) : List Nat :=
  (List.range 15).map fun j => if j == m-1 then d[j]?.getD 0 - 1 else d[j]?.getD 0

def tails : Nat → List Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | k+1, d, lo => (List.range (16-lo)).flatMap fun off =>
    let a := lo + off
    if d[a-1]?.getD 0 > 0 then (tails k (dec d a) a).map (a::·) else []

def types (d : List Nat) : List (List Nat) := (masks d).flatMap fun j =>
  let c := j+1
  (tails 5 (dec d c) 1).map (c::·)

def finalA : List Nat := [4,2,0,3,1,0,1,4,0,1,0,0,0,1,0]
def finalB : List Nat := [4,2,1,3,0,0,1,4,0,0,0,1,0,1,0]
def finalWeight : List Int := [14,11,12,14]

def covered (d : List Nat) (w : List Int) : Bool :=
  (types d).all fun g => psd 6 (matrix w g)

-- Kernel-checked actual boundary and singular matrices; the complete
-- 3932 residual types and full pattern census are covered by exact C++.
theorem uniform_bad_single : psd 6 (matrix [1,1,1,1] [1,1,1,1,1,14]) = false := by decide
theorem uniform_bad_mixed : psd 6 (matrix [1,1,1,1] [1,1,1,1,3,14]) = false := by decide
theorem uniform_other_center : psd 6 (matrix [1,1,1,1] [14,1,1,1,1,3]) = true := by decide
theorem finalA_singular : psd 6 (matrix finalWeight [1,4,4,4,10,14]) = true := by decide
theorem finalB_singular : psd 6 (matrix finalWeight [1,4,4,4,8,12]) = true := by decide
theorem finalA_bad_support_fixed : psd 6 (matrix finalWeight [1,1,1,1,5,14]) = true := by decide
theorem finalB_bad_support_fixed : psd 6 (matrix finalWeight [1,1,1,1,3,14]) = true := by decide
-- Direct evaluation of the complete final families as a supplemental check.
#eval (types finalA).length
#eval (types finalB).length
#eval covered finalA finalWeight
#eval covered finalB finalWeight

#print axioms uniform_bad_single
#print axioms uniform_bad_mixed
#print axioms uniform_other_center
#print axioms finalA_singular
#print axioms finalB_singular
#print axioms finalA_bad_support_fixed
#print axioms finalB_bad_support_fixed

end FourAtomSix22
