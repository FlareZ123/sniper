import Std
namespace BiconeStability105

-- The endpoint-to-center half-shift used in the weighted cube estimate.
theorem halfShiftWeight (z : Rat) (h0 : -1 ≤ z) (h1 : z ≤ 1) :
    0 ≤ 1-z ∧ 0 ≤ 1+z ∧
    (1-z)/2 + z = (z+1)/2 ∧
    z-(1+z)/2 = (z-1)/2 := by grind

-- The uniform interval pair-crossing kernel is controlled by boundary distance.
theorem intervalKernelPos (z : Rat) (h0 : 0 ≤ z) (h1 : z ≤ 1) :
    0 ≤ 1-z*z ∧ 1-z*z ≤ 2*(1-z) := by
  have p := Rat.mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1+z by grind)
  have q := Rat.mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1-z by grind)
  grind

theorem intervalKernelNeg (z : Rat) (h0 : -1 ≤ z) (h1 : z ≤ 0) :
    0 ≤ 1-z*z ∧ 1-z*z ≤ 2*(1+z) := by
  have p := Rat.mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1+z by grind)
  have q := Rat.mul_nonneg (show 0 ≤ 1+z by grind) (show 0 ≤ 1+z by grind)
  grind

-- Cross-multiplied slope signal at two radii; no division hypotheses hidden.
theorem angularSlopeSignal (t u v s : Rat) :
    u*((v-t)*s)-v*((u-t)*s) = t*(v-u)*s := by grind

theorem angularSignalPositive (t u v : Rat) (ht : 0 < t) (huv : u < v) :
    0 < t*(v-u) := by
  exact Rat.mul_pos ht (by grind)

-- Exact positivity of the adjacent allocation reserve, uniformly in u.
theorem adjacentReserve (a c eta : Rat) (ha : a ≤ c) (hc : c < 1)
    (he : 0 ≤ eta) : (1-c)*eta ≤ (1-a)*eta := by
  exact Rat.mul_le_mul_of_nonneg_right (by grind) he

-- Support normalization: twice the negative part plus signed mass bounds L1.
-- Here p, n are the integrated positive/negative parts.
theorem signedMassIdentity (p n : Rat) : p+n=(p-n)+2*n := by grind

-- Complete the square in the dual perturbation estimate.
theorem quadraticGain (k x : Rat) : -x*x+k*x ≤ k*k/4 := by
  have h := Rat.mul_nonneg (show 0 ≤ (2*x-k)*(2*x-k) by
    by_cases h : 0 ≤ 2*x-k
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(2*x-k) := by grind
      have hp := Rat.mul_nonneg h' h'
      grind) (show 0 ≤ (1:Rat) by decide)
  grind

-- Ratio comparison is performed after a positive-denominator cross product.
theorem ratioNumerator (C d D delta e : Rat) (h : D=d+e) :
    d*(C-delta)-C*D = -d*delta-C*e := by grind

-- 2x2 PSD consequence, sufficient for each row in the Hessian argument.
-- Nonnegativity of the quadratic for all rational k gives the cross bound.
theorem psdCross (a b c : Rat) (ha : 0 < a)
    (h : ∀ k : Rat, 0 ≤ a*k*k+2*b*k+c) : b*b ≤ a*c := by
  have q := h (-b/a)
  have ha0 : a ≠ 0 := by grind
  have hq := Rat.mul_nonneg (Rat.le_of_lt ha) q
  have eq : a*(a*(-b/a)*(-b/a)+2*b*(-b/a)+c)=a*c-b*b := by
    grind
  rw [eq] at hq
  exact (Rat.le_iff_sub_nonneg _ _).mpr hq

#print axioms halfShiftWeight
#print axioms intervalKernelPos
#print axioms intervalKernelNeg
#print axioms angularSlopeSignal
#print axioms angularSignalPositive
#print axioms adjacentReserve
#print axioms signedMassIdentity
#print axioms quadraticGain
#print axioms ratioNumerator
#print axioms psdCross
end BiconeStability105
