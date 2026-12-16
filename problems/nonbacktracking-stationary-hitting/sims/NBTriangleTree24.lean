import Lean

/- Exact rational algebra for the triangle-capped-tree distance and
   subdivision transfer. The tree and entropy arguments are analytic. -/
namespace NBTriangleTree24

private theorem sq_nonneg (a : Rat) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (show 0 <= -a by grind) (show 0 <= -a by grind)
    grind

/-- Edge-cut distance summand, with denominator m^2 omitted. -/
def f (m t : Rat) := 2*t*(m-t)
/-- Averaged summand at the two sides of one edge midpoint. -/
def g (m t : Rat) := (f m t + f m (t+1))/2

theorem g_diff (m t : Rat) : g m (t+1)-g m t = 2*(m-2*t-2) := by
  grind [g,f]

theorem g_monotone (m s t : Rat) (hst : s <= t) (ht : 2*t+1 <= m) :
    g m s <= g m t := by
  have h := Rat.mul_nonneg (show 0 <= t-s by grind) (show 0 <= m-s-t-1 by grind)
  grind [g,f]

theorem g_strict (m s t : Rat) (hst : s < t) (ht : 2*t+2 <= m) :
    g m s < g m t := by
  have h := Rat.mul_pos (show 0 < t-s by grind) (show 0 < m-s-t-1 by grind)
  grind [g,f]

/-- A relocation moves mass across a gap between consecutive nested cuts.
    The loss on the shortened path dominates the two increases. -/
theorem transfer_two (m a b c : Rat) (hbc : b <= c) (hca : c <= a)
    (ha : 2*a+1 <= m) :
    -g m a + (g m c-g m b) + g m b <= 0 := by
  have h := g_monotone m c a hca ha
  grind

/-- Removing the triangle cap and replacing bridge vertices by the
    degree penalty yields a baseline 2k/3+1/3. -/
theorem baseline (k : Rat) : (5/6)*k-(k-2)/6 = (2/3)*k+1/3 := by grind

/-- Cap contribution, scaled by m^2; attachment and two other targets. -/
theorem cap_loss (m : Rat) :
    (3/2)*m^2-(2/3)*(m-9/2)^2-1/4 = (5/6)*m^2+6*m-55/4 := by grind

/-- Degree penalty is nonnegative, and is at least 1/12 at d>=4.
    This is the denominator-cleared form. -/
theorem degree_penalty (d : Rat) (hd : 4 <= d) :
    d/2 <= (d-2)*(d-3) := by
  have h := Rat.mul_nonneg (show 0 <= d-4 by grind) (show 0 <= d-3 by grind)
  grind

/-- Strong convexity of the terminal-arm sum for small arm mass. -/
theorem arm_diff (m t : Rat) (hm : 4 <= m) (ht : 4*t <= m) :
    m/2 <= f m (t+1)-f m t := by
  grind [f]

/-- Balanced averaging decreases the square sum. -/
theorem square_balance (a b : Rat) (h : a+2 <= b) :
    (a+1)^2+(b-1)^2 <= a^2+b^2 := by grind

/-- Variance absorbs an entropy loss once its coefficient is positive.
    All logarithmic estimates used to establish this coefficient are analytic. -/
theorem absorb_variance (V a b : Rat) (hV : 0 <= V) (hab : b <= a) :
    0 <= a*V-b*V := by
  have h := Rat.mul_nonneg (show 0 <= a-b by grind) hV
  grind

/-- Square-root optimization with positive k, denominator cleared. -/
theorem leading_minimum (k x : Rat) :
    (2/3)*k^2+(2/3)*x^2 >= (4/3)*k*x := by
  have h := sq_nonneg (k-x)
  grind

#print axioms g_diff
#print axioms g_monotone
#print axioms g_strict
#print axioms transfer_two
#print axioms baseline
#print axioms cap_loss
#print axioms degree_penalty
#print axioms arm_diff
#print axioms square_balance
#print axioms absorb_variance
#print axioms leading_minimum
end NBTriangleTree24
