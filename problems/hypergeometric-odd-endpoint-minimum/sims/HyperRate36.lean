import Std

/-! Supporting exact rational identities for the first-order minimum-rate proof.
    The beta integral, hyperbolic limit and localization are analytic. -/
namespace HyperRate36
set_option maxHeartbeats 1000000

theorem product_y3 (a : Rat) :
  -a*(a-2)*(a-4)/48 + a^3*(a-2)/(-16) +
  (-a/2)*(-a^2/6+a^4/24) - 4*a^2/45+a^4/36-a^6/720 =
  -a*(a-2)*(a-1)*(a+1)*(a+5)*(a+12)/720 := by grind

theorem rate_constant (a v : Rat) :
  -3*(-v^2*a*(a-1)*(a-2)/6 +
      2*v*a*(a-2)*(a-1)*(a+1)*(a+5)*(a+12)/720)/16 =
  v*a*(a-1)*(2-a)*((a+1)*(a+5)*(a+12)/1920-v/32) := by grind

theorem scale_opt (b d t s : Rat) (_hd : 0 < d) (ht : 0 < t)
    (hb : b = d*s^2) : d*t+b/t-2*d*s = d*(t-s)^2/t := by grind

theorem deficit_cubic (n : Rat) (hn : 0 < n) :
    n*(n^2-1)/3/n^3 = (1-1/n^2)/3 := by
  have hn2 : 0 < n*n := Rat.mul_pos hn hn
  have hn3 : 0 < n*n*n := Rat.mul_pos hn2 hn
  have h2 : n^2 ≠ 0 := by grind
  have h3 : n^3 ≠ 0 := by grind
  grind

#print axioms product_y3
#print axioms rate_constant
#print axioms scale_opt
#print axioms deficit_cubic
end HyperRate36
