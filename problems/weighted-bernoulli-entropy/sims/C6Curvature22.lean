import Std.Tactic
set_option maxHeartbeats 0
namespace C6Curvature22
theorem product_second (a b a1 b1 a2 b2 : Rat) :
    (a1*b+a*b1)^2 - (a*b)*(a2*b+2*a1*b1+a*b2) =
      b^2*(a1^2-a*a2)+a^2*(b1^2-b*b2) := by grind
theorem diagonal_difference (x y v : Rat) :
    2*v-x^2-y^2 = 2*(v-x*y)-(x-y)^2 := by grind
theorem diagonal_upper (x y v : Rat) :
    2*v-x^2-y^2 <= 2*(v-x*y) := by
  have hh : 0 <= (x-y)*(x-y) := by
    rcases (Rat.le_total : 0 <= x-y ∨ x-y <= 0) with h|h
    · exact Rat.mul_nonneg h h
    · have hneg : 0 <= -(x-y) := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  grind
theorem char_increment (x y : Rat) (h : x*x+y*y=1) :
    (x-1)^2+y^2=2*(1-x) := by grind
theorem scale1 (x p n : Rat) (h : x=n*p) :
    x*(4*x^2+4*x)=n*(4*x^2+4*x)*p := by grind
theorem scale2 (x p n : Rat) (h : x=n*p) :
    x^2*(8*x^2+16*x+4)=n*(8*x^3+16*x^2+4*x)*p := by grind
theorem bound8 : (2*(48:Rat)^2*128 + 2*48*(4*8^3+4*8^2)) = 811008 := by decide +kernel
end C6Curvature22
