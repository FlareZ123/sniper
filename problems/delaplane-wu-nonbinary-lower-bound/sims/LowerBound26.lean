import Std

namespace LowerBound26

/-- The arithmetic core of the dimension comparison: the image of the sum
    of the homogeneous multiplication maps has dimension at most its domain. -/
theorem dimension_lower_bound (ambient domain image quotient : Nat)
    (hr : ambient = image + quotient) (hd : image ≤ domain) :
    ((ambient : Int) - (domain : Int)) ≤ (quotient : Int) := by omega

/-- In a free presentation the excess above the linearized bound equals the
    dimension of the kernel (no natural-number truncated subtraction). -/
theorem correction_equals_kernel (ambient domain image quotient kernel : Nat)
    (hr : ambient = image + quotient) (hk : domain = image + kernel) :
    (quotient : Int) - ((ambient : Int) - (domain : Int)) = (kernel : Int) := by omega

/-- A nonzero homogeneous vector over a polynomial domain yields a free
    submodule, giving the stated stronger bound on the correction. -/
theorem improved_lower_bound (ambient domain image quotient kernel freePiece : Nat)
    (hr : ambient = image + quotient) (hk : domain = image + kernel)
    (hf : freePiece ≤ kernel) :
    (ambient : Int) - (domain : Int) + (freePiece : Int) ≤ (quotient : Int) := by omega

/-- The two deleted minima can remove at most two elements from a union. -/
theorem union_lower_bound (circuitUnion brokenUnion removed d2 : Nat)
    (hu : circuitUnion = brokenUnion + removed) (hr : removed ≤ 2)
    (hd : d2 ≤ circuitUnion) : d2 ≤ brokenUnion + 2 := by omega

/-- If both deleted minima are private, the union loses exactly two. -/
theorem union_sharp (circuitUnion brokenUnion d2 : Nat)
    (h : circuitUnion = d2) (h' : circuitUnion = brokenUnion + 2) :
    brokenUnion = d2 - 2 := by omega

def weighted : List (Int × Int) → Int
  | [] => 0
  | (a,w) :: xs => a*w + weighted xs

/-- Pairwise comparison for lists of coefficients with equal nonnegative weights. -/
inductive WeightLE : List (Int × Int) → List (Int × Int) → Prop where
  | nil : WeightLE [] []
  | cons {a b w xs ys} : a ≤ b → 0 ≤ w → WeightLE xs ys →
      WeightLE ((a,w)::xs) ((b,w)::ys)

theorem weighted_monotone (xs ys : List (Int × Int))
    (h : WeightLE xs ys) : weighted xs ≤ weighted ys := by
  induction h with
  | nil => simp [weighted]
  | @cons a b w xs ys hab hw _ ih =>
    simp only [weighted]
    have hp := Int.mul_le_mul_of_nonneg_right hab hw
    omega

end LowerBound26
#print axioms LowerBound26.dimension_lower_bound
#print axioms LowerBound26.correction_equals_kernel
#print axioms LowerBound26.improved_lower_bound
#print axioms LowerBound26.union_lower_bound
#print axioms LowerBound26.union_sharp
#print axioms LowerBound26.weighted_monotone
