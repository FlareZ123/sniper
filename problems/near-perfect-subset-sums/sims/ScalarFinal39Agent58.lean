import Std

namespace ScalarFinal39Agent58
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Exact cyclic digit packing, large enough for every coefficient of a polynomial on 78 indices.
def radix : Nat := 2^80
def wrap : Nat := radix^11-1
def rot (x p : Nat) : Nat := (radix^(x%11)*p)%wrap
def dig (p y : Nat) : Nat := p / radix^(y%11) % radix

def step (x : Nat) (rows : List Nat) : List Nat :=
  List.zipWith (fun p q => p + rot x q) rows (0::rows)

def labels (a : List Nat) : List Nat :=
  ((List.range 11).zip a).flatMap fun (x,n) => List.replicate n x

def packed (a : List Nat) : List Nat :=
  (labels a).foldl (fun rows x => step x rows) (1::List.replicate 39 0)

def balanced : List Nat := 8::List.replicate 10 7
def exceptional : List Nat := [18,3,6,13,3,10,4,6,6,1,8]
def countT : Nat := 2474274079018093819600

def row (a : List Nat) : List Nat :=
  let p := (packed a).getD 39 0
  (List.range 11).map (fun y => dig p y)

#eval row balanced
#eval row exceptional

theorem balancedCounts : row balanced = List.replicate 11 countT := by decide +kernel
-- The zero-residue count alone suffices to reject the other candidate.
theorem exceptionalNotUniform : (row exceptional).head? ≠ some countT := by decide +kernel
#print axioms balancedCounts
#print axioms exceptionalNotUniform
end ScalarFinal39Agent58
