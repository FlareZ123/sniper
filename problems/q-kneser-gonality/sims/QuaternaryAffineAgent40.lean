import Lean

namespace QuaternaryAffine

-- All exponents are ordinary integers reduced modulo 4^k-1.
def pSupport (k mask : Nat) : List Nat :=
  (if mask.testBit 0 then [0] else []) ++
  (List.range (k-1)).flatMap (fun d =>
    if mask.testBit (d+1) then
      (List.range k).map (fun i => ((4^(d+1)-1)*4^i) % (4^k-1))
    else [])

def vSupport (k mask : Nat) : List Nat :=
  (List.range k).flatMap (fun r =>
    if mask.testBit r then
      (List.range k).map (fun i => ((2*4^r-1)*4^i) % (4^k-1))
    else [])

def sumCounts (m : Nat) (p v : List Nat) (factor : Nat) : Array Nat := Id.run do
  let mut counts := Array.replicate m 0
  for x in p do
    for y in v do
      let t := (x+factor*y)%m
      counts := counts.set! t (counts[t]! + 1)
  return counts

def hasUnique (k : Nat) (p v : List Nat) (factor : Nat) (skipZero : Bool) : Bool :=
  let counts := sumCounts (4^k-1) p v factor
  (List.range counts.size).any (fun t => (!skipZero || t != 0) && counts[t]! == 1)

def nonzeroMasks (k : Nat) : List Nat := (List.range (2^k)).drop 1

def mixedCheck (k : Nat) : Bool :=
  (nonzeroMasks k).all (fun p => (nonzeroMasks k).all (fun v =>
    hasUnique k (pSupport k p) (vSupport k v) 1 false))

def pureVCheck (k : Nat) : Bool :=
  (nonzeroMasks k).all (fun v =>
    hasUnique k (vSupport k v) (vSupport k v) 2 true == !(k == 5 && v == 4))

def trace33Check : Bool :=
  let s := (List.range 5).map (fun i => 4^i % 33)
  let counts := sumCounts 33 s s 2
  (List.range 33).all (fun t => counts[t]! % 2 == (if t == 0 then 1 else 0))

theorem mixed4 : mixedCheck 4 = true := by native_decide
theorem mixed5 : mixedCheck 5 = true := by native_decide
theorem mixed6 : mixedCheck 6 = true := by native_decide
theorem pure4 : pureVCheck 4 = true := by native_decide
theorem pure5 : pureVCheck 5 = true := by native_decide
theorem pure6 : pureVCheck 6 = true := by native_decide
theorem trace33 : trace33Check = true := by native_decide

#print axioms mixed4
#print axioms mixed5
#print axioms mixed6
#print axioms pure4
#print axioms pure5
#print axioms pure6
#print axioms trace33
end QuaternaryAffine
