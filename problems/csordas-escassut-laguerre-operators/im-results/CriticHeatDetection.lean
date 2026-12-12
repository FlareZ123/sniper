import Std

set_option maxHeartbeats 3000000

namespace CriticHeat

-- Numerator of the imaginary logarithmic derivative of a conjugate pair.
theorem pair_imag_numerator (d y v : Int) :
    -(y-v)*(d*d+(y+v)*(y+v))-(y+v)*(d*d+(y-v)*(y-v)) =
      -2*y*(d*d+y*y-v*v) := by grind

-- Numerator of the real-axis derivative of the logarithmic derivative.
theorem pair_real_curvature (d v : Int) :
    (d*d+v*v) - 2*d*d = v*v-d*d := by grind

-- The exact centering numerator identity, before positive denominators.
theorem centered_modulus (d x y : Int) :
    (d+x)*(d+x)+y*y - (d*d+1) - 2*d*x = x*x+y*y-1 := by grind

-- Second coefficient of the reversed heat splitting has negative square sum.
theorem reverse_heat_obstruction (m : Int) (hm : 2 <= m) :
    -2*m*(m-1) < 0 := by
  have h : 0 < m := by omega
  have h' : 0 < m-1 := by omega
  exact Int.mul_neg_of_neg_of_pos (Int.mul_neg_of_neg_of_pos (by decide : (-2 : Int) < 0) h) h'

#print axioms pair_imag_numerator
#print axioms pair_real_curvature
#print axioms centered_modulus
#print axioms reverse_heat_obstruction

end CriticHeat
