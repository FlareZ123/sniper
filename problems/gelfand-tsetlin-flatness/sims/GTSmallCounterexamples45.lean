import Std

/-! Independent finite checks for the smaller counterexamples.
The representation-theoretic and integral-specialization bridges are analytic.
Rows and list indices are zero-based, whereas manuscript J_i indices are one-based. -/
namespace GTSmall45
abbrev Shape := List Nat

def addable (s : Shape) : List Nat :=
  (List.range (s.length+1)).filter (fun i => i == 0 || s[i-1]! > s[i]!)
def content (s : Shape) (i : Nat) : Int := (s[i]! : Int) - (i : Int)
def add (s : Shape) (i : Nat) : Shape :=
  if i == s.length then s ++ [1] else s.set i (s[i]!+1)
def removable (s : Shape) : List Nat :=
  (List.range s.length).filter (fun i => s[i]! > s[i+1]!)
def degreeStep (p : Int) (s : Shape) (i : Nat) : Int :=
  let c := content s i - 1
  let a := (addable s).filter (fun j => j > i && (content s j - c) % p == 0)
  let r := (removable s).filter (fun j => j > i && (content s j - 1 - c) % p == 0)
  (a.length : Int) - (r.length : Int)

structure State where
  shape : Shape
  b : List Int
  degree : Int
  deriving DecidableEq, BEq, Repr

def next (p r : Int) (s : State) : List State :=
  ((addable s.shape).filter (fun i => content s.shape i % p == r)).map
    (fun i =>
      let sh := add s.shape i
      ⟨sh, s.b ++ [(content s.shape i - r)/p], s.degree + degreeStep p sh i⟩)
def states (p : Int) (w : List Int) : List State :=
  w.foldl (fun ss r => ss.flatMap (next p r)) [⟨[], [], 0⟩]
def cornerDegrees (ss : List State) : List Int :=
  ss.flatMap (fun s => ((ss.filter (fun t => s.shape == t.shape)).map (fun t => s.degree+t.degree)))
def positiveEven (ss : List State) : Nat :=
  ((cornerDegrees ss).filter (fun d => d > 0 && d % 2 == 0)).length

def word15 : List Int := [0,4,3,2,1,0,2,3,4,1,0,4,3,2,3]
def word16 : List Int := [0,1,2,0,1,2,0,1,0,2,0,1,2,0,1,0]
def word13 : List Int := [0,1,2,0,1,2,0,1,0,2,1,0,1]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem word15_length : word15.length = 15 := by decide +kernel
theorem word16_length : word16.length = 16 := by decide +kernel
theorem word13_length : word13.length = 13 := by decide +kernel

theorem word15_shapes : (states 5 word15).map (fun s => (s.shape,s.degree)) =
  [([6,5,2,2],1),([5,5,3,2],0),([4,2,2,2,2,1,1,1],1),([4,2,2,2,1,1,1,1,1],0)] := by decide +kernel

theorem word15_bound : 1 + positiveEven (states 5 word15) = 3 ∧ (states 5 word15).length = 4 := by decide +kernel

theorem word16_shapes : (states 3 word16).map (fun s => (s.shape,s.degree)) =
  [([4,3,3,2,2,1,1],0),([4,3,3,2,2,1,1],0)] := by decide +kernel

theorem word16_bound : 1 + positiveEven (states 3 word16) = 1 ∧ (states 3 word16).length = 2 := by decide +kernel

def points13 : List (List Int) :=
 [[0,0,0,1,1,-1,0,-1,-1,1,0,2,2],
  [0,0,0,1,1,-1,0,-1,-1,-1,0,0,-1],
  [0,0,0,1,1,-1,0,-1,-1,-2,-2,-2,0],
  [0,0,-1,0,-1,0,1,1,-1,1,0,2,2],
  [0,0,-1,0,-1,0,1,1,-1,-1,0,0,-1],
  [0,0,-1,0,-1,0,1,1,-1,-2,-2,-2,0],
  [0,0,-1,0,-1,0,1,0,-1,-1,1,0,-1],
  [0,0,-1,0,-1,0,1,0,-1,-1,-1,0,1],
  [0,0,-1,0,-1,0,1,0,-1,-2,-2,-2,1],
  [0,0,-1,0,-1,0,-1,0,1,-1,1,0,-1],
  [0,0,-1,0,-1,0,-1,0,1,-1,-1,0,1],
  [0,0,-1,0,-1,0,-1,0,1,-2,-2,-2,1]]

theorem word13_points : (states 3 word13).map State.b = points13 := by decide +kernel

theorem word13_corner : ((cornerDegrees (states 3 word13)).filter (· == 4)).length = 4 := by decide +kernel

def dual13 : List (List Int) :=
 [[-1,1,0,1,-1,0,0,0,0,0,0,0],
  [-1,0,1,1,0,-1,0,0,0,0,0,0],
  [0,-2,2,0,0,0,1,1,-2,0,0,0],
  [0,0,0,0,0,0,-1,1,0,1,-1,0],
  [0,-2,2,0,0,0,-1,1,0,2,0,-2]]
def applyDual (l : List Int) (f : List Int → Int) : Int :=
  ((l.zip points13).map (fun (a,t) => a*f t)).sum
def affineChecks : List (List Int) := dual13.map (fun l =>
  applyDual l (fun _ => 1) :: (List.range 13).map (fun i => applyDual l (fun t => t[i]!)))

theorem kills_affine : affineChecks = List.replicate 5 (List.replicate 14 0) := by decide +kernel

def monomials : List (Nat × Nat) := [(2,9),(2,10),(6,9),(6,10),(7,9)]
def quadraticMatrix : List (List Int) := dual13.map (fun l =>
  monomials.map (fun (i,j) => applyDual l (fun t => t[i]! * t[j]!)))

theorem matrix_exact : quadraticMatrix =
  [[-2,0,2,0,4],[-3,-2,3,2,6],[-2,-4,2,4,2],[0,0,0,-4,0],[-2,-4,-2,-8,2]] := by decide +kernel

def det (n : Nat) (m : List (List Int)) : Int := match n with
  | 0 => 1
  | k+1 => ((List.range (k+1)).map (fun j =>
      (if j%2==0 then 1 else -1) * m[0]![j]! *
      det k (m.drop 1 |>.map (fun row => row.take j ++ row.drop (j+1))))).sum

theorem matrix_det : det 5 quadraticMatrix = 128 := by decide +kernel
theorem matrix_unit : det 5 quadraticMatrix % 3 = 2 := by decide +kernel

def negWord (p : Int) (w : List Int) : List Int := w.map (fun r => (-r)%p)

theorem word13_distinct_conjugate : negWord 3 word13 ≠ word13 := by decide +kernel
theorem word15_distinct_conjugate : negWord 5 word15 ≠ word15 := by decide +kernel
theorem word16_distinct_conjugate : negWord 3 word16 ≠ word16 := by decide +kernel

#print axioms word15_length
#print axioms word16_length
#print axioms word13_length
#print axioms word15_shapes
#print axioms word15_bound
#print axioms word16_shapes
#print axioms word16_bound
#print axioms word13_points
#print axioms word13_corner
#print axioms kills_affine
#print axioms matrix_exact
#print axioms matrix_det
#print axioms matrix_unit
#print axioms word13_distinct_conjugate
#print axioms word15_distinct_conjugate
#print axioms word16_distinct_conjugate
end GTSmall45
