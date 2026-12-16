import Std

/-! Finite certificate for two binary counterexamples. Adapted from Agent7's
GapFreeShiftedQuotient.lean. Array indices are ascending coefficient degrees.
The array identities certify the finite polynomial identities; the accompanying
manuscript supplies their algebraic interpretation and the unbounded family. -/
namespace BinaryGapFreeQuotient

def timesBinomial (a : Array Int) (d : Nat) : Array Int :=
  Array.ofFn (n := a.size + d) fun i =>
    a[i.val]?.getD 0 - (if i.val >= d then a[i.val - d]?.getD 0 else 0)

def binomialProduct (ds : List Nat) : Array Int :=
  ds.foldl timesBinomial #[1]

def divideSeries (a : Array Int) (d : Nat) : Array Int := Id.run do
  let mut b := a
  for i in [d:b.size] do
    b := b.set! i (b[i]! + b[i-d]!)
  return b

def mulTruncBinomial (a : Array Int) (d : Nat) : Array Int :=
  Array.ofFn (n := a.size) fun i =>
    a[i.val]! - (if i.val >= d then a[i.val - d]! else 0)

def coeffs (m : Nat) (ds : List Nat) : Array Int :=
  let a := (Array.replicate (m * ds.length + 1) (0 : Int)).set! 0 1
  let b := ds.foldl divideSeries a
  (ds.map (m + ·)).foldl mulTruncBinomial b

def smallSupport : List Nat := [9,18,19,21,22,28]
def familySupport : List Nat := [3,6,29,35,45,50]

def represent (ds : List Nat) (v : List Nat) : Nat :=
  (v.zipWith (· * ·) ds).sum

def smallRep : List (List Nat) :=
  [[0,0,0,0,2,0], [1,0,0,0,2,0], [0,3,0,0,0,0],
   [0,0,0,0,0,2], [0,0,3,0,0,0], [0,0,0,3,0,0]]
def familyRep : List (List Nat) :=
  [[0,0,2,0,0,0], [1,0,2,0,0,0], [28,0,0,0,0,0],
   [0,0,0,0,2,0], [0,0,0,0,0,2], [0,0,0,3,0,0]]

theorem smallBinary : smallSupport.Nodup ∧ (∀ d ∈ smallSupport, 0 < d ∧ d ≤ 35) := by decide

theorem familyBinary : familySupport.Nodup ∧ (∀ d ∈ familySupport, 0 < d ∧ d ≤ 55) := by decide

theorem smallGapFree : smallRep.map (represent smallSupport) = smallSupport.map (35 + ·) := by decide

theorem familyGapFree : familyRep.map (represent familySupport) = familySupport.map (55 + ·) := by decide

theorem smallIdentity :
  smallSupport.foldl timesBinomial (coeffs 35 smallSupport) =
  binomialProduct (smallSupport.map (35 + ·)) := by native_decide

theorem familyIdentity :
  familySupport.foldl timesBinomial (coeffs 55 familySupport) =
  binomialProduct (familySupport.map (55 + ·)) := by native_decide

theorem smallNegative : (coeffs 35 smallSupport)[53]! = -1 := by native_decide

theorem familyNegative : (coeffs 55 familySupport)[61]! = -1 := by native_decide

theorem smallDegree : (coeffs 35 smallSupport).size = 211 ∧ (coeffs 35 smallSupport)[210]! = 1 := by native_decide

theorem familyDegree : (coeffs 55 familySupport).size = 331 ∧ (coeffs 55 familySupport)[330]! = 1 := by native_decide

#print axioms smallIdentity
#print axioms familyIdentity
#print axioms smallNegative
#print axioms familyNegative
end BinaryGapFreeQuotient
