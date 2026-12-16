import Std
namespace OuterSingleton69

theorem coarse_cubic (w t s : Int) :
  (s-t)*((w*w+3*w+1)*t*t+(4*w+7)*t*s+6*s*s) =
  -(w*w+3*w+1)*t^3+(w*w-w-6)*t^2*s+(4*w+1)*t*s^2+6*s^3 := by
  grind

theorem coarse_lift (w t s : Int) :
  (t+s)*(t+2*s)*(t+3*s)+2*t*(t+s)*(t+(w-2)*s)+2*t*(t+s)*(t+(w-3)*s)+(w*w-5*w-6)*t*t*s =
  5*t^3+(w*w-w-6)*t^2*s+(4*w+1)*t*s^2+6*s^3 := by
  grind

theorem partial_margin (x : Int) (hx : 0 ≤ x) :
  0 < (x+6)^4+5*(x+6)^3-31*(x+6)^2-35*(x+6)-12 := by
  have h : (x+6)^4+5*(x+6)^3-31*(x+6)^2-35*(x+6)-12 = x^4+29*x^3+275*x^2+997*x+1038 := by grind
  rw [h]
  have h4 : 0 ≤ x^4 := Int.pow_nonneg hx
  have h3 : 0 ≤ x^3 := Int.pow_nonneg hx
  have h2 : 0 ≤ x^2 := Int.pow_nonneg hx
  omega

theorem full_margin (x : Int) (hx : 0 ≤ x) :
  0 < (x+4)^4-2*(x+4)^3-(x+4)^2-8*(x+4)+16 := by
  have h : (x+4)^4-2*(x+4)^3-(x+4)^2-8*(x+4)+16 = x^4+14*x^3+71*x^2+144*x+96 := by grind
  rw [h]
  have h4 : 0 ≤ x^4 := Int.pow_nonneg hx
  have h3 : 0 ≤ x^3 := Int.pow_nonneg hx
  have h2 : 0 ≤ x^2 := Int.pow_nonneg hx
  omega

theorem cubic_factor (L B D E b c w t s : Int)
    (hB : B = w*L+b) (hD : D = w*b+c) (hE : E = w*c) :
    L*t^3+B*t^2*s+D*t*s^2+E*s^3 =
    (t+w*s)*((L-b+c)*t^2+(b-2*c)*t*(t+s)+c*(t+s)^2) := by
  rw [hB,hD,hE]
  grind

end OuterSingleton69
#print axioms OuterSingleton69.coarse_cubic
#print axioms OuterSingleton69.coarse_lift
#print axioms OuterSingleton69.partial_margin
#print axioms OuterSingleton69.full_margin
#print axioms OuterSingleton69.cubic_factor
