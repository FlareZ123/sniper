import Std

namespace C6MixedAgent25

-- Elementary polynomial identities used in the analytic proof; not an entropy formalization.
theorem ternary_modulus_derivative_margin (t : Rat) :
    4 * (1 + 3*t*t)/4 - 3*t = 3*(t-1/2)*(t-1/2)+1/4 := by
  grind

theorem young_numerator (w l v : Rat) :
    w*w*l*l + 16*v*v - 8*w*l*v = (w*l-4*v)*(w*l-4*v) := by
  grind

theorem quotient_second_numerator (p p1 p2 n n1 n2 : Rat) :
    p*p*(2*n1*n1+2*n*n2) - 4*p*p1*n*n1 + (2*p1*p1-p*p2)*n*n
      = 2*(p*n1-p1*n)*(p*n1-p1*n)+2*p*p*n*n2-p*p2*n*n := by
  grind

theorem scaled_score_identity (k x p : Rat) :
    (k-x)*(k-x)-k*(1-p)*(1-p)-(x-k*p)*p
      = k*(k-1)-2*(x-p)*k+x*(x-p) := by
  grind

theorem even_tail_quadratic (n : Nat) (h : 1 ≤ n) :
    2*n*n ≤ (2*n)*(2*n-1) := by
  exact Nat.mul_le_mul_left (2*n) (by omega)

theorem ternary_tail_quadratic (n : Nat) (h : 2 ≤ n) :
    n*n ≤ 2*n*(n-1) := by
  calc
    n*n ≤ n*(2*(n-1)) := Nat.mul_le_mul_left n (by omega)
    _ = 2*n*(n-1) := by ac_rfl

theorem small_rate_constants :
    (5+1/15+27/4 : Rat)/16 = 709/960 ∧ (709/960 : Rat) < 49/64 := by grind

theorem small_rate_bounds :
    ((1 : Rat)+(1/16)^2/(2*(31/32)^2))*(16/15)*(4+4/16+(1/16)^2) < 5 ∧
    ((1 : Rat)+(1/16)^2/(2*(31/32)^2))*(16/15)*(2+1/16) < 9/4 := by grind

theorem remainder_constants :
    (8/3 : Rat)/4+8+28 < 40 ∧ 40*36 = 1440 ∧
    (1440 : Rat)*(128/9)=20480 ∧ 163840 < 600*600 := by grind

theorem poisson_stability_constants :
    6*44 < 17*17 ∧ (51 : Rat)/200+44/(200*200) < 1/2 := by grind

theorem high_rate_small_bias :
    ((16*5 + 2*3*5 : Rat)/2^64)/((1/8)*(1-5/2^64)) < 1/2 := by grind

theorem high_rate_near_fair :
    (40*512 : Rat)/2^32 + 10/2^16 + (16*25*720*8^6)/(512*2^32) < 1/2 := by grind

theorem cycle_constant : (6 : Nat)*4*6 = 144 := by grind

#print axioms ternary_modulus_derivative_margin
#print axioms young_numerator
#print axioms quotient_second_numerator
#print axioms scaled_score_identity
#print axioms even_tail_quadratic
#print axioms ternary_tail_quadratic
#print axioms small_rate_constants
#print axioms small_rate_bounds
#print axioms remainder_constants
#print axioms poisson_stability_constants
#print axioms high_rate_small_bias
#print axioms high_rate_near_fair
#print axioms cycle_constant

end C6MixedAgent25
