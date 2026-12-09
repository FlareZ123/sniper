import Std

namespace AUCarrier8H3Mixed15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- GF(8) in the polynomial basis X^3+X+1.
def mulStep (s : Nat × Nat × Nat) : Nat × Nat × Nat :=
  let (a,b,z) := s
  let a' := a <<< 1
  (if a' &&& 8 != 0 then a' ^^^ 11 else a', b >>> 1,
   if b &&& 1 != 0 then z ^^^ a else z)
def mul (a b : Nat) : Nat := (mulStep (mulStep (mulStep (a,b,0)))).2.2
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def inv (a : Nat) := pow a 6

def polyMul (p q : List Nat) : List Nat := (List.range 4).map fun i =>
  (List.range (i+1)).foldl (fun x j => x ^^^ mul p[j]! q[i-j]!) 0
def polyPow (z : Nat) : Nat → List Nat
  | 0 => [1,0,0,0]
  | n+1 => polyMul (polyPow z n) [1,z,0,0]
def coefficients := (List.range 4).flatMap fun i =>
  (List.range 4).map fun j => polyMul (polyPow 1 i) (polyPow 7 j)

def covEntry (r s : Nat) := coefficients.foldl
  (fun a f => a ^^^ mul f[r]! (mul f[s]! f[s]!)) 0

def covTable := (List.range 4).map fun r => (List.range 4).map (covEntry r)
theorem mixedCovariance : covTable = [[0,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,5]] := by decide

-- Two-dimensional columns in the basis (lower t, lower v).
def sc (a v : Nat) := mul a (v &&& 7) ||| (mul a (v >>> 3) <<< 3)
def label (a b : Nat) := 1 ||| ((a ^^^ 1 ^^^ b) <<< 3)
def opts (a b : Nat) := [label a b, sc 2 (label a (b ^^^ 5)), sc 3 (label a (b ^^^ 6))]
def extras : List (Nat × Nat) := [(4,0),(2,7),(7,6),(1,1)]
def pairs (a : Nat) := ((opts a (a ^^^ 4)).flatMap fun x =>
  (opts a (a ^^^ 2)).map fun y => (x,sc (inv 7) (x ^^^ y))).filter fun (x,v) =>
    extras.all (fun (b,s) => (opts a (a ^^^ b)).contains (x ^^^ sc s v))

theorem highestCoefficientOptions :
  pairs 0 = [(41,40),(2,8),(43,32)] ∧ pairs 1 = [(41,40),(2,8),(43,32)] := by decide

theorem scalarOptionsNonzero : [5,1,4].all (fun a => a != 0) = true := by decide

-- The denominator and the numerator of the required mixed coefficient
-- are both nonzero for every admissible missing scalar beta.
theorem mixedCoefficientNonzero :
  ((List.range 8).drop 2).all (fun b => (b ^^^ mul b b) != 0 && (2 ^^^ mul 2 2) != 0) = true := by decide

end AUCarrier8H3Mixed15

#print axioms AUCarrier8H3Mixed15.mixedCovariance
#print axioms AUCarrier8H3Mixed15.highestCoefficientOptions
#print axioms AUCarrier8H3Mixed15.scalarOptionsNonzero
#print axioms AUCarrier8H3Mixed15.mixedCoefficientNonzero
