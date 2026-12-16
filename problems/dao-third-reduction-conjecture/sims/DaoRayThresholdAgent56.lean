import Std

/-! Arithmetic part of the ray-extension colon proof. No ring theorem is asserted. -/
namespace DaoRayThresholdAgent56

/-- Coefficient order required by I*m^k in the ray slot of depth a. -/
def target (k a : Nat) : Nat := k - a + 1

/-- Lower bound obtained in the ray colon by x+v when t <= k < L. -/
def lowColon (k a : Nat) : Nat := max (k - a) 1

/-- Parameter multiplication supplies one order. -/
theorem parameter_mul (k a : Nat) : target k a ≤ lowColon k a + 1 := by
  unfold target lowColon
  omega

/-- Positive ray multiplication strictly increases the depth. -/
theorem ray_mul (k a j : Nat) (hj : 0 < j) :
    target k (a+j) ≤ lowColon k a := by
  unfold target lowColon
  omega

/-- Scalar-to-ray transition. -/
theorem scalar_mul (k j : Nat) (hj : 0 < j) (hk : 0 < k) :
    target k j ≤ k := by
  unfold target
  omega

/-- At or beyond the reduction number L, the x-colon uses ordinary order k-a. -/
theorem high_mul (k L a j : Nat) (hk : L ≤ k) (haj : a+j ≤ L) (hj : 0 < j) :
    target k (a+j) ≤ k-a := by
  unfold target
  omega

/-- The order required in the shared socle becomes weaker after the ray is attached. -/
theorem socle_relaxation (k t L : Nat) (ht : t ≤ L) :
    target k L ≤ target k t := by
  unfold target
  omega

/-- The weak-m-fullness counterexample has enough order to multiply into the shared socle. -/
theorem top_witness (d t L : Nat) (ht : t ≤ L) :
    target d L ≤ target d t := socle_relaxation d t L ht

/-- Exact recursion of the ray and socle exponents after reduction. -/
theorem reduction_shift (k L a : Nat) (hk : L ≤ k) (ha : a ≤ L) :
    (k+1-a) = (k-a)+1 := by omega

#print axioms parameter_mul
#print axioms ray_mul
#print axioms scalar_mul
#print axioms high_mul
#print axioms socle_relaxation
#print axioms top_witness
#print axioms reduction_shift
end DaoRayThresholdAgent56
