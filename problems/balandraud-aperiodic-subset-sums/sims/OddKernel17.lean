import Lean
import Std
namespace OddKernel17

-- All numbers are scaled by four; this is the continuous layer bound.
theorem scaled_identity (N m a : Int) :
    4*N + (m-a-2)^2 + 2*N*(m-a-2) - (m*m+2*m+4) =
    2*m*(N-a-3) + a*a + 4*a - 2*N*a := by
  grind

theorem large_kernel_payment (N m a : Int)
    (hn : 21 <= N) (ha : 0 <= a) (ha' : 2*a <= N)
    (hm : 7*N <= 5*m) :
    0 <= 2*m*(N-a-3) + a*a + 4*a - 2*N*a := by
  have p : 0 <= (2*m)*(N-2*a) := Int.mul_nonneg (by omega) (by omega)
  have q : 0 <= N*(N-2*a) := Int.mul_nonneg (by omega) (by omega)
  have r : 0 <= (5*m-7*N)*(N-6) := Int.mul_nonneg (by omega) (by omega)
  have t : 0 <= N*(N-21) := Int.mul_nonneg (by omega) (by omega)
  have u : 0 <= a*a := Int.mul_nonneg ha ha
  grind

-- When z<q, at least one partially filled fibre supplies its origin credit.
theorem exception_payment (q z n f : Int)
    (hz : z < q) (hn : n-2 <= 5*z) (hf : 3 <= f) :
    n <= 5*z+(q-z)*f := by
  have p : 0 <= (q-z-1)*f := Int.mul_nonneg (by omega) (by omega)
  grind

-- Exact layer recurrence after adding two terms to each of five bins.
theorem five_step_delta (m : Int) :
    (m+10)*(m+12) - m*(m+2) = 20*m+120 := by
  grind

theorem small_origin_cap (N a : Int)
    (hn : 16 <= N) (_ha : 0 <= a) (hf : (a+1)*(a+1)<4*N) :
    2*a <= N := by
  apply Classical.byContradiction
  intro h
  have p : 0 <= (2*a-N)*(2*a+N+4) := Int.mul_nonneg (by omega) (by omega)
  have q : 0 <= N*(N-16) := Int.mul_nonneg (by omega) (by omega)
  grind

end OddKernel17
#print axioms OddKernel17.scaled_identity
#print axioms OddKernel17.large_kernel_payment
#print axioms OddKernel17.exception_payment
#print axioms OddKernel17.five_step_delta
#print axioms OddKernel17.small_origin_cap
