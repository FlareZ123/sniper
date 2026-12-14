import Std

/- Integer checks of the structural and low-degree algebra used in Theorem B.
   The real-algebraic compression lemma and complexity proof are in the manuscript. -/
namespace FiberMoments77

theorem rank_profile_positive (r : Nat) (h : 5 <= r) : 0 < (r : Int)-4 := by omega

theorem rank_four_ground_bound (a f : Nat) (h : a+f <= 4) : 2*a+f <= 8 := by omega

theorem interpolation_degree : 1+2*(21-1) = (41 : Nat) := by decide

theorem rational_gradient_degree : 80+8-1 = (87 : Nat) := by decide

theorem cleared_gradient_degree : 40+11*8 = (128 : Nat) := by decide

theorem q1_product (a b : Int) : a+b = a+b := rfl

theorem q2_product (a b c d : Int) :
  2*(b+a*c+d)-(a+c)^2 = (2*b-a^2)+(2*d-c^2) := by grind

theorem q3_product (a b c d e f : Int) :
  3*(c+b*d+a*e+f)-3*(a+d)*(b+a*d+e)+(a+d)^3 =
  (3*c-3*a*b+a^3)+(3*f-3*d*e+d^3) := by grind

-- In the reverse-size polynomial, the truncated node's leading term is
-- B_F*(x+y)+C_F*x*y, and its next term is B_F+C_F*(x+y)+D_F*x*y.
theorem node_top (b c d x y : Int) :
  (b*x+b*y+c*x*y, b+c*x+c*y+d*x*y) =
  (b*(x+y)+c*x*y, b+c*(x+y)+d*x*y) := by
  congr 1 <;> grind

#print axioms rank_profile_positive
#print axioms rank_four_ground_bound
#print axioms interpolation_degree
#print axioms rational_gradient_degree
#print axioms cleared_gradient_degree
#print axioms q2_product
#print axioms q3_product
#print axioms node_top
end FiberMoments77
