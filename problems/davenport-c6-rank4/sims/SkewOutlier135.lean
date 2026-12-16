import Lean

namespace SkewOutlier135

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def E : List Nat := [4,5,8,10]
def U : List Nat := (List.range 16).filter (fun g => g >= 4 && !(E.contains g))
def Q : List Nat := [6,12,13,15]
def d : List Int := [-1,0,-1,1]
def hit (w g : Nat) : Bool :=
  ((List.range 4).map (fun i => (w / 2^i % 2) * (g / 2^i % 2))).sum % 2 == 1
def gap (w : Nat) : Int :=
  (U.map (fun g => if hit w g then (if Q.contains g then -1 else 1) else 0)).sum +
  ((E.zip d).map (fun (g,a) => if hit w g then 1-2*a else 0)).sum
def flips (w : Nat) : List Int :=
  (E.zip d).map (fun (g,a) => if hit w g then 1-a else a)
def gaps : List Int := (List.range 16).map gap
def ties : List Nat := (List.range 16).filter (fun w => gap w == 0)
def caps : List Int := [2,0,1,0]
def feasible (w b : Nat) : Bool :=
  let e := flips w
  let bp := if hit w 4 then 1-b else b
  0 <= 2 + e.getD 0 0 - Int.ofNat bp &&
  2 + e.getD 0 0 - Int.ofNat bp <= 4 &&
  ((caps.drop 1).zip (e.drop 1)).all (fun (m,a) => 0 <= m+a && m+a <= 2*m+1)

theorem full_profile_exact :
  gaps = [0,2,0,0,2,4,2,2,2,4,2,2,8,2,8,8] ∧
  ties = [0,2,3] ∧
  (ties.map flips) = [[-1,0,-1,1],[-1,0,-1,0],[-1,1,-1,0]] ∧
  ties.all (fun w => !(hit w 4)) = true := by decide

theorem both_actual_statuses_feasible :
  ties.all (fun w => feasible w 0 && feasible w 1) = true := by decide

def transform (images : List Nat) (g : Nat) : Nat :=
  ((images.zipIdx).filter (fun p => g / 2^p.2 % 2 == 1)).foldl (fun v p => v ^^^ p.1) 0
def validSymmetry (images want : List Nat) : Bool :=
  let a := (List.range 16).map (transform images)
  a.all (fun i => a.count i == 1) &&
  (List.range 12).all (fun i => U.contains (transform images (i+4)) || E.contains (transform images (i+4))) &&
  E.map (transform images) == want

theorem transitive_mark_symmetries :
  validSymmetry [1,2,5,8] [5,4,8,10] = true ∧
  validSymmetry [1,2,4,10] [4,5,10,8] = true ∧
  validSymmetry [2,1,8,4] [8,10,4,5] = true := by decide

#print axioms full_profile_exact
#print axioms both_actual_statuses_feasible
#print axioms transitive_mark_symmetries

end SkewOutlier135
