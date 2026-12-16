import FourChordGlobal40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FourChordGlobal40
namespace FourChordGlobal40

def det : Nat → Mat → Int
  | 0, _ => 1
  | k+1, A => ((List.range (k+1)).map fun j =>
      (if j%2=0 then 1 else -1)*A[0]![j]!*det k (A.tail.map (·.eraseIdx j))).foldl (·+·) 0

def charMat (y : Int) (z : Vec) : Mat := (List.range 5).map fun i =>
  (List.range 5).map fun j => y*(if i=j then 2 else 1)-
    (Q[i]![j]!-Q[i]![5]!-Q[5]![j]!+Q[5]![5]!+z[5]!+(if i=j then z[i]! else 0))

def reps : List Vec := [[2,0,-1,0,-1,0],[2,0,-1,0,-1,1],[2,0,-1,0,0,1],
  [2,0,0,1,0,0],[2,1,-1,1,0,1],[2,1,0,1,0,1]]
def coeffs : List Vec := [[0,-20,-10,50,-32,6],[5,-18,-36,72,-37,6],[13,4,-85,100,-42,6],[-7,58,-147,130,-47,6],[-5,98,-212,162,-52,6],[-57,232,-326,202,-57,6]]
def evalPoly (c : Vec) (y : Int) : Int := (c.reverse.foldl (fun a b=>a*y+b) 0)
def checkPoly (r : Nat) : Bool := (List.range 6).all fun y =>
  det 5 (charMat (Int.ofNat y) reps[r]!) == evalPoly coeffs[r]! (Int.ofNat y)

theorem polynomial_checks : (List.range 6).all checkPoly = true := by decide
#print axioms upper_all
#print axioms polynomial_checks
end FourChordGlobal40
