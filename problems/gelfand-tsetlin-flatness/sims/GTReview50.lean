import Std

namespace GTReview50

abbrev Shape := List Nat

def row (s : Shape) (r : Nat) : Nat := s[r]?.getD 0

def addable (s : Shape) (r : Nat) : Prop :=
  r ≤ s.length ∧ (r = 0 ∨ row s r < row s (r - 1))

instance (s : Shape) (r : Nat) : Decidable (addable s r) := by
  unfold addable; infer_instance

def removable (s : Shape) (r : Nat) : Prop :=
  r < s.length ∧ row s (r + 1) < row s r

instance (s : Shape) (r : Nat) : Decidable (removable s r) := by
  unfold removable; infer_instance

def content (s : Shape) (r : Nat) : Int := (row s r : Int) - r

def add (s : Shape) (r : Nat) : Shape :=
  if r = s.length then s ++ [1] else s.set r (row s r + 1)

def sameResidue (p : Nat) (i : Nat) (c : Int) : Prop := c % (p : Int) = i
instance (p i : Nat) (c : Int) : Decidable (sameResidue p i c) := by
  unfold sameResidue; infer_instance

-- Hu--Mathas degree increment, in the NEW diagram, not the old one.
def degreeInc (p i : Nat) (t : Shape) (r : Nat) : Int :=
  let a := (List.range (t.length+1)).filter (fun j => decide (r < j ∧ addable t j ∧ sameResidue p i (content t j)))
  let b := (List.range t.length).filter (fun j => decide (r < j ∧ removable t j ∧ sameResidue p i (content t j - 1)))
  (a.length : Int) - b.length

structure Path where
  shape : Shape
  deg : Int
  rows : List Nat
  contents : List Int
  deriving DecidableEq, Repr

def initial : Path := ⟨[],0,[],[]⟩

def extend (p i : Nat) (s : Path) (r : Nat) : Path :=
  let t := add s.shape r
  ⟨t, s.deg + degreeInc p i t r, s.rows ++ [r], s.contents ++ [content s.shape r]⟩

def steps (p i : Nat) (s : Path) : List Path :=
  ((List.range (s.shape.length+1)).filter (fun r => decide (addable s.shape r ∧ sameResidue p i (content s.shape r)))).map (extend p i s)

def Step (p i : Nat) (s t : Path) : Prop :=
  ∃ r, addable s.shape r ∧ sameResidue p i (content s.shape r) ∧ t = extend p i s r

theorem steps_exact (p i : Nat) (s t : Path) : t ∈ steps p i s ↔ Step p i s t := by
  simp only [steps, List.mem_map, List.mem_filter, List.mem_range, decide_eq_true_eq, Step]
  constructor
  · rintro ⟨r,⟨_,ha,hr⟩,he⟩
    exact ⟨r,ha,hr,he.symm⟩
  · rintro ⟨r,ha,hr,he⟩
    exact ⟨r,⟨by have := ha.1; omega,ha,hr⟩,he.symm⟩

def pathsFrom (p : Nat) : List Nat → Path → List Path
  | [], s => [s]
  | i::is, s => (steps p i s).flatMap (pathsFrom p is)

def IsPathFrom (p : Nat) : List Nat → Path → Path → Prop
  | [], s,t => t=s
  | i::is,s,t => ∃ u, Step p i s u ∧ IsPathFrom p is u t

theorem pathsFrom_exact (p : Nat) (w : List Nat) (s t : Path) :
    t ∈ pathsFrom p w s ↔ IsPathFrom p w s t := by
  induction w generalizing s with
  | nil => simp [pathsFrom, IsPathFrom]
  | cons i is ih => simp [pathsFrom, IsPathFrom, List.mem_flatMap, steps_exact, ih]

def paths (p : Nat) (w : List Nat) : List Path := pathsFrom p w initial

def IsPath (p : Nat) (w : List Nat) (t : Path) : Prop := IsPathFrom p w initial t

theorem paths_exact (p : Nat) (w : List Nat) (t : Path) : t ∈ paths p w ↔ IsPath p w t :=
  pathsFrom_exact p w initial t

-- Count one basis vector for each unordered pair of paths of equal final
-- shape and positive even degree sum (fixed space of the cellular *).
def posPair (s t : Path) : Bool := decide (s.shape=t.shape ∧ 0 < s.deg+t.deg ∧ (s.deg+t.deg)%2=0)
def unorderedPositive : List Path → Nat
  | [] => 0
  | s::ss => ((s::ss).filter (posPair s)).length + unorderedPositive ss

def orderedPositive (ss : List Path) : Nat :=
  (ss.map fun s => (ss.filter (posPair s)).length).foldl (·+·) 0

def obstruction (p : Nat) (w : List Nat) : Prop :=
  (paths p w).Nodup ∧ 1 + unorderedPositive (paths p w) < (paths p w).length
instance (p : Nat) (w : List Nat) : Decidable (obstruction p w) := by unfold obstruction; infer_instance

def w5 : List Nat := [0,4,3,2,1,0,2,3,4,1,0,4,3,2,3]
def w3 : List Nat := [0,1,2,0,1,2,0,1,0,2,0,1,2,0,1,0]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w5_exact : ((paths 5 w5).map fun t => (t.shape,t.deg)) =
  [([6,5,2,2],1),([5,5,3,2],0),([4,2,2,2,2,1,1,1],1),([4,2,2,2,1,1,1,1,1],0)] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w5_ordered : (paths 5 w5).Nodup ∧ (paths 5 w5).length = 4 ∧ orderedPositive (paths 5 w5) = 2 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w3_exact : ((paths 3 w3).map fun t => (t.shape,t.deg)) =
 [([4,3,3,2,2,1,1],0),([4,3,3,2,2,1,1],0)] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w3_ordered : (paths 3 w3).Nodup ∧ (paths 3 w3).length = 2 ∧ orderedPositive (paths 3 w3) = 0 := by decide +kernel

#print axioms steps_exact
#print axioms paths_exact
#print axioms w5_exact
#print axioms w5_ordered
#print axioms w3_exact
#print axioms w3_ordered

def normalized (p : Nat) (w : List Nat) (t : Path) : List Int :=
  List.zipWith (fun (c : Int) (i : Nat) => (c - (i : Int)) / (p : Int)) t.contents w

def points (p : Nat) (w : List Nat) : List (List Int) := (paths p w).map (normalized p w)
def entry (x : List Int) (i : Nat) : Int := x[i]?.getD 0

def isum (l : List Int) : Int := l.foldl (·+·) 0
def dot (x y : List Int) : Int := isum (List.zipWith (·*·) x y)
def ev (ps : List (List Int)) (is : List Nat) : List Int :=
  ps.map fun x => (is.map (entry x)).foldl (·*·) 1

def pairing (ps L : List (List Int)) (ms : List (List Nat)) : List (List Int) :=
  L.map fun l => ms.map fun m => dot l (ev ps m)

def deleteAt (xs : List Int) (i : Nat) : List Int := xs.take i ++ xs.drop (i+1)
def determinant : Nat → List (List Int) → Int
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, r::rs => isum ((List.range (n+1)).map fun i => (if i%2=0 then 1 else -1) * entry r i * determinant n (rs.map fun x => deleteAt x i))

def cornerDim (ss : List Path) (d : Int) : Nat :=
  (ss.map fun s => (ss.filter fun t => decide (s.shape=t.shape ∧ s.deg+t.deg=d)).length).foldl (·+·) 0

def w13 : List Nat := [0,1,2,0,1,2,0,1,0,2,1,0,1]
def L13 : List (List Int) := [
 [-1,1,0,1,-1,0,0,0,0,0,0,0],
 [-1,0,1,1,0,-1,0,0,0,0,0,0],
 [0,-2,2,0,0,0,1,1,-2,0,0,0],
 [0,0,0,0,0,0,-1,1,0,1,-1,0],
 [0,-2,2,0,0,0,-1,1,0,2,0,-2]]
def M13 : List (List Nat) := [[2,9],[2,10],[6,9],[6,10],[7,9]]
def affine (n : Nat) : List (List Nat) := [] :: (List.range n).map (fun i => [i])
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w13_affine : pairing (points 3 w13) L13 (affine 13) = List.replicate 5 (List.replicate 14 0) := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w13_pairing : pairing (points 3 w13) L13 M13 =
 [[-2,0,2,0,4],[-3,-2,3,2,6],[-2,-4,2,4,2],[0,0,0,-4,0],[-2,-4,-2,-8,2]] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w13_det : determinant 5 (pairing (points 3 w13) L13 M13) = 128 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w13_corner : (paths 3 w13).Nodup ∧ (paths 3 w13).length = 12 ∧ cornerDim (paths 3 w13) 4 = 4 := by decide +kernel

def w25 : List Nat := [0,1,2,4,0,3,3,1,4,4,0,1,2,3,1,0,2,1,2,3,4,0,0,1,3]
def tails : List (List Int) := [
 [0,0,0,1,1,1,2,-1,2,0],
 [0,0,0,1,1,1,-1,2,2,0],
 [0,0,0,1,0,0,1,-1,1,1],
 [0,0,0,1,0,0,-1,1,1,1],
 [0,0,0,-1,0,-1,0,-1,-1,-1],
 [0,0,0,-1,0,-1,-1,0,-1,-1],
 [-1,-1,-1,0,0,-2,0,-1,0,-2],
 [-1,-1,-1,0,0,-2,-1,0,0,-2]]
def prod25 : List (List Int) :=
  ([0,-1] : List Int).flatMap fun x => ([0,-1] : List Int).flatMap fun z =>
    tails.map fun t => [0,0,0,-1,0,x,-1-x,0,z,-1-z,1,1,-1,-1,-1] ++ t

def L25 : List (List Int) := [[2,-2,-3,3,0,0,0,0],[1,-1,0,0,-3,3,0,0],[1,-1,0,0,0,0,-3,3]]
def tensor25 : List (List Int) := L25.map fun l => l ++ l.map Neg.neg ++ l.map Neg.neg ++ l
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w25_product : (points 5 w25).Nodup ∧ prod25.Nodup ∧
  (points 5 w25).length=32 ∧ prod25.length=32 ∧ (points 5 w25).all (fun x => prod25.contains x) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w25_affine : pairing tails L25 (affine 10) = List.replicate 3 (List.replicate 11 0) := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w25_pair : pairing prod25 tensor25 [[5,8,15,21],[5,8,18,21],[5,8,19,21]] =
  [[0,0,6],[0,6,3],[3,3,3]] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w25_det : determinant 3 (pairing prod25 tensor25 [[5,8,15,21],[5,8,18,21],[5,8,19,21]]) = -108 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem w25_corner : (paths 5 w25).Nodup ∧ (paths 5 w25).length = 32 ∧ cornerDim (paths 5 w25) 8 = 2 := by decide +kernel

#print axioms w13_affine
#print axioms w13_pairing
#print axioms w13_det
#print axioms w13_corner
#print axioms w25_product
#print axioms w25_affine
#print axioms w25_pair
#print axioms w25_det
#print axioms w25_corner

end GTReview50
