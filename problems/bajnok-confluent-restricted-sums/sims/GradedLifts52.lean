import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option warningAsError true

namespace GradedLifts52

def A11 : List Nat := [0,1,3,4,5,9]
def A17 : List Nat := [1,2,4,8,9,13,15,16]
def pairs11 : List (List Nat × List Nat) := [
 ([0,1,2],[1,4,5]), ([0,1,3],[2,3,5]), ([0,1,5],[1,3,4]),
 ([0,2,4],[1,2,3]), ([0,3,4],[1,2,4])]
def pairs17 : List (List Nat × List Nat) := [
 ([0,1,2],[0,3,6]), ([0,1,2],[1,4,5]), ([0,1,3],[2,3,7]),
 ([0,1,3],[2,4,6]), ([0,1,4],[0,5,6]), ([0,1,5],[1,6,7]),
 ([0,1,7],[1,2,5])]

def validTriple (m : Nat) (xs : List Nat) : Bool :=
  decide (xs.length = 3 ∧ xs.Nodup) && xs.all (· < m)
def sumIndices (p : Nat) (A xs : List Nat) : Nat := ((xs.map fun i => A[i]?.getD 0).sum)%p
def validCollision (p : Nat) (A : List Nat) (I J : List Nat) : Bool :=
  validTriple A.length I && validTriple A.length J && (sumIndices p A I == sumIndices p A J)

def row (m : Nat) (I J : List Nat) : List Int :=
  (List.range (m-1)).map fun i =>
    (if I.contains (i+1) then 1 else 0) - (if J.contains (i+1) then 1 else 0)
def rows (m : Nat) (pairs : List (List Nat × List Nat)) : List (List Int) := pairs.map fun (I,J) => row m I J

def addRow (u v : List Int) : List Int := List.zipWith (·+·) u v
def linComb (n : Nat) (M : List (List Int)) (cs : List Int) : List Int :=
  (List.zipWith (fun c r => r.map (c*·)) cs M).foldl addRow (List.replicate n 0)
def linCombs (n : Nat) (M C : List (List Int)) : List (List Int) := C.map (linComb n M)

def C11 : List (List Int) := [
 [-3,2,-1,-4,-5], [1,-1,0,1,1], [1,-1,0,1,2], [1,-1,0,2,2], [2,-2,1,3,4]]
def C17 : List (List Int) := [
 [6,-5,4,6,1,-13,-9], [-1,1,-1,-1,0,2,1], [-3,2,-2,-2,0,5,3],
 [-3,2,-2,-3,0,6,4], [-4,3,-3,-4,-1,9,6], [-5,4,-3,-5,-1,10,7],
 [-5,4,-4,-5,-1,11,8]]

theorem collisions11 : pairs11.all (fun (I,J) => validCollision 11 A11 I J) = true := by decide
theorem collisions17 : pairs17.all (fun (I,J) => validCollision 17 A17 I J) = true := by decide

-- Explicit integer combinations of the collision relations imply the
-- prime-torsion equation and every other point as a multiple of x_1.
theorem lift11 : linCombs 5 (rows 6 pairs11) C11 = [
 [11,0,0,0,0],[-3,1,0,0,0],[-4,0,1,0,0],[-5,0,0,1,0],[-9,0,0,0,1]] := by decide

theorem lift17 : linCombs 7 (rows 8 pairs17) C17 = [
 [17,0,0,0,0,0,0],[-3,1,0,0,0,0,0],[-7,0,1,0,0,0,0],[-8,0,0,1,0,0,0],
 [-12,0,0,0,1,0,0],[-14,0,0,0,0,1,0],[-15,0,0,0,0,0,1]] := by decide

def choose : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | a::xs, k+1 => (choose xs k).map (a::·) ++ choose xs (k+1)
def sumImage (p : Nat) (A : List Nat) : List Nat := (List.range p).filter fun r =>
  (choose A 3).any (fun T => T.sum % p == r)
def intersectionSize (p d : Nat) (A : List Nat) : Nat := A.countP fun a => A.contains ((a+d)%p)

theorem qr11 : A11.Nodup ∧ A11.length = 6 ∧ sumImage 11 A11 = (List.range 10).map (·+1) ∧
  (List.range 10).all (fun d => decide (intersectionSize 11 (d+1) A11 < 5)) = true := by decide

theorem qr17 : A17.Nodup ∧ A17.length = 8 ∧ sumImage 17 A17 = (List.range 16).map (·+1) ∧
  (List.range 16).all (fun d => decide (intersectionSize 17 (d+1) A17 < 7)) = true := by decide

#print axioms collisions11
#print axioms collisions17
#print axioms lift11
#print axioms lift17
#print axioms qr11
#print axioms qr17

end GradedLifts52
