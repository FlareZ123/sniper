import Lean

/- Arithmetic bridge for the dyadic norm-equation counting proof. -/
theorem pell_xy (a e p q A B : Int)
    (ha : p*A = a^2) (hb : q*B = (a+e)^2) :
    p*(B-A)-(p-q)*A = 2*e*a+e^2+(p-q)*(B-A) ∧
    (p*(B-A))*((p-q)*A) = ((p-q)*(B-A))*a^2 := by grind

theorem pell_discriminant (a e N x y : Int)
    (h1 : x-y = 2*e*a+e^2+N) (h2 : x*y = N*a^2) :
    (x+y)^2 = (e^2+N)*((2*a+e)^2+N) := by grind

theorem pell_reconstruct (a e N x y z : Int)
    (h1 : x-y = e*(2*a+e)+N) (h2 : x+y=z) :
    2*x=z+e*(2*a+e)+N ∧ 2*y=z-e*(2*a+e)-N := by omega

theorem pell_small_product (x y p B u v a : Int)
    (h1 : x=p*v) (h2 : y=u*B) (h3 : p*B>=a^2)
    (h4 : 0<=u*v) (h5 : 0<=x) (h7 : y<=x) :
    (u*v)*a^2<=x^2 := by
  have h8 := Int.mul_le_mul_of_nonneg_left h3 h4
  have h9 := Int.mul_le_mul_of_nonneg_left h7 h5
  calc
    (u*v)*a^2 <= (u*v)*(p*B) := h8
    _ = x*y := by grind
    _ <= x*x := h9
    _ = x^2 := by grind

theorem pell_dyadic_product (K S W : Int) :
    (K*S)^2*(S*W^2)*(K*W) = (K*S*W)^3 := by grind

#print axioms pell_xy
#print axioms pell_discriminant
#print axioms pell_reconstruct
#print axioms pell_small_product
#print axioms pell_dyadic_product
