import Std
set_option autoImplicit false

-- Rodrigues tail maximizer: positive square over the positive denominator.
theorem rodrigues_degree_max (s z : Int) :
  1-(1-s^2)*z-(1+s)^2*z*(1-z) = (1-(1+s)*z)^2 := by grind

-- Fixed-k consecutive j ratio: denominator minus numerator.
theorem rodrigues_series_ratio (a b j k : Int) :
  (j+1-k)*(a+b+j+k)-(j+1)*(a+j) =
  (j+1)*b-k*(k+a+b-1) := by grind

-- The removable second boundary correction, clearing denominator 256.
theorem second_boundary_correction (A B : Int) :
  32-(6*A^2+4*A*B)+16*(A+2*B)*(A+4*B)
    -(A+4*B)*(25*A+94*B)-32*(A+2*B)^2 =
  32-47*A^2-230*A*B-376*B^2 := by grind

-- The order-h^2 term of the tip Hessian, clearing denominator 64.
theorem tip_second_coefficient (A B : Int) :
  8*A*(3*A+2*B)-A*(A+2*B)*(47*A^2+166*A*B+120*B^2-32) =
  -A*(47*A^3+260*A^2*B+452*A*B^2-56*A+240*B^3-80*B) := by grind

-- At the root, g=1+2/q; the coefficients of A(h) are rational in sqrt(g).
theorem root_second_coefficient (g : Int) :
  -(4*g-1)^2+2*(12*g-1)*(4*g-1)-(5*g-2)*(6*g+5) =
  50*g^2-37*g+11 := by grind

theorem ratio_third_coefficient (g : Int) :
  3*(50*g^2-37*g+11)-4*(4*g-1)^2 = 86*g^2-79*g+29 := by grind

#print axioms rodrigues_degree_max
#print axioms rodrigues_series_ratio
#print axioms second_boundary_correction
#print axioms tip_second_coefficient
#print axioms root_second_coefficient
#print axioms ratio_third_coefficient
