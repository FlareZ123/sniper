import Lean

namespace ThreeMinimumQuartic51

def F (x : Int) : Int := x^4 - 10*x^2 + 9
def F16 (x : Int) : Int := x^4 - 40*x^2 + 144

theorem centered_binomial (a : Int) :
    F (2*a+5) = 16*(a+1)*(a+2)*(a+3)*(a+4) := by
  unfold F
  grind

theorem half_coordinate (x : Int) : F16 (2*x) = 16*F x := by
  unfold F16 F
  grind

theorem critical_11 (x K : Int) :
    F x + F (K-x) + K^4 - 10*K^2 + 32 =
      2*(x^2-K*x+K^2-5)^2 := by
  unfold F
  grind

theorem critical_31 (x K : Int) :
    169*(3*F x - F (3*x-K)) -
      (-7*K^4 + 36*K^3*x + 490*K^2 - 3120*K*x + 4992) =
      -6*(13*x^2-7*K*x+K^2-5)*(27*K^2-143*K*x+169*x^2-65) := by
  unfold F
  grind

theorem critical_21 (x K : Int) :
    49*(32*F x + F16 (K-3*x) - F16 (x-K)) -
      16*(-4*K^4+9*K^3*x+220*K^2-420*K*x-1918) =
      8*(7*x^2-4*K*x+K^2-20)*(8*K^2-35*K*x+98*x^2-280) := by
  unfold F F16
  grind

theorem discriminant_31 (x K : Int) :
    (26*x-7*K)^2 = 52*(13*x^2-7*K*x+K^2-5)+260-3*K^2 := by grind

theorem discriminant_21 (x K : Int) :
    (14*x-4*K)^2 = 28*(7*x^2-4*K*x+K^2-20)+560-12*K^2 := by grind

theorem slope_31 (K : Int) : 36*K^3-3120*K = 12*K*(3*K^2-260) := by grind
theorem slope_21 (K : Int) : 9*K^3-420*K = 3*K*(3*K^2-140) := by grind

theorem nonzero_cubic (z d : Int) : F z - F (z+d) =
    -4*d*z^3 - 6*d^2*z^2 + (20*d-4*d^3)*z + 10*d^2-d^4 := by
  unfold F
  grind

theorem sum_squares_31 (x K : Int) :
    x^2+(3*x-K)^2+(K-4*x)^2-10 = 2*(13*x^2-7*K*x+K^2-5) := by grind

theorem sum_squares_21_scaled (x K : Int) :
    4*x^2+(K-3*x)^2+(x-K)^2-40 = 2*(7*x^2-4*K*x+K^2-20) := by grind

#print axioms centered_binomial
#print axioms half_coordinate
#print axioms critical_11
#print axioms critical_31
#print axioms critical_21
#print axioms discriminant_31
#print axioms discriminant_21
#print axioms slope_31
#print axioms slope_21
#print axioms nonzero_cubic
#print axioms sum_squares_31
#print axioms sum_squares_21_scaled

end ThreeMinimumQuartic51
