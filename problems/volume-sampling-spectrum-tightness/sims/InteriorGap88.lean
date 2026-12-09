import Lean

-- Algebraic shadows of the analytic projection and marginal arguments.
theorem triangle_gap_cross (n r : Rat) :
    r*(n-r)*(n-2)^2-(n-2*r)^2*(n-1) =
      n^2*(r-1)*(n-r-1) := by grind

theorem real_triangle_obstruction (a b c : Rat) :
    (a*b*c)^2=a^2*b^2*c^2 := by grind

theorem triangle_error_budget (L1 L2 L3 B T : Rat)
    (hB : B=2*L1+L2) (hT : 2*T=L3+6*L1+3*B) :
    2*T+3*B=L3+18*L1+6*L2 := by grind

theorem rank_two_complement (x y : Rat) :
    1-(3-x)+(3-2*x+y)=1-x+y := by grind

theorem coefficient_pair_derivative (a b c d t : Rat) :
    a*(c+d*t)-(b+a*t)*d=a*c-b*d := by grind

theorem triple_angle (c : Rat) :
    (4*c^3-3*c)-c=4*c*(c^2-1) := by grind

theorem conference_four_gap (n : Rat) (h : 8 <= n) :
    3*(n-1)>n-3 ∧ 3*(n-1)<9*(n-3) := by grind

theorem pfaffian_sign_square (a b c : Int)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1) (hc : c=1 ∨ c= -1) :
    (a-b+c)^2=1 ∨ (a-b+c)^2=9 := by grind

#print axioms triangle_gap_cross
#print axioms real_triangle_obstruction
#print axioms triangle_error_budget
#print axioms rank_two_complement
#print axioms coefficient_pair_derivative
#print axioms triple_angle
#print axioms conference_four_gap
#print axioms pfaffian_sign_square
