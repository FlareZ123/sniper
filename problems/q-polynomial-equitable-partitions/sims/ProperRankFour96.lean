import Std

/- Exact finite certificate for the 30-point (2,2,1) standard A5 orbit.
   The matrices are derived from contingency-table orbitals in the manuscript.
   This checks the arithmetic exclusion, not the group-theoretic reduction. -/
namespace ProperRankFour96
abbrev Vec := List Int
abbrev Mat := List Vec

def Ts : List Vec := [
 [-4,-2,2,2], [-2,1,1,-2], [0,1,1,0], [-1,-2,0,2],
 [0,-2,-2,0], [2,2,-2,-4], [2,2,2,2], [2,0,-2,-1]]
def Cs : List Mat := [
 [[0,0,1,0,1],[0,1,0,1,1],[1,0,0,1,0],[0,1,1,1,0],[1,1,0,0,0]],
 [[0,1,-1,1,-1],[1,0,1,0,-1],[-1,1,0,-1,0],[1,0,-1,0,1],[-1,-1,0,1,0]],
 [[1,0,0,0,0],[0,0,-1,0,0],[0,-1,0,0,0],[0,0,0,0,-1],[0,0,0,-1,0]],
 [[0,0,-1,0,-1],[0,-1,0,0,0],[-1,0,0,0,1],[0,0,0,-1,0],[-1,0,1,0,0]],
 [[0,-1,1,-1,1],[-1,0,-1,-2,-1],[1,-1,0,-1,-2],[-1,-2,-1,0,-1],[1,-1,-2,-1,0]],
 [[0,-1,0,-1,0],[-1,0,0,0,1],[0,0,1,1,1],[-1,0,1,0,0],[0,1,1,0,1]],
 [[-2,0,0,0,0],[0,-1,1,0,0],[0,1,-1,0,0],[0,0,0,-1,1],[0,0,0,1,-1]],
 [[0,1,0,1,0],[1,0,0,1,0],[0,0,-1,0,0],[1,1,0,0,0],[0,0,0,0,-1]]]

def sumV (a b : Vec) : Vec := List.zipWith (· + ·) a b
def sumM (a b : Mat) : Mat := List.zipWith sumV a b
def selectSum {α : Type} (add : α → α → α) (zero : α)
    (mask : Nat) (xs : List α) : α :=
  ((xs.zipIdx).filter (fun x => mask.testBit x.2)).foldl (fun a x => add a x.1) zero

def tMat (mask : Nat) := selectSum sumV [0,0,0,0] mask Ts
def cMat (mask : Nat) := selectSum sumM (List.replicate 5 (List.replicate 5 (0 : Int))) mask Cs
def mv (M : Mat) (v : Vec) : Vec := M.map fun row => (List.zipWith (· * ·) row v).sum
def sm (x : Int) (v : Vec) : Vec := v.map (x * ·)
def witnesses : List Vec := [[1,-1,1,0,0],[0,-1,-1,1,1],[0,1,1,0,0]]

def checkRoot (T : Vec) (C : Mat) (l : Int) : Bool :=
  let u := T[0]!
  let v := T[1]!
  let w := T[2]!
  let z := T[3]!
  let m := u+z-l
  if l == m || (u-l)*(z-l) != v*w then true else
  let (a,b) := if v != 0 then (v,l-u) else if w != 0 then (l-z,w)
    else if l == u then (1,0) else (0,1)
  let c := -2*a-2*b
  if a == b || a == c || b == c then true else
  let g := [(a-b)*(a-b),(a-b)*(a-c),(a-b)*(b-c),(a-b)*(a-c),(a-b)*(b-c)]
  mv C g != sm m g || witnesses.any (fun h => mv C h == sm l h)

def checkMask (mask : Nat) : Bool :=
  let T := tMat mask
  let C := cMat mask
  (List.range 59).all (fun k => checkRoot T C ((k : Int)-29))

-- Divide the finite check into blocks to keep kernel reduction inexpensive.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate0 : (List.range 64).all (fun k => checkMask k) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate1 : (List.range 64).all (fun k => checkMask (64+k)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate2 : (List.range 64).all (fun k => checkMask (128+k)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate3 : (List.range 64).all (fun k => checkMask (192+k)) = true := by decide

-- The weight-moment arithmetic for Sym^7(C^2) on three-/fivefold axes.
theorem fivefoldMoments (p q : Int) (h1 : p+q=10) (h2 : 9*p+49*q=210) :
  p=7 ∧ q=3 := by omega
theorem threefoldMoments (p q r : Int) (h1 : p+q+r=18)
    (h2 : p+25*q+49*r=378) (h4 : p+625*q+2401*r=13986) :
  p=7 ∧ q=7 ∧ r=4 := by omega
-- Nonzero overlap at half-step axis rotations.
theorem fivefoldOverlap : (7 : Int)-3 ≠ 0 := by decide
theorem threefoldOverlap : (7 : Int)-7-4 ≠ 0 := by decide
#print axioms certificate0
#print axioms certificate1
#print axioms certificate2
#print axioms certificate3
#print axioms fivefoldMoments
#print axioms threefoldMoments
#print axioms fivefoldOverlap
#print axioms threefoldOverlap
end ProperRankFour96
