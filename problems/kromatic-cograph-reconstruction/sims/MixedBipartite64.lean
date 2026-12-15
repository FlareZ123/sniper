import Std

/-! Scalar arithmetic in the mixed balanced/unbalanced bipartite partition proof. -/
namespace MixedBipartite64

theorem doubled_pair_gap (ell a : Int) (h : a < ell) :
    ell*(ell+1)-2*a > ell*(ell-1) := by
  rw [Int.mul_add,Int.mul_sub,Int.mul_one]
  omega

/-- An odd number plus a multiple of two is never zero. -/
theorem many_balanced_nonzero (k h delta : Int) :
    1+2*k*(h-2+2*delta) ≠ 0 := by
  rw [Int.mul_assoc]
  omega

/-- With one balanced component of size >=2, the two possible values are plus or minus one. -/
theorem single_balanced_nonzero (delta : Int) (_h : delta=0 ∨ delta=1) :
    1+2*(-1+delta) ≠ 0 := by omega

/- Twice the derivative at the Bell-root slice for K_{a,a+1} disjoint K2.
    Counts: N=2a+3, n_ell=2a+5, p_ell=2a+4; the residual edge total is
    2a(a+1)+1. The doubled derivative is -4(a+1). -/
theorem exceptional_derivative (a : Int) :
    ((2*a+3)*(2*a+2)-2*a*(a+1)-2)
    -(2*a+5)*((a+2)*(a+1)) + 4*(a+1)*a+2
    - a*(a+1)*((2*a+5)-2*(2*a+4)) = -4*(a+1) := by
  grind

theorem exceptional_derivative_nonzero (a : Int) (ha : 2 ≤ a) :
    ((2*a+3)*(2*a+2)-2*a*(a+1)-2)
    -(2*a+5)*((a+2)*(a+1)) + 4*(a+1)*a+2
    - a*(a+1)*((2*a+5)-2*(2*a+4)) ≠ 0 := by
  rw [exceptional_derivative]
  omega

#print axioms doubled_pair_gap
#print axioms many_balanced_nonzero
#print axioms single_balanced_nonzero
#print axioms exceptional_derivative
#print axioms exceptional_derivative_nonzero
end MixedBipartite64
