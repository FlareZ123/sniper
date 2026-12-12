import Std

namespace TensorProfile64

/-- The number of isotropic boxes in a 2D anisotropic box is bounded by the sum of its two directional charges (integer scale units). -/
theorem twoDirectional (a b : Nat) :
    a * b <= a*a + b*b := by
  rcases Nat.le_total a b with h | h
  · have hh : a*b <= b*b := Nat.mul_le_mul_right b h
    omega
  · have hh : a*b <= a*a := Nat.mul_le_mul_left a h
    omega

/-- Saturating a growing transverse interval scale at its original scale cannot increase the reciprocal-scale counting charge, represented by a max. -/
theorem capCount (q tail : Nat) : max q tail <= q + tail := by
  omega

/-- Exact factorization of a finite Cartesian weighted sum. -/
theorem sum_mul_factor (a : Nat) (bs : List Nat) :
    (bs.map (fun b => a*b)).sum = a * bs.sum := by
  induction bs with
  | nil => simp
  | cons b bs ih => simp [ih, Nat.mul_add]

theorem cartesianWeights (as bs : List Nat) :
    (as.flatMap (fun a => bs.map (fun b => a*b))).sum = as.sum * bs.sum := by
  induction as with
  | nil => simp
  | cons a as ih => simp [List.sum_append, sum_mul_factor, ih, Nat.add_mul]

/-- Refined volume/rank budget never exceeds the rank-only one. -/
theorem refinedCharge (m v L : Nat) (d : Nat) :
    min (m * L^d) (v * L^(d+1)) <= m * L^d := by
  exact Nat.min_le_left _ _

/-- Multiplication of nonnegative normalized amplitudes factorizes for two coordinate families. -/
theorem budgetProduct (as bs : List Nat) (A B : Nat)
    (ha : as.sum <= A) (hb : bs.sum <= B) :
    (as.flatMap (fun a => bs.map (fun b => a*b))).sum <= A*B := by
  rw [cartesianWeights]
  exact Nat.mul_le_mul ha hb

#print axioms twoDirectional
#print axioms capCount
#print axioms sum_mul_factor
#print axioms cartesianWeights
#print axioms refinedCharge
#print axioms budgetProduct
end TensorProfile64
