import Lean

/-! Rational core of the sharp coefficient radius. No analytic or
permutation theorem is claimed formalized here. -/
namespace EulerianSharp141

def v : Rat := 4/5
def M : Rat := 64/25
def k : Rat := 5/8
def L (r : Rat) : Rat := 2*(r/(1-r)^2+2*r/(1-r))

theorem endpoint_threshold : M*k^2 = 1 := by decide +kernel
theorem compensation_coefficient : 2*(k^2-k^3) = 75/256 := by decide +kernel
theorem compensation_from_mass (E B H w : Rat)
    (hE : E <= 64/25) (hB : w <= B)
    (hH : H >= 2*(1-(25/64)*(E-B)-(125/512)*B)) :
    H >= (75/256)*w := by grind

theorem compensation_from_small_tail (B C H w : Rat)
    (hw : w <= 1) (hB : B < w) (hC : C > -2)
    (hH : H >= 2*(1+C/4-(125/512)*B)) :
    H >= (75/256)*w := by grind

theorem endpoint_upper (E B H : Rat)
    (hE : E <= 64/25) (hB : B >= 0)
    (hH : H <= 2*(1+(25/64)*(E-B)+(125/512)*B)) : H <= 4 := by grind

theorem central_margin : M/5 < (4/5 : Rat) := by decide +kernel
theorem discrete_increment_lower : (1 : Rat)-M*(7/25) > 7/25 := by decide +kernel
theorem discrete_increment_upper : (1 : Rat)+M*(7/25) < 43/25 := by decide +kernel
theorem high_increment_bound : M*(25/256 : Rat) = 1/4 := by decide +kernel

theorem two_mode_tail_ratio : 2*(3/4 : Rat)^128 < 1/2 := by decide +kernel
theorem two_mode_tail_mass : (1/10000 : Rat)/(1-1/10000) < 1/2 := by decide +kernel
theorem tail_comparison : 48*(15/16 : Rat)^128 < 75/256 := by decide +kernel
theorem geometric_weight : (2 : Rat)/(1-1/2)+(1/2)/(1-1/2)^2 = 6 := by decide +kernel

theorem small_mode_other_pair : (7/25 : Rat)-4*(2/10000+L (1/10000)) > 0 := by decide +kernel
theorem medium_mode_margin : (7/25 : Rat) - (43/25)*(2/50+L (1/100)) - (57/25)/100 > 0 := by decide +kernel
theorem large_mode_margin : (3/4 : Rat) - (5/4)*(2/7) - (43/25)*L (1/50) - (57/25)/50^3 > 0 := by decide +kernel

theorem obstruction_parameter (X a : Rat) (h : a*(X-1)=4*X-1) : 4*X-a*X+a-1=0 := by grind

#print axioms compensation_from_mass
#print axioms compensation_from_small_tail
#print axioms endpoint_upper
#print axioms tail_comparison
#print axioms obstruction_parameter
end EulerianSharp141
