import Std

namespace SharpRootArithmetic

-- Doubled triangular coefficients avoid division.
theorem split_linear_identity (a b : Int) :
    (a+b-1)*b*(b+1)-2*a*b = b*(b-1)*(a+b+1) := by grind

theorem split_linear_nonneg (a b : Int) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    0 ≤ (a+b-1)*b*(b+1)-2*a*b := by
  rw [split_linear_identity]
  exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)

theorem top_block_linear_identity (a b : Int) :
    2*(a+b-1)*b+a*(a+1)-(a+b)*(a+b+1) = b*(b-3) := by grind

theorem top_block_linear_nonneg (a b : Int) (hb : 1 ≤ b) :
    0 ≤ 2+2*(a+b-1)*b+a*(a+1)-(a+b)*(a+b+1) := by
  have he : 2+2*(a+b-1)*b+a*(a+1)-(a+b)*(a+b+1) = (b-1)*(b-2) := by grind
  rw [he]
  by_cases h : b = 1
  · simp [h]
  · exact Int.mul_nonneg (by omega) (by omega)

theorem tie_identity (q d c : Int) :
    (2*q-(2*q+d))*c+q*(2*q+d)*(2*q+d-3)+1 =
      -d*(c-q*(4*q+d-3))+(2*q-1)*(2*q*q-2*q-1) := by grind

theorem tie_min_c_identity (q d : Int) :
    d*(q*(4*q+d-3)-(8*q*q-6*q-1))+(2*q-1)*(2*q*q-2*q-1) =
      (d-(2*q-1))*(q*(d-2*q+2)+1) := by grind

theorem tie_min_c_nonneg (q d : Int) (hq : 2 ≤ q) (hd : 1 ≤ d)
    (hodd : d % 2 = 1) :
    0 ≤ (d-(2*q-1))*(q*(d-2*q+2)+1) := by
  by_cases h : d ≥ 2*q-1
  · have hh : 0 ≤ q*(d-2*q+2) := Int.mul_nonneg (by omega) (by omega)
    exact Int.mul_nonneg (by omega) (by omega)
  · have hh : d ≤ 2*q-3 := by omega
    have hp : q*(d-2*q+2) ≤ -q := by
      have hm : 0 ≤ q*(-1-(d-2*q+2)) := Int.mul_nonneg (by omega) (by omega)
      have he : q*(-1-(d-2*q+2)) = -q-q*(d-2*q+2) := by grind
      omega
    have hm : 0 ≤ (-(d-(2*q-1)))*(-(q*(d-2*q+2)+1)) := Int.mul_nonneg (by omega) (by omega)
    have he : (-(d-(2*q-1)))*(-(q*(d-2*q+2)+1)) = (d-(2*q-1))*(q*(d-2*q+2)+1) := by grind
    rwa [he] at hm

end SharpRootArithmetic
#print axioms SharpRootArithmetic.split_linear_nonneg
#print axioms SharpRootArithmetic.top_block_linear_nonneg
#print axioms SharpRootArithmetic.tie_identity
#print axioms SharpRootArithmetic.tie_min_c_nonneg
