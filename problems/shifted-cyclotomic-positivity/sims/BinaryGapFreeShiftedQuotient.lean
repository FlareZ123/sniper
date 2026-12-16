import Std

/-! Finite certificate for the gap-free shifted cyclotomic counterexample.
Arrays are dense coefficient vectors in ascending order. The accompanying
mathematical proof identifies these operations with polynomial operations. -/
namespace BinaryGapFreeShiftedQuotient

def support : List Nat := [3, 6, 29, 35, 45, 50]
def degrees : List Nat := [3, 6, 29, 35, 45, 50]
def shift : Nat := 55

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

def coeffs : Array Int :=
  let a := (Array.replicate 331 (0 : Int)).set! 0 1
  let b := degrees.foldl divideSeries a
  (degrees.map (shift + ·)).foldl mulTruncBinomial b

-- The denominator multiplied by the exhibited polynomial equals the numerator.
theorem exactPolynomialIdentity :
  degrees.foldl timesBinomial coeffs = binomialProduct (degrees.map (shift + ·)) := by
  native_decide

theorem negativeCoefficient : coeffs[61]! = -1 := by
  native_decide

theorem fullNegativeList :
  (List.range coeffs.size).filter (fun i => coeffs[i]! < 0) =
    [61, 67, 263, 269] := by
  native_decide

-- For each distinct denominator, the matching numerator is a nonnegative
-- linear combination of the six support degrees. Coordinates follow support.
def decompositions : List (List Nat) :=
  [[0,0,2,0,0,0], [1,0,2,0,0,0], [28,0,0,0,0,0], [0,0,0,0,2,0], [0,0,0,0,0,2], [0,0,0,3,0,0]]

theorem allNumeratorsRepresentable :
  decompositions.map (fun v => (v.zipWith (· * ·) support).sum) =
    support.map (shift + ·) := by decide

theorem inRequiredRange : shift >= 50 := by decide

end BinaryGapFreeShiftedQuotient
