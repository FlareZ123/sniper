import Lean

/- Arithmetic/finite incidence core for the eight-ray family. No topology or
   real PSD semantics is asserted in this file. -/
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ToricThreefold39

def cones : List (List Nat) :=
  [[0,2,3],[0,2,4],[0,3,7],[0,4,5],[0,5,7],[1,2,3],
   [1,2,6],[1,3,7],[1,5,6],[1,5,7],[2,4,6],[4,5,6]]

def nonedges : List (Nat × Nat) :=
  [(0,1),(0,6),(1,4),(2,5),(2,7),(3,4),(3,5),(3,6),(4,7),(6,7)]

def hasPair (i j : Nat) : Bool :=
  cones.any (fun f => f.contains i && f.contains j)

def subsetMask (m : Nat) : List Nat :=
  (List.range 8).filter (fun i => (m / (2^i)) % 2 == 1)

def isClique (s : List Nat) : Bool :=
  s.all (fun i => s.all (fun j => (i == j) || hasPair i j))

def isFace (s : List Nat) : Bool :=
  cones.any (fun f => s.all (fun i => f.contains i))

theorem flagCheck : (List.range 256).all
    (fun m => !isClique (subsetMask m) || isFace (subsetMask m)) = true := by decide

def startCones : List (List Nat) := [[0,1,3],[0,1,4],[0,2,3],[0,2,4],[1,2,3],[1,2,4]]

def subdivide (F : List (List Nat)) (p q r : Nat) : List (List Nat) :=
  F.flatMap (fun f => if f.contains p && f.contains q then
    [(f.filter (· != p)) ++ [r], (f.filter (· != q)) ++ [r]] else [f])

def finalCones : List (List Nat) := subdivide (subdivide (subdivide startCones 1 4 5) 2 5 6) 0 1 7

def sameFace (f g : List Nat) : Bool := f.all (fun i => g.contains i) && g.all (fun i => f.contains i)

theorem subdivisionCheck : finalCones.length = 12 ∧
  finalCones.all (fun f => cones.any (sameFace f)) = true ∧
  cones.all (fun f => finalCones.any (sameFace f)) = true := by decide

theorem nonedgeCheck : ((List.range 8).flatMap (fun i =>
    ((List.range 8).filter (fun j => i < j && !hasPair i j)).map (fun j => (i,j))))
    = nonedges := by decide

def U (k : Int) : List (List Int) :=
  [[1,0,-1,0,0,0,-1,1],
   [0,1,-1,0,0,1,0,1],
   [0,0,k,1,-1,-1,k-1,0]]

def Z (k : Int) : List (List Int) :=
  [[1,0,0,1,-1],[1,0,-1,0,-1],[1,0,0,0,0],[-k,1,1,1-k,0],
   [0,1,0,0,0],[0,0,1,0,0],[0,0,0,1,0],[0,0,0,0,1]]

def C (k : Int) : List (List Int) :=
  [[2,4,0,-1,0],[4,2*k-2,4,-2,0],[0,4,k-5,1,0],[-1,-2,1,1,0],[0,0,0,0,0]]

def entry (A : List (List Int)) (i j : Nat) : Int := (A[i]?.getD [])[j]?.getD 0

def row (A : List (List Int)) (i : Nat) : List Int := A[i]?.getD []

def col (A : List (List Int)) (j : Nat) : List Int := A.map (fun v => v[j]?.getD 0)

def dot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum

def mv (A : List (List Int)) (v : List Int) : List Int := A.map (fun w => dot w v)

def bil (A : List (List Int)) (v w : List Int) : Int := dot v (mv A w)

theorem kernelCheck (k : Int) :
  (List.range 3).map (fun i => (List.range 5).map (fun j => dot (row (U k) i) (col (Z k) j))) =
  List.replicate 3 (List.replicate 5 0) := by
  simp [U,Z,row,col,dot,List.range,List.range.loop,List.sum,List.zipWith]
  grind

theorem obstructionNonedges (k : Int) :
  nonedges.map (fun (i,j) => bil (C k) (row (Z k) i) (row (Z k) j)) = List.replicate 10 0 := by
  simp [nonedges,C,Z,row,bil,mv,dot,List.sum,List.zipWith]
  grind

/- All symmetric solutions, in the coordinates derived in the manuscript. -/
def generalC (k t h r i l : Int) : List (List Int) :=
  [[t+h-i-l,t+h+r,0,-t,0],
   [t+h+r,(k-1)*r,t+h+r,-t-h,0],
   [0,t+h+r,(k-2)*h-t-r,h,i],[-t,-t-h,h,t,0],[0,0,i,0,l]]

theorem generalNonedges (k t h r i l : Int) :
  nonedges.map (fun (p,q) => bil (generalC k t h r i l) (row (Z k) p) (row (Z k) q)) =
  List.replicate 10 0 := by
  simp [nonedges,generalC,Z,row,bil,mv,dot,List.sum,List.zipWith]
  grind

def a : List Int := [-1,-2,1,1,0]
def b : List Int := [1,2,1,0,0]
def c : List Int := [0,2,1,0,0]

def gram (k : Int) (i j : Nat) : Int :=
  a[i]?.getD 0 * a[j]?.getD 0 + b[i]?.getD 0 * b[j]?.getD 0 +
  2 * c[i]?.getD 0 * c[j]?.getD 0 +
  (k-9) * (if i == j then (if i == 1 then 2 else if i == 2 then 1 else 0) else 0)

theorem gramCheck (k : Int) :
  (List.range 5).map (fun i => (List.range 5).map (fun j => gram k i j)) = C k := by
  simp [gram,a,b,c,C,List.range,List.range.loop]
  grind

theorem separatingIdentity (k r h t : Int) :
  (k-1)*r + 4*((k-2)*h-t-r) - 4*(t+h+r) + 8*(-t-h-2*h) + 16*t = (k-9)*(r+4*h) := by
  grind

def perm : List Nat := [2,5,0,4,3,1,7,6]

def M (k : Int) : List (List Int) := [[-1,0,0],[-1,1,0],[1-k,-1,-1]]

theorem symmetryCheck (k : Int) :
  (List.range 3).map (fun i => (List.range 8).map (fun j => dot (row (M k) i) (col (U k) j))) =
  (List.range 3).map (fun i => perm.map (fun j => entry (U (1-k)) i j)) := by
  simp [M,U,perm,row,col,entry,dot,List.range,List.range.loop,List.sum,List.zipWith]
  grind

theorem permFaces : cones.all (fun f => isFace (f.map (fun i => perm[i]?.getD 0))) = true := by decide

#print axioms subdivisionCheck
#print axioms generalNonedges
#print axioms flagCheck
#print axioms nonedgeCheck
#print axioms kernelCheck
#print axioms obstructionNonedges
#print axioms gramCheck
#print axioms separatingIdentity
#print axioms symmetryCheck
#print axioms permFaces

end ToricThreefold39
