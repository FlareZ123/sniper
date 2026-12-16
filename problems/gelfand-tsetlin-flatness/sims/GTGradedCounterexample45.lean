import Std

/-! Finite certificate for the n=25, p=5 graded-corner obstruction.
The representation-theoretic interpretation (Brundan--Kleshchev and
Hu--Mathas) and the DVR argument are in the accompanying manuscript.
All rows, columns, and coordinate indices here are zero-based. -/
namespace GT45

abbrev Shape := List Nat

def word : List Int := [0,1,2,4,0,3,3,1,4,4,0,1,2,3,1,0,2,1,2,3,4,0,0,1,3]

def addable (s : Shape) : List Nat :=
  (List.range (s.length+1)).filter (fun i => i == 0 || s[i-1]! > s[i]!)

def content (s : Shape) (i : Nat) : Int := (s[i]! : Int) - (i : Int)

def add (s : Shape) (i : Nat) : Shape :=
  if i == s.length then s ++ [1] else s.set i (s[i]!+1)

def removable (s : Shape) : List Nat :=
  (List.range s.length).filter (fun i => s[i]! > s[i+1]!)

def degreeStep (s : Shape) (i : Nat) : Int :=
  let c := content s i - 1
  let a := (addable s).filter (fun j => j > i && (content s j - c) % 5 == 0)
  let r := (removable s).filter (fun j => j > i && (content s j - 1 - c) % 5 == 0)
  (a.length : Int) - (r.length : Int)

structure State where
  shape : Shape
  b : List Int
  degree : Int
  deriving DecidableEq, BEq, Repr

def next (r : Int) (s : State) : List State :=
  ((addable s.shape).filter (fun i => content s.shape i % 5 == r)).map
    (fun i =>
      let sh := add s.shape i
      ⟨sh, s.b ++ [(content s.shape i - r)/5], s.degree + degreeStep sh i⟩)

def states : List State := word.foldl (fun ss r => ss.flatMap (next r)) [⟨[], [], 0⟩]

def tail : List (List Int) :=
  [[0,0,0,1,1,1,2,-1,2,0],
   [0,0,0,1,1,1,-1,2,2,0],
   [0,0,0,1,0,0,1,-1,1,1],
   [0,0,0,1,0,0,-1,1,1,1],
   [0,0,0,-1,0,-1,0,-1,-1,-1],
   [0,0,0,-1,0,-1,-1,0,-1,-1],
   [-1,-1,-1,0,0,-2,0,-1,0,-2],
   [-1,-1,-1,0,0,-2,-1,0,0,-2]]

def points : List (List Int) := ([0,-1] : List Int).flatMap (fun x =>
  ([0,-1] : List Int).flatMap (fun y => tail.map (fun t =>
    [0,0,0,-1,0,x,-1-x,0,y,-1-y,1,1,-1,-1,-1] ++ t)))

def hist (sh : Shape) : List Int :=
  ([-3,-2,-1,0,1,2,3,4] : List Int).flatMap (fun d =>
    List.replicate ((states.filter (fun s => s.shape == sh && s.degree == d)).length) d)

def cornerEight : Nat :=
  (states.flatMap (fun s => states.filter (fun t => s.shape == t.shape && s.degree+t.degree == 8))).length

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem word_length : word.length = 25 := by decide +kernel
theorem state_count : states.length = 32 := by decide +kernel
theorem product_points : states.map State.b = points := by decide +kernel

theorem hist_one : hist [7,5,4,2,2,2,2,1] = [-3,-1,-1,-1,1,1,1,3] := by decide +kernel
theorem hist_two : hist [7,5,4,4,3,2] = [-2,0,0,0,2,2,2,4] := by decide +kernel
theorem hist_three : hist [9,8,4,2,1,1] = [-3,-1,-1,-1,1,1,1,3] := by decide +kernel
theorem hist_four : hist [12,5,4,2,1,1] = [-2,0,0,0,2,2,2,4] := by decide +kernel
theorem graded_corner_eight : cornerEight = 2 := by decide +kernel

def dual : List (List Int) :=
  [[2,-2,-3,3,0,0,0,0],[1,-1,0,0,-3,3,0,0],[1,-1,0,0,0,0,-3,3]]

def applyDual (l : List Int) (f : List Int → Int) : Int :=
  ((l.zip tail).map (fun (a,t) => a*f t)).sum

def affineChecks : List (List Int) := dual.map (fun l =>
  applyDual l (fun _ => 1) :: (List.range 10).map (fun i => applyDual l (fun t => t[i]!)))

theorem kills_affine : affineChecks = List.replicate 3 (List.replicate 11 0) := by decide +kernel

def quadratics : List (List Int) := dual.map (fun l =>
  [0,3,4].map (fun i => applyDual l (fun t => t[i]! * t[6]!)))

theorem quadratic_matrix : quadratics = [[0,0,6],[0,6,3],[3,3,3]] := by decide +kernel

def det3 (m : List (List Int)) : Int :=
  let a := m[0]!; let b := m[1]!; let c := m[2]!
  a[0]!*(b[1]!*c[2]!-b[2]!*c[1]!)-a[1]!*(b[0]!*c[2]!-b[2]!*c[0]!)+a[2]!*(b[0]!*c[1]!-b[1]!*c[0]!)

theorem determinant : det3 quadratics = -108 := by decide +kernel
theorem determinant_unit : det3 quadratics % 5 = 2 := by decide +kernel

#print axioms word_length
#print axioms state_count
#print axioms product_points
#print axioms hist_one
#print axioms hist_two
#print axioms hist_three
#print axioms hist_four
#print axioms graded_corner_eight
#print axioms kills_affine
#print axioms quadratic_matrix
#print axioms determinant
#print axioms determinant_unit
end GT45
