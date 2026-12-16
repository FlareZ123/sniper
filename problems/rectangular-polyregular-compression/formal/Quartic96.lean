
import Std
set_option autoImplicit false

namespace Quartic96

-- Checking a nonnegative interaction kernel on a finite square is enough
-- once the one-variable quadratic dominates its finite lower bound.
def kernel (c beta : Int) (q : Nat → Int) (x y : Nat) : Int :=
  c * Int.ofNat x * Int.ofNat y + q x + q y + beta

theorem kernel_outside (c beta lower : Int) (q : Nat → Int) (T x y : Nat)
    (hc : 0 ≤ c) (hl : ∀ n, lower ≤ q n)
    (hlarge : ∀ n, T ≤ n → 0 ≤ q n + lower + beta)
    (hout : T ≤ x ∨ T ≤ y) :
    0 ≤ kernel c beta q x y := by
  have hx : 0 ≤ Int.ofNat x := Int.ofNat_nonneg x
  have hy : 0 ≤ Int.ofNat y := Int.ofNat_nonneg y
  have hxy : 0 ≤ c * Int.ofNat x * Int.ofNat y :=
    Int.mul_nonneg (Int.mul_nonneg hc hx) hy
  have hlx := hl x
  have hly := hl y
  unfold kernel
  rcases hout with h | h
  · have hh := hlarge x h
    omega
  · have hh := hlarge y h
    omega

theorem finite_square_test (c beta lower : Int) (q : Nat → Int) (T : Nat)
    (hc : 0 ≤ c) (hl : ∀ n, lower ≤ q n)
    (hlarge : ∀ n, T ≤ n → 0 ≤ q n + lower + beta)
    (hfinite : ∀ x y, x < T → y < T → 0 ≤ kernel c beta q x y) :
    ∀ x y, 0 ≤ kernel c beta q x y := by
  intro x y
  by_cases hx : x < T
  · by_cases hy : y < T
    · exact hfinite x y hx hy
    · exact kernel_outside c beta lower q T x y hc hl hlarge (Or.inr (by omega))
  · exact kernel_outside c beta lower q T x y hc hl hlarge (Or.inl (by omega))

-- Coefficients of t*(T+y)*(A+B*y+C*y^2).
theorem shifted_kernel_coefficients (t T A B C : Int)
    (ht : 0 < t) (hT : 0 < T) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) :
    0 < t*T*A ∧ 0 < t*(A+T*B) ∧ 0 < t*(B+T*C) ∧ 0 < t*C := by
  have hTB := Int.mul_pos hT hB
  have hTC := Int.mul_pos hT hC
  exact ⟨Int.mul_pos (Int.mul_pos ht hT) hA,
    Int.mul_pos ht (by omega),
    Int.mul_pos ht (by omega), Int.mul_pos ht hC⟩

-- A positive quadratic coupling pays a negative linear coefficient
-- after a fixed threshold shift.
theorem shifted_linear (ell C M : Int)
    (h : -ell ≤ C*M) : 0 ≤ ell+C*M := by omega

-- Even if the threshold corner is not an attainable feature vector,
-- one positive square pays the sum of all bounded linear costs.
theorem artificial_corner (C M loss : Int)
    (hM : 0 ≤ M) (hpay : loss ≤ C*M) :
    0 ≤ C*M*M-loss*M := by
  have h := Int.mul_le_mul_of_nonneg_right hpay hM
  omega

end Quartic96

#print axioms Quartic96.kernel_outside
#print axioms Quartic96.finite_square_test
#print axioms Quartic96.shifted_kernel_coefficients
#print axioms Quartic96.shifted_linear
#print axioms Quartic96.artificial_corner
