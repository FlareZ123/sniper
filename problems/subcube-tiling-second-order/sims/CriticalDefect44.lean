import Std

/-! Rational arithmetic certificates accompanying the analytic triple-greedy
potential proof. These do not formalize probability, calculus or the Huber measure. -/
namespace CriticalDefect44
set_option maxHeartbeats 6000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem mixed_one_identity (m : Rat) :
    (2*m- (7/2)*m^2)*(2-m)+m^2*(2+m)/2 = 4*m*(m-1)^2 := by
  grind

theorem square_completion (p m : Rat) :
    (p-2*m)^2+(3/2)*m^2-(3/5)*(p-m)^2 = (2/5)*(p-(7/2)*m)^2 := by
  grind

theorem one_positive_sharp (p m : Rat) :
    (3/5)*(p-m)^2 <= (p-2*m)^2+(3/2)*m^2 := by
  have h := sq_nonneg (p-(7/2)*m)
  grind

theorem one_positive_coercivity (p m : Rat) :
    (p^2+m^2)/36+(p-m)^2/8 <= (p-2*m)^2+(1/2)*m^2 := by
  have h1 := sq_nonneg (p-2*m)
  have h2 := sq_nonneg (p-3*m)
  have h3 := sq_nonneg m
  grind

theorem two_positive_large_sharp (p m : Rat) (hp : 2 <= p) (hm : m <= 1) :
    1+(2/5)*(p-1)^2 <= (7/5)*(p-m)^2+2*p-p^2 := by
  have h : 0 <= (1-m)*(2*p-m-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem convex_coercivity (g q s : Rat)
    (h1 : q/36 <= g-s^2/8) (h2 : (3/5)*s^2 <= g) :
    q/1710 <= g-(59/100)*s^2 := by
  grind

theorem small_low (p m : Rat) (hp : 0 <= p) (hm : m <= p/8) :
    p^2+p^2/16 <= (141/100)*(p-m)^2 := by
  have h : 0 <= (p/8-m)*(15*p/8-m) := Rat.mul_nonneg (by grind) (by grind)
  have hs := sq_nonneg p
  grind

theorem small_high (p m : Rat) (hp : 0 <= p) (hm : 2*p <= m) :
    p^2+p^2/16 <= (141/100)*(p-m)^2 := by
  have h : 0 <= (m-2*p)*m := Rat.mul_nonneg (by grind) (by grind)
  have hs := sq_nonneg p
  grind

theorem small_middle (p : Rat) (hp : 0 <= p) (hP : p <= 1/32) :
    2*p^2 <= p/16 := by
  have h : 0 <= p*(1/32-p) := Rat.mul_nonneg hp (by grind)
  grind

theorem smoothing_small_budget :
    (1 : Rat)+1/(1/100000000000000000000)+1 <=
      1/(9216*(1/100000000000000000000)^2) := by grind

theorem smoothing_large_budget :
    4*(1/100000000000000000000 : Rat)*330031
      +6*(1/100000000000000000000 : Rat)*4096*1710
      +40*(1/10000000000 : Rat)*4160*1710 < 1/2 := by grind

theorem residual_budget : (1/1000000 : Rat)*330032 <= 1/2 := by grind

theorem sharp_witness :
    (13/2 : Rat)-(11/4 : Rat) = (3/5)*(5/2)^2 := by grind

#print axioms mixed_one_identity
#print axioms square_completion
#print axioms one_positive_sharp
#print axioms one_positive_coercivity
#print axioms two_positive_large_sharp
#print axioms convex_coercivity
#print axioms small_low
#print axioms small_high
#print axioms small_middle
#print axioms smoothing_small_budget
#print axioms smoothing_large_budget
#print axioms residual_budget
#print axioms sharp_witness
end CriticalDefect44
