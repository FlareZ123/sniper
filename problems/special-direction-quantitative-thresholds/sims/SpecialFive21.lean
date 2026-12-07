import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SpecialFive21

def residues (p : Nat) : List Nat := List.range p

def countAt (p a b c t : Nat) : Nat := (a*t*t*t + b*t + c) % p

def lineLabel (p slope x y : Nat) : Nat :=
  if slope = p then x else (y + p*p - slope*x) % p

def profiles : List (Nat × Nat × Nat × Nat) :=
  [(31,5,0,0),(0,26,0,0),(1,20,0,0),(12,11,0,30),(13,5,0,30)]

def sumAt (x y : Nat) : Nat :=
  profiles.foldl (fun z (d,a,b,c) => z + countAt 31 a b c (lineLabel 31 d x y)) 0

def profileSum (a b c : Nat) : Nat :=
  (residues 31).foldl (fun s t => s + countAt 31 a b c t) 0

def profileNonconst (a b c : Nat) : Bool :=
  (residues 31).any (fun t => countAt 31 a b c t != countAt 31 a b c 0)

-- Literal 31^2 point verification of the reconstruction identity.
theorem witnessPointSums : (residues 31).all (fun x =>
  (residues 31).all (fun y => sumAt x y == 60 || sumAt x y == 91)) = true := by decide

theorem witnessProfileSums : profiles.all (fun (_,a,b,c) => profileSum a b c == 465) = true := by decide

theorem witnessNonconstant : profiles.all (fun (_,a,b,c) => profileNonconst a b c) = true := by decide

def selected (x y : Nat) : Bool := sumAt x y == 91

def points : List (Nat × Nat) := (residues 31).flatMap (fun x => (residues 31).map (fun y => (x,y)))

def setPoints : List (Nat × Nat) := points.filter (fun (x,y) => selected x y)

theorem witnessSize : setPoints.length = 465 := by decide

-- Elementary exact scalar core of the circular-distance exclusion criterion:
-- after clearing positive factors and writing s = sqrt(p), the claimed
-- variance gap is proportional to (k-3)*(s-2*k).
theorem scalarGap (k s : Int) : (k-3)*s - 2*k*(k-3) = (k-3)*(s-2*k) := by
  rw [Int.mul_sub (k-3) s (2*k), Int.mul_comm (2*k) (k-3)]

end SpecialFive21

#print axioms SpecialFive21.witnessPointSums
#print axioms SpecialFive21.witnessProfileSums
#print axioms SpecialFive21.witnessNonconstant
#print axioms SpecialFive21.witnessSize
#print axioms SpecialFive21.scalarGap
