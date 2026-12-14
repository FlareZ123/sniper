import Std

/-! Discrete and exact-arithmetic support for bounded-cardinality
scale stability. The analytic uncertainty and compactness arguments
are proved in the accompanying manuscript, not formalized here. -/
namespace BoundedWidthStability12

/-- The selected Gaussian exponents lie strictly beyond the
Hardy uncertainty threshold (Fourier convention exp(-i*x*xi)).
The statement clears the positive rational denominators. -/
theorem hardy_threshold : 1*2*8 < 4*5 := by decide

/-- Product splitting for the two Gaussian tail factors, after
clearing the denominator 8. Here u=w^2 and v=|xi|^2. -/
theorem gaussian_split (u v : Nat) (hu : 1 <= u) (hv : 1 <= v) : u+v <= 2*u*v := by
  have h1 : u <= u*v := by
    simpa using Nat.mul_le_mul_left u hv
  have h2 : v <= u*v := by
    simpa using Nat.mul_le_mul_right v hu
  rw [Nat.mul_assoc, Nat.two_mul]
  omega

/-- Absolute index-distance difference is controlled by the
input/output index distance; this is the scale-weight commutator. -/
theorem scale_distance (j k h : Int) : (j-h).natAbs <= (k-h).natAbs + (j-k).natAbs := by
  omega

theorem scale_distance_reverse (j k h : Int) : (k-h).natAbs <= (j-h).natAbs + (j-k).natAbs := by
  omega

/-- Every octave contains at most one width under ratio-two separation.
Integer version of the elementary linear order obstruction. -/
theorem one_octave (w v t : Int) (hw : t <= w) (hv : v < 2*t) (hgap : 2*w <= v) : False := by
  omega

/-- A fixed bound M per level gives a fixed count bound for a bounded
integer scale window. Counts may be repeated within each level. -/
theorem octave_count (counts : List Nat) (M : Nat) (h : forall c, c ∈ counts -> c <= M) :
    counts.sum <= counts.length*M := by
  induction counts with
  | nil => simp
  | cons c cs ih =>
    have hc := h c (by simp)
    have hs : forall z, z ∈ cs -> z <= M := by
      intro z hz
      exact h z (by simp [hz])
    have hh := ih hs
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

#print axioms hardy_threshold
#print axioms gaussian_split
#print axioms scale_distance
#print axioms scale_distance_reverse
#print axioms one_octave
#print axioms octave_count
end BoundedWidthStability12
