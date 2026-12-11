import Std
namespace HighMassSmallForeign67
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem l1_left (x : Int) :
  2*(7+x)^3-9*(7+x)^2-18*(7+x)-12 =
  2*x^3+33*x^2+150*x+107 := by grind

theorem l1_right (x : Int) :
  (7+x)^3-3*(7+x)^2-12*(7+x)-6 =
  x^3+18*x^2+93*x+106 := by grind

theorem l2_zero (x : Int) :
  (7+x)^4-4*(7+x)^3-12*(7+x)^2-15*(7+x)-3 =
  x^4+24*x^3+198*x^2+601*x+333 := by grind

theorem l2_positive (q : Int) (hq : 7<=q) :
  3*q^4>16*q*q+72 := by
  have h : 0<= (q-7)*(q-7) := Int.mul_nonneg (by omega) (by omega)
  have h1 : 0<= (q-7)*q := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0<= q*q*(q*q-49) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by grind)
  grind

theorem a_bound (N a w : Int) (hN : 3<=N) (ha : 2<=a) (hw : w<=21)
    (h : N*a*(a-1)<=w) : a<=3 := by
  by_cases h4 : 4<=a
  · have h1 : 0 <= (a-4)*(a+3) := Int.mul_nonneg (by omega) (by omega)
    have h2 : 0 <= (N-3)*(a*(a-1)) := Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) (by omega))
    grind
  · omega

theorem f2 (w : Int) : 3*2*2-(4*w+2)*2-1=7-8*w := by grind
theorem f3 (w : Int) : 3*3*3-(4*w+2)*3-1=20-12*w := by grind

#print axioms l1_left
#print axioms l1_right
#print axioms l2_zero
#print axioms l2_positive
#print axioms a_bound
#print axioms f2
#print axioms f3
end HighMassSmallForeign67
