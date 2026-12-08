import Std
import Lean

namespace MedialCapContraction80

def cutoff : Rat := 8001/2000
def cap : Rat := 309/625
def deficit : Rat := 1/125
def moment : Rat := 1/12-deficit

theorem exact_cap : cutoff*cap*(1-cap) < 1 := by decide +kernel

theorem exact_shape : cutoff*(1-cap) < 2+360*deficit^2 := by decide +kernel

theorem exact_moment : moment = 113/1500 := by decide +kernel

theorem exact_gap : (1-2/cutoff)^2 < 6*moment-1/4+(64*moment-4)/cutoff^2 := by decide +kernel

theorem exact_monotonic_numerator : 0 < 64*moment-4 := by decide +kernel

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  . exact Rat.pow_nonneg hx
  . have hh : 0 <= -x := by grind
    have hs : 0 <= (-x)^2 := Rat.pow_nonneg hh
    grind

-- The function h(1-h) increases on the admissible half interval.
theorem half_interval_product (x y : Rat) (hx : 0 <= x) (hxy : x <= y) (hy : y <= 1/2) :
  x*(1-x) <= y*(1-y) := by
  have ha : 0 <= y-x := by grind
  have hb : 0 <= 1-x-y := by grind
  have hh := Rat.mul_nonneg ha hb
  grind

-- Conditional overlap upper and Cauchy lower, after clearing denominators.
theorem conditional_capacity (d N L t : Rat) (hd : 0 < d)
    (h : L*d^2 <= (1-t)*d^2 + d*N) : (L-(1-t))*d <= N := by
  have hh : d*((L-(1-t))*d) <= d*N := by grind
  exact Rat.le_of_mul_le_mul_left hh hd

-- A threshold t with tk <= 1 bounds the factorial moment by the excess support.
theorem threshold_factorial (t k : Rat) (ht : 0 <= t) (hk : 1 <= k)
    (h : t*k <= 1) : t*(k*(k-1)) <= k-1 := by
  have h1 : 0 <= k-1 := by grind
  have h2 : 0 <= 1-t*k := by grind
  have hh := Rat.mul_nonneg h1 h2
  grind

-- Exact quartic supporting line used in the integrated coverage inequality.
theorem quartic_identity (x : Rat) : x^4-32*x+48 = (x-2)^2*(x^2+4*x+12) := by grind

theorem quartic_lower (x : Rat) (hx : 0 <= x) : 32*x-48 <= x^4 := by
  have ha : 0 <= x^2+4*x+12 := by
    have hs := sq_nonneg x
    grind
  have hh := Rat.mul_nonneg (sq_nonneg (x-2)) ha
  have hi := quartic_identity x
  grind

-- Squared residual underlying the exact projection onto 1 and t^2-1/12.
theorem centered_square (f m a t : Rat) :
    (f-2*m-360*(a-m/12)*(t^2-1/12))^2 =
    f^2-4*m*f-720*(a-m/12)*(t^2-1/12)*f+
    4*m^2+1440*m*(a-m/12)*(t^2-1/12)+
    360^2*(a-m/12)^2*(t^2-1/12)^2 := by grind

-- Moment of the centered polynomial over [0,1/2].
theorem centered_integrals :
    (1/2:Rat)^3/3-(1/12)*(1/2)=0 ∧
    (1/2:Rat)^5/5-(1/6)*(1/2)^3/3+(1/12)^2*(1/2)=1/360 := by decide +kernel

#print axioms exact_cap
#print axioms exact_shape
#print axioms exact_moment
#print axioms exact_gap
#print axioms exact_monotonic_numerator
#print axioms half_interval_product
#print axioms conditional_capacity
#print axioms threshold_factorial
#print axioms quartic_identity
#print axioms quartic_lower
#print axioms centered_square
#print axioms centered_integrals
end MedialCapContraction80
