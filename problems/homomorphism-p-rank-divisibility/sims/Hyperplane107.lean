import Std

namespace Agent107Hyperplane

theorem critical_ratio_identity (p x y t : Int) :
    p*x*t - t*(x-1+y) = t*((p-1)*x+1-y) := by grind

theorem fast_three_bounds (M N P b c v w z : Int)
    (hN : N = M+b) (hP : P = N+c)
    (hb : 4*M < 5*b) (hc : 4*N < 5*c)
    (hbcap : b <= M) (hvcap : v <= M) (hwcap : w <= N)
    (hv : 4*M < 5*v) (hw : 4*N < 5*w) (hz : 4*P < 5*z) :
    11*M < 25*(w-v) ∧ 99*M < 125*(z-w) ∧
    5*(M-v) < M ∧ 5*(N-w) < 2*M ∧
    2*M < 5*b ∧ 2*M < 5*(w-v) ∧ 2*M < 5*(z-w) := by
  omega

theorem ratio_low (c x y : Int) (hc : 2 <= c) (hx : c+1 <= x)
    (hy : y <= x) :
    0 < c*x+1-y ∧ x-1+y < 2*(c*x+1-y) := by
  have hcx : 2*x <= c*x := Int.mul_le_mul_of_nonneg_right hc (by omega)
  omega

theorem ratio_high (c x y : Int) (hc : 2 <= c) (hx : c+1 <= x)
    (hy : (c+1)*x <= y) :
    0 < y-c*x-1 ∧ x-1+y < (c+4)*(y-c*x-1) := by
  have hy' : c*x+x <= y := by simpa [Int.add_mul] using hy
  have hB : x-1 <= y-c*x-1 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hB (show 0 <= c+3 by omega)
  have heq : (c+3)*(x-1) - (c+1)*x = 2*x-c-3 := by grind
  have hstrict : (c+1)*x < (c+3)*(x-1) := by omega
  have hsum : (c+4)*(y-c*x-1) = (c+3)*(y-c*x-1)+(y-c*x-1) := by grind
  have hcx : (c+1)*x = c*x+x := by grind
  omega

theorem cube_dominates (c : Int) (hc : 2 <= c) : c+4 < c*c*c := by
  have h1 := Int.mul_le_mul_of_nonneg_right hc (show 0 <= c by omega)
  have h2 : 4 <= c*c := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right h2 (show 0 <= c by omega)
  omega

theorem triple_budget_first (a b c d : Nat)
    (h1 : 5*b <= 9*a) (h2 : c <= 2*b) (h3 : d <= 2*c) :
    5*d <= 36*a := by omega

theorem triple_budget_middle (a b c d : Nat)
    (h1 : b <= 2*a) (h2 : 5*c <= 9*b) (h3 : d <= 2*c) :
    5*d <= 36*a := by omega

theorem triple_budget_last (a b c d : Nat)
    (h1 : b <= 2*a) (h2 : c <= 2*b) (h3 : 5*d <= 9*c) :
    5*d <= 36*a := by omega

#print axioms critical_ratio_identity
#print axioms fast_three_bounds
#print axioms ratio_low
#print axioms ratio_high
#print axioms cube_dominates
#print axioms triple_budget_first
#print axioms triple_budget_middle
#print axioms triple_budget_last
end Agent107Hyperplane
