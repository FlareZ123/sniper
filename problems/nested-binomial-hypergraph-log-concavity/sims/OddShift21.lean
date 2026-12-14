import Std
import Lean

namespace OddShift21

theorem h1_h2_identity (X Y W : Int) :
    (2*Y - 2*W*X + W*(W-1)) - (X-W)^2 = 2*Y-X^2-W := by grind

theorem ratio_monotonicity_identity (t d : Int) :
    ((t+1)*(t+2)+2*d)*(d+1)-2*(t+d+1)^2 =
      t*((t-1)*d-(t+1)) := by grind

theorem ratio_monotonicity_sign (t d : Int) (ht : t >= 3) (hd : d >= 2) :
    t*((t-1)*d-(t+1)) >= 0 := by
  have hh : (t-1)*(d-2) >= 0 := Int.mul_nonneg (by omega) (by omega)
  have he : (t-1)*d-(t+1) = (t-1)*(d-2)+(t-3) := by grind
  have hp : (t-1)*d-(t+1) >= 0 := by omega
  exact Int.mul_nonneg (by omega) hp

theorem base_ratio_identity (M : Int) :
    M*(M+1)-M^2=M := by grind

theorem ratio_to_strict_gap (M X Y W : Int)
    (hM : M > 0) (hX : X >= M) (hW : X > W)
    (hR : 2*Y*M >= (M+1)*X^2) :
    2*Y-X^2-W > 0 := by
  have hpos : X*(X-M) >= 0 := Int.mul_nonneg (by omega) (by omega)
  have hA : X^2 >= M*X := by grind
  have hB : M*(X-W) > 0 := Int.mul_pos hM (by omega)
  have hC : M*(2*Y-X^2-W) >= X^2-M*W := by grind
  have hD : X^2-M*W >= M*(X-W) := by grind
  have hE : M*(2*Y-X^2-W) > 0 := by omega
  by_cases hgoal : 2*Y-X^2-W > 0
  · exact hgoal
  · have hneg2 : 2*Y-X^2-W <= 0 := by omega
    have hF : M*(2*Y-X^2-W) <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hneg2
    omega

theorem two_square_identity (a b : Int) :
    (a+b)^2-2*a*b=a^2+b^2 := by grind

#print axioms h1_h2_identity
#print axioms ratio_monotonicity_identity
#print axioms ratio_monotonicity_sign
#print axioms base_ratio_identity
#print axioms ratio_to_strict_gap
#print axioms two_square_identity

end OddShift21
