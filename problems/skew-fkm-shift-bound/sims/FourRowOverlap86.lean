import Std
namespace FourRowOverlap86

-- The affine telescoping transport has admissible shift mass.
theorem affine_transport (old new x y A : Int)
    (ho : 0 ≤ old) (hn : old ≤ new) (_hx : 0 ≤ x)
    (hxy : x ≤ y) (hA : x ≤ A) (hceil : old*y ≤ new*x) :
    0 ≤ new*x-old*y ∧ new*x-old*y ≤ A*(new-old) := by
  have h1 := Int.mul_nonneg ho (by omega : 0 ≤ y-x)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ A-x) (by omega : 0 ≤ new-old)
  grind

-- Paying an entire multiple of A through one transport witness, followed
-- by one residual positive word, matches the target constant coefficient.
theorem batch_positive_remainder (t s A k K r n u v : Rat)
    (h : A*k = K+r) :
    t^2*(t+A*s)*(n*v-k*u) + t^2*(t+r*s)*u =
      t^2*s*(A*n*v-K*u) + t^3*(n*v-(k-1)*u) := by
  grind

theorem batch_zero_remainder (t s A k K n u v : Rat)
    (h : A*k = K) :
    t^2*(t+A*s)*(n*v-k*u) =
      t^2*s*(A*n*v-K*u) + t^3*(n*v-k*u) := by
  grind

-- The exact correction is never a negative returned multiplicity.
theorem return_nonnegative (A k K : Int)
    (_hA : 0 < A) (hK : 0 ≤ K) (hk : 0 ≤ k)
    (h : K ≤ A*k) (h' : A*k-K < A) :
    0 ≤ k - (if 0 < A*k-K then 1 else 0) := by
  split <;> rename_i hh
  · by_cases hk0 : k=0
    · subst k; simp at hh; omega
    · omega
  · omega

-- Removing n full A-blocks before the last lift decreases its ceiling
-- count by exactly n.
theorem remaining_ceiling (A M n : Nat) (hA : 0 < A) (h : A*n ≤ M) :
    n+(M-A*n+A-1)/A=(M+A-1)/A := by
  have hm : M-A*n+A-1+A*n=M+A-1 := by omega
  rw [← hm, Nat.add_mul_div_left _ _ hA]
  omega
end FourRowOverlap86
#print axioms FourRowOverlap86.affine_transport
#print axioms FourRowOverlap86.batch_positive_remainder
#print axioms FourRowOverlap86.batch_zero_remainder
#print axioms FourRowOverlap86.return_nonnegative
#print axioms FourRowOverlap86.remaining_ceiling
