import Std
namespace RoundBounds46
theorem barrier_poly (x : Int) (hx : 0 <= x) :
  0 < 4*(x*x*x-3*x*x+36*x+28) := by
  have h1 : 0 <= (2*x-3)*(2*x-3) := by have h := Int.sq_nonneg (2*x-3); grind
  have h2 : 0 <= x*((2*x-3)*(2*x-3)) := Int.mul_nonneg hx h1
  have h3 : 0 <= 135*x := Int.mul_nonneg (by decide) hx
  have he : 4*(x*x*x-3*x*x+36*x+28) = x*((2*x-3)*(2*x-3))+135*x+112 := by grind
  omega
theorem error_budget : 348*1000+4808 < 1000*1000 := by decide
theorem one_eleven : 11*(1000+68) < 12000-136 := by decide
theorem square_completion (u w : Int) :
  3*w*w + 43200*u*u - 720*u*w = 3*(w-120*u)*(w-120*u) := by grind
theorem odd_gap (l : Nat) (hl : 3 <= l) : 15 <= l*(l+2) := by
  have h := Nat.mul_le_mul hl (show 5 <= l+2 by omega)
  omega
theorem curvature_budget (tau2 d : Nat) : 2*(tau2+2*d) <= 2*tau2+6*d := by omega
#print axioms barrier_poly
#print axioms error_budget
#print axioms one_eleven
#print axioms square_completion
#print axioms odd_gap
#print axioms curvature_budget
end RoundBounds46
