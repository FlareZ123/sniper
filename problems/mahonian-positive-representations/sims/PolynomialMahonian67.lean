import Std

namespace PolynomialMahonian67

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def desc (w : List Nat) : Nat :=
  ((List.range (w.length-1)).filter fun i => w[i]! > w[i+1]!).length

def inv (w : List Nat) : Nat :=
  ((List.range w.length).map fun i => ((w.drop (i+1)).filter (· < w[i]!)).length).sum

def maj (w : List Nat) : Nat :=
  ((List.range (w.length-1)).map fun i => if w[i]! > w[i+1]! then i+1 else 0).sum

def mak (w : List Nat) : Nat :=
  ((List.range (w.length-1)).map fun i =>
    if w[i]! > w[i+1]! then
      1 + ((w.take i).filter (· < w[i+1]!)).length + ((w.drop (i+2)).filter (· < w[i]!)).length
    else 0).sum

def phi (w : List Nat) : List Int := [desc w,inv w,mak w,maj w].map Int.ofNat

def diff (w z : List Nat) : List Int := List.zipWith (· - ·) (phi z) (phi w)

theorem invUnit : diff [0,2,1,4,3] [0,3,1,4,2] = [0,1,0,0] := by decide
theorem makUnit : diff [0,3,2,1,4] [2,0,1,4,3] = [0,0,1,0] := by decide
theorem majUnit : diff [0,3,2,1,4] [1,2,0,4,3] = [0,0,0,1] := by decide

def insertAt (w : List Nat) (x k : Nat) : List Nat := w.take k ++ [x] ++ w.drop k

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap fun w => (List.range (n+1)).map fun k => insertAt w n k

def D (w : List Nat) (i : Nat) : Int := if w[i]! > w[i+1]! then 1 else 0

def term (w : List Nat) (i j : Nat) : Int :=
  D w i * (if (if j<i then w[j]! < w[i+1]! else w[j]! < w[i]!) then 1 else -1)

def covScaled (i j k : Nat) : Int :=
  ((perms 4).map fun w => term w i j * (2*D w k-1)).sum

theorem samePair : covScaled 1 0 1 = -4 ∧ covScaled 1 3 1 = 4 := by decide
theorem rightOverlap : covScaled 1 0 2 = 4 ∧ covScaled 0 2 1 = 4 ∧ covScaled 0 3 1 = 0 := by decide
theorem leftOverlap : covScaled 1 0 0 = -4 ∧ covScaled 2 0 1 = 0 ∧ covScaled 1 3 0 = -4 := by decide

#print axioms invUnit
#print axioms makUnit
#print axioms majUnit
#print axioms samePair
#print axioms rightOverlap
#print axioms leftOverlap
end PolynomialMahonian67
