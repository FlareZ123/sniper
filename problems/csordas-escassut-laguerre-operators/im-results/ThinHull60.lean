import Std

namespace ThinHull60

-- Taylor coefficients of (D-c)f at an arbitrary real center.
def factorCoeff (c : Rat) (a : Nat → Rat) (j : Nat) : Rat :=
  ((j + 1 : Nat) : Rat) * a (j + 1) - c * a j

-- An inherited root of multiplicity m+1 loses exactly one order.
theorem factor_drops_order (c : Rat) (a : Nat → Rat) (m : Nat)
    (hz : ∀ j < m + 1, a j = 0) (hn : a (m + 1) ≠ 0) :
    (∀ j < m, factorCoeff c a j = 0) ∧ factorCoeff c a m ≠ 0 := by
  constructor
  · intro j hj
    have h1 := hz j (by omega)
    have h2 := hz (j+1) (by omega)
    simp [factorCoeff, h1, h2] <;> grind
  · have hm := hz m (by omega)
    have hpos : (0 : Rat) < ((m + 1 : Nat) : Rat) := by grind
    have hmul : ((m+1 : Nat) : Rat) * a (m+1) ≠ 0 := by
      intro h
      rcases Rat.mul_eq_zero.mp h with h | h
      · grind
      · exact hn h
    unfold factorCoeff
    rw [hm]
    grind

-- If f is nonzero at x and L=f'/f=c, the new zero is simple
-- whenever L' is strictly negative.  Clear the positive denominator.
theorem new_root_nonzero_derivative (f fp fpp c : Rat)
    (_hf : f ≠ 0) (hroot : fp = c*f)
    (hLag : 0 < fp*fp - f*fpp) : fpp - c*fp ≠ 0 := by
  intro h
  have h2 : fpp = c*fp := by grind
  have hz : fp*fp - f*fpp = 0 := by rw [h2, hroot]; grind
  grind

-- Imaginary part of 1/(u+i v)^2 is -2uv/(u^2+v^2)^2.
-- With |v| bounded by B and |u| <= r, its numerator is O(B r).
-- This is the component estimate used for escaped quadratic mass.
theorem square_imag_numerator (u v B r : Rat)
    (hB : 0 ≤ B) (hr : 0 ≤ r)
    (hu1 : -r ≤ u) (hu2 : u ≤ r)
    (hv1 : -B ≤ v) (hv2 : v ≤ B) :
    -2*B*r ≤ 2*u*v ∧ 2*u*v ≤ 2*B*r := by
  by_cases hu : 0 ≤ u <;> by_cases hv : 0 ≤ v
  · have h1 : 0 ≤ (r-u)*v := Rat.mul_nonneg (by grind) hv
    have h2 : 0 ≤ r*(B-v) := Rat.mul_nonneg hr (by grind)
    have h3 : 0 ≤ u*v := Rat.mul_nonneg hu hv
    have h4 : 0 ≤ B*r := Rat.mul_nonneg hB hr
    grind
  · have h1 : 0 ≤ (r-u)*(-v) := Rat.mul_nonneg (by grind) (by grind)
    have h2 : 0 ≤ r*(B+v) := Rat.mul_nonneg hr (by grind)
    have h3 : 0 ≤ u*(-v) := Rat.mul_nonneg hu (by grind)
    have h4 : 0 ≤ B*r := Rat.mul_nonneg hB hr
    grind
  · have h1 : 0 ≤ (r+u)*v := Rat.mul_nonneg (by grind) hv
    have h2 : 0 ≤ r*(B-v) := Rat.mul_nonneg hr (by grind)
    have h3 : 0 ≤ (-u)*v := Rat.mul_nonneg (by grind) hv
    have h4 : 0 ≤ B*r := Rat.mul_nonneg hB hr
    grind
  · have h1 : 0 ≤ (r+u)*(-v) := Rat.mul_nonneg (by grind) (by grind)
    have h2 : 0 ≤ r*(B+v) := Rat.mul_nonneg hr (by grind)
    have h3 : 0 ≤ (-u)*(-v) := Rat.mul_nonneg (by grind) (by grind)
    have h4 : 0 ≤ B*r := Rat.mul_nonneg hB hr
    grind

-- The real inverse-square numerator is r^2 - 2 v^2.
-- At sufficiently distant roots it is nonnegative, regardless of tilt.
theorem escaped_real_nonneg (u v B : Rat)
    (_hB : 0 ≤ B) (hv1 : -B ≤ v) (hv2 : v ≤ B)
    (hfar : 2*B*B ≤ u*u+v*v) : 0 ≤ u*u-v*v := by
  have h1 : 0 ≤ (B-v)*(B+v) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- In the sparse example the far reciprocal-denominator bound is uniform:
-- if n^2 is at least 2X then n^2-X is at least half n^2.
theorem sparse_far_denominator (n X : Rat) (h : 2*X ≤ n*n) :
    n*n ≤ 2*(n*n-X) := by grind

#print axioms factor_drops_order
#print axioms new_root_nonzero_derivative
#print axioms square_imag_numerator
#print axioms escaped_real_nonneg
#print axioms sparse_far_denominator

end ThinHull60
