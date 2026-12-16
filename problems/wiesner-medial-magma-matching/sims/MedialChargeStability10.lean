import Std

namespace MedialChargeStability10

/-- The three-mark coverage polynomial, including the exact correction
for the triple event. -/
theorem triple_profile (N : Nat) (h : N ≤ 3) :
    2 * (if N > 0 then 1 else 0) + N * (N-1) =
      2*N + 2*(if N = 3 then 1 else 0) := by
  have hh : N = 0 ∨ N = 1 ∨ N = 2 ∨ N = 3 := by omega
  rcases hh with hh | hh | hh | hh <;> subst N <;> decide

/-- Splitting a signed kernel into its positive and negative sums:
nonnegative total mean implies the negative part is at most half the L1 norm. -/
theorem one_sided_budget (pos neg : Nat) (h : neg ≤ pos) :
    2*neg ≤ pos+neg := by omega

/-- For nonnegative charge values x,y, a pair with residual budget s has
an exact deficit certificate, even when the factorized proxy exceeds s. -/
theorem deficit_certificate (k s z xy err : Int)
    (h : z ≤ s) (herr : xy ≤ z + err) :
    k-s ≤ max 0 (k-xy) + max 0 err := by
  have h1 : k-xy ≤ max 0 (k-xy) := Int.le_max_right ..
  have h2 : err ≤ max 0 err := Int.le_max_right ..
  omega

/-- Integer occupancy bound for d rows sharing a set of ordinary marks.
The charge-palette Cauchy inequality has already been cleared of denominators.
If the per-row charge lower bound squared exceeds the pair-charge allowance,
the population is bounded independently of the magma size. -/
theorem occupancy (d A B C : Nat) (hd : 0 < d) (hAB : B < A)
    (h : A*d*d ≤ B*d*d + C*d) : d*(A-B) ≤ C := by
  have hab : A = B+(A-B) := by omega
  have h' : (A-B)*d*d ≤ C*d := by
    rw [hab, Nat.add_mul, Nat.add_mul] at h
    omega
  have h'' : ((A-B)*d)*d ≤ C*d := h'
  exact Nat.mul_comm (A-B) d ▸ Nat.le_of_mul_le_mul_right h'' hd

/-- Endpoint form of the bilinear hinge majorizer at the two interior
knots L and U, cleared of a positive denominator.  The interpolation
between endpoints is supplied in the analytic manuscript. -/
theorem hinge_corner (U L : Int) (hL : 0 ≤ L) (hU : L ≤ U) :
    (U-L)*(U*L-L*L) = L*(U-L)*(U-L) := by
  grind

#print axioms triple_profile
#print axioms one_sided_budget
#print axioms deficit_certificate
#print axioms occupancy
#print axioms hinge_corner
end MedialChargeStability10
