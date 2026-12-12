import Std

namespace TernaryCutoff60

-- Use f(m) = 1 + m^2/4 + m/2; its integer ceiling is F(m).
def f (m : Rat) : Rat := 1 + m*m/4 + m/2

-- A full nonorigin triple with no origin term loses only two virtual terms.
theorem triple_no_origin (m : Rat) :
    3 + (m-2)*(m-2)/4 + 3*(m-2)/2 = f m := by
  unfold f
  grind

-- A triple with one origin term receives two points of baseline credit.
-- U is the exact integer threshold, bounded by f(m)+1/4.
theorem triple_baseline (m M U : Rat)
    (hu : U <= f m+1/4) (hd : m+1 <= 4*(M-U)) :
    3*U <= 2*M + 3 + (m-3)*(m-3)/4 + 3*(m-3)/2 := by
  unfold f at hu
  grind

-- Order 9 lift: a <= 4 and effective loss <= 2.
theorem triple_lift_nine (m : Rat) (hm : 10000 <= m) :
    4*f m < 36 + (m-6)*(m-6) + 18*(m-6) := by
  unfold f
  grind

-- Higher lifts N <= sqrt(M): total loss at most N/2.
theorem triple_lift_higher (m N : Rat) (hN : 27 <= N)
    (hm : 7*N/5 <= m) :
    4*f m < 4*N+(m-N/2)*(m-N/2)+2*N*(m-N/2) := by
  have h1 := Rat.mul_nonneg (show 0 <= N-2 by grind) (show 0 <= m-7*N/5 by grind)
  have h2 := Rat.mul_nonneg (show 0 <= N by grind) (show 0 <= N-27 by grind)
  unfold f
  grind

-- For all intermediate subgroup sizes j in [3,N/3],
-- N/j + j - 3 <= N/3 (denominator-cleared form).
theorem inner_period_bound (N j : Rat) (hj : 3 <= j) (hN : 3*j <= N) :
    3*N+3*j*j-9*j <= N*j := by
  have h := Rat.mul_nonneg (show 0 <= j-3 by grind) (show 0 <= N-3*j by grind)
  grind

-- Large lifted subgroup, small index q: upper bounds on a+b+q.
theorem large_lift_small_index (m b q a : Rat) (hm : 10000 <= m)
    (hb : b <= 2*m/5) (hq : q <= m/100)
    (ha : a+1 < 7*(m+2)/12) : a+b+q < m+1 := by
  grind

-- Large lifted subgroup, large index q.
theorem large_lift_large_index (m b q a : Rat) (hm : 10000 <= m)
    (hb : b <= 2*m/5) (hq : q <= 3*m/7)
    (ha : a+1 < (m+2)/10) : a+b+q < m+1 := by
  grind

-- m >= 10000 makes the real threshold plus 1/4 <= .251 m^2.
theorem threshold_bound (m : Rat) (hm : 10000 <= m) :
    f m + 1/4 < 251*m*m/1000 := by
  have h := Rat.mul_nonneg (show 0 <= m by grind) (show 0 <= m-10000 by grind)
  unfold f
  grind

-- a <= 2 sqrt(X), X <= 5m/7: a < m/50.
theorem origin_bound_square (m a : Rat) (hm : 10000 <= m)
    (_ha : 0 <= a) (hs : a*a <= 20*m/7) : a < m/50 := by
  by_cases hh : a < m/50
  · exact hh
  · have h := Rat.mul_nonneg (show 0 <= a-m/50 by grind) (show 0 <= a+m/50 by grind)
    have h2 := Rat.mul_nonneg (show 0 <= m by grind) (show 0 <= m-10000 by grind)
    grind

-- Three coefficients paying for full lifts. These check the margins,
-- not any group-theoretic or analytic premise.
theorem payment_double : (251/1000 : Rat) < (3/8)*(9/10)*(9/10) := by grind
theorem payment_middle : (251/1000 : Rat) < (27/40)*(97/150)*(97/150) := by grind
theorem payment_large : (251/1000 : Rat) < (299/400)*(29/50)*(29/50) := by grind

-- N > m/6, m>=10000: N/(N/3+1) >= 299/100.
theorem capacity_ratio (N m : Rat) (hm : 10000 <= m) (hN : m/6 < N) :
    299*(N/3+1) < 100*N := by grind

-- When retained mass c >= 4m/5 and C <= m/10,
-- the continuous tail integration gives (c-C)^3/(12 C^2).
-- This is the scalar comparison to m^3/(36 C^2).
theorem cubic_mass (m c C : Rat) (hm : 0 <= m)
    (hc : 4*m/5 <= c) (hC : C <= m/10) :
    m*m*m <= 3*(c-C)*(c-C)*(c-C) := by
  have h1 : 7*m/10 <= c-C := by grind
  have h2 : 0 <= c-C := by grind
  have h3 := Rat.mul_nonneg (show 0 <= c-C-7*m/10 by grind)
    (show 0 <= c-C+7*m/10 by grind)
  have h4 := Rat.mul_nonneg (show 0 <= m by grind)
    (show 0 <= (c-C)*(c-C)-(7*m/10)*(7*m/10) by grind)
  have h5 := Rat.mul_nonneg (show 0 <= c-C-7*m/10 by grind)
    (show 0 <= (c-C)*(c-C) by exact Rat.mul_nonneg h2 h2)
  have h6 := Rat.mul_nonneg hm (Rat.mul_nonneg hm hm)
  grind

-- The exact final constant in the character cost.
theorem character_cost_constant (m r C : Rat) (hm : 0 <= m)
    (hC : C*r <= 8*m) (hc : 0 <= C*r) :
    9*C*C*r*r <= 576*m*m := by
  have h := Rat.mul_nonneg (show 0 <= 8*m-C*r by grind) (show 0 <= 8*m+C*r by grind)
  grind

#print axioms triple_no_origin
#print axioms triple_baseline
#print axioms triple_lift_nine
#print axioms triple_lift_higher
#print axioms inner_period_bound
#print axioms large_lift_small_index
#print axioms large_lift_large_index
#print axioms threshold_bound
#print axioms origin_bound_square
#print axioms payment_double
#print axioms payment_middle
#print axioms payment_large
#print axioms capacity_ratio
#print axioms cubic_mass
#print axioms character_cost_constant

end TernaryCutoff60
