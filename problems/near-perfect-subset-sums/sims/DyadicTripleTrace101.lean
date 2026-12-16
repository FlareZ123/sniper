import Std

namespace DyadicTripleTrace101

-- The coefficient required by central cancellation, after clearing A-2,
-- is strictly above h^2-h. The only nonlinear input is positivity of h^2.
theorem required_above (h A B : Int) (hh : 2≤h) (_ha : 3≤A) (hb : 1≤B) :
    h*h*(A+B)-h*(A-2) > (h*h-h)*(A-2) := by
  have p : 0 < h*h*(B+2) := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  simp only [Int.mul_add,Int.mul_sub,Int.sub_mul] at p ⊢
  omega

-- Upper trace: 2*((h-1)^2+(h+2)*(h/2-1)) < 4*(h^2-h)
-- written without division for even h.
theorem trace_strict_gap (h : Int) (hh : 2≤h) :
    2*((h-1)*(h-1))+(h+2)*(h-2) < 4*(h*h-h) := by
  have p : 0 ≤ h*h := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.mul_sub,Int.sub_mul,Int.add_mul,Int.mul_one] at *
  omega

theorem second_symmetric_upper (squares squareOfSum twiceE2 : Int)
    (h : twiceE2=squares-squareOfSum) (hn : 0≤squareOfSum) : twiceE2≤squares := by omega

theorem trace_budget (h oddSum evenSum : Int)
    (ho : oddSum≤(h-1)*(h-1)) (he : 2*evenSum≤(h+2)*(h-2)) :
    2*(oddSum+evenSum)≤2*((h-1)*(h-1))+(h+2)*(h-2) := by omega

#print axioms required_above
#print axioms trace_strict_gap
#print axioms second_symmetric_upper
#print axioms trace_budget
end DyadicTripleTrace101
