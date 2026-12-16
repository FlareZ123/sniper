import Std
theorem three_corner_area (a b c d : Int) :
    (a-(a+c))*(b+d)+(a+c)*d = a*d-b*c := by grind
theorem common_prefix_a_lt_b (A B X : Int) :
    (A+X)^2+B^2-(B+X)^2+(B+X)^2-(A+B+X)^2 = -2*A*B-2*B*X := by grind
theorem common_prefix_b_lt_a (A B X : Int) :
    B^2+(A+X)^2-(A+B+X)^2 = -2*A*B-2*B*X := by grind
theorem complete_common_block (A B X Y U V : Int) :
    A*B+B*X+A*Y+U*V = (A+X)*(B+Y)+U*V-X*Y := by grind
theorem reduced_count (M : Int) : M-(2*M-4)+(M-3)=1 := by omega
theorem one_omission (S1 S2 L e : Int) (h1 : S1=e*L) (he : e=1 ∨ e= -1) :
    S2-e*S1^2 = S2-e*L^2 := by
  rcases he with h | h <;> subst e <;> rw [h1] <;> grind
#print axioms three_corner_area
#print axioms common_prefix_a_lt_b
#print axioms common_prefix_b_lt_a
#print axioms complete_common_block
#print axioms reduced_count
#print axioms one_omission
