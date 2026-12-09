import Std

/- Explicit optimal-degree polynomial certificate for rank-one q-matroid
   summands of dimensions 5 and 5 over F_3. Polynomial arithmetic is encoded
   by base-three coefficient digits; the manuscript proves the bridge to
   q-matroid representations and to evaluation in extension degree >= 13. -/
namespace TernaryHeightFive48
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def digit (a i : Nat) : Nat := a / 3^i % 3

def addAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (a%3+b%3)%3 + 3*addAux n (a/3) (b/3)

def add (a b : Nat) : Nat := addAux 13 a b

def scaleAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, c => (a%3*c)%3+3*scaleAux n (a/3) c

def scale (a c : Nat) : Nat := scaleAux 13 a c

def mulAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => add (scale a (b%3)) (3*mulAux n a (b/3))

def mul (a b : Nat) : Nat := mulAux 9 a b

def span (basis : List Nat) : List Nat := basis.foldl
  (fun vs x => vs.flatMap fun a => [a, add a x, add a (scale x 2)]) [0]

-- Distinct increasing leading degrees, with monic basis rows. The points
-- with largest nonzero coefficient at each row are exactly x + old span.
def levels : List Nat → List Nat → List (List Nat)
  | [], _ => []
  | x::xs, old => (old.map (add x)) :: levels xs
    (old.flatMap fun a => [a, add a x, add a (scale x 2)])

def aBasis : List Nat := [1,3,9,27,81]
def bBasis : List Nat := [10,271,818,2410,6758]
def aLevels : List (List Nat) := levels aBasis [0]
def bLevels : List (List Nat) := levels bBasis [0]

def productLevel (d : Nat) : List Nat := (List.range 5).flatMap fun i =>
  (List.range 5).flatMap fun j =>
    if i + ([2,5,6,7,8][j]!) == d then
      (aLevels[i]!).flatMap fun a => (bLevels[j]!).map (mul a)
    else []

def strict : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::t => a < b && strict (b::t)

def checkLevel (d : Nat) : Bool :=
  let ps := productLevel d
  ps.all (fun v => 3^d <= v && v < 2*3^d) && strict (ps.mergeSort (· ≤ ·))

theorem points_counts : aLevels.map List.length = [1,3,9,27,81] ∧
  bLevels.map List.length = [1,3,9,27,81] := by decide

theorem row_degrees : aBasis.all (fun p => p > 0) = true ∧
  (bBasis.zip [2,5,6,7,8]).all (fun (p,d) => 3^d <= p && p < 2*3^d) = true := by decide

theorem level2 : checkLevel 2 = true := by native_decide
theorem level3 : checkLevel 3 = true := by native_decide
theorem level4 : checkLevel 4 = true := by native_decide
theorem level5 : checkLevel 5 = true := by native_decide
theorem level6 : checkLevel 6 = true := by native_decide
theorem level7 : checkLevel 7 = true := by native_decide
theorem level8 : checkLevel 8 = true := by native_decide
theorem level9 : checkLevel 9 = true := by native_decide
theorem level10 : checkLevel 10 = true := by native_decide
theorem level11 : checkLevel 11 = true := by native_decide
theorem level12 : checkLevel 12 = true := by native_decide

theorem level_sizes : (List.range 13).map (fun d => (productLevel d).length) =
  [0,0,1,3,9,30,99,81,324,972,2187,4374,6561] := by decide

#print axioms points_counts
#print axioms row_degrees
#print axioms level2
#print axioms level3
#print axioms level4
#print axioms level5
#print axioms level6
#print axioms level7
#print axioms level8
#print axioms level9
#print axioms level10
#print axioms level11
#print axioms level12
#print axioms level_sizes
end TernaryHeightFive48
