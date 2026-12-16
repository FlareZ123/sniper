import Lean

set_option maxHeartbeats 2000000

namespace ConicExtension25

/-- The factor F_2, after v=4 det(H), is a convex interpolation of negative endpoints. -/
theorem factor_two_interpolation (u v : Int) :
    u*u*v*v + (-2*u*u+6*u+4)*v + u*u-10*u-7 =
      (1-v)*(u*u-10*u-7) + v*(-4*u-3) - u*u*v*(1-v) := by
  grind

/-- The factor F_3 has the analogous exact convex interpolation. -/
theorem factor_three_interpolation (u v : Int) :
    (2*u+1)^2*v*v + (-12*u*u-6*u+2)*v + 9*u*u-2*u-7 =
      (1-v)*(u-1)*(9*u+7) + v*(u*u-4*u-4) - (2*u+1)^2*v*(1-v) := by
  grind

/-- The trace of the two independent quadratic norms differs by a constant. -/
theorem coupled_trace (x y a b s A : Int)
    (hx : x*x-5 = 4*a) (hy : y*y-5 = 4*b)
    (hs : 2*s = a+b)
    (hA : A = x*x+y*y-5) : 2*A = 8*(2*s)+10 := by
  omega

/-- Both independent norm values satisfy the fixed affine relation. -/
theorem coupled_norm (x y : Int) :
    (x*x+y*y-5)^2 - 2*(x*y)^2 = (x*x-5)^2+(y*y-5)^2-25 := by
  grind

/-- The modular witness used in the Chinese-remainder construction. -/
theorem witness19 : (194650 : Int) % 19 = 14 := by decide

theorem pentatope_witness19 (a : Int) (ha : 0 <= a) (hb : a < 19) :
    ((a+1)*(a+2)*(a+3)*(a+4)/24) % 19 ≠ 14 := by
  have h : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 ∨ a = 9 ∨ a = 10 ∨ a = 11 ∨ a = 12 ∨ a = 13 ∨ a = 14 ∨ a = 15 ∨ a = 16 ∨ a = 17 ∨ a = 18 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst a <;> decide

#print axioms factor_two_interpolation
#print axioms factor_three_interpolation
#print axioms coupled_trace
#print axioms coupled_norm
#print axioms witness19
#print axioms pentatope_witness19
end ConicExtension25
