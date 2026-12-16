import Std

namespace FixedEdgeReliability1

/-- Exact rational two-point expectation, with the success value first. -/
def bern (p x y : Rat) : Rat := p*x + (1-p)*y

def moment (p : Rat) (k : Nat) : Rat := bern p ((1-p)^k) ((-p)^k)

/-- The actual centered Bernoulli variable, not an arbitrary variance proxy. -/
theorem centered_first (p : Rat) : moment p 1 = 0 := by
  unfold moment bern
  grind

theorem centered_second (p : Rat) : moment p 2 = p*(1-p) := by
  unfold moment bern
  grind

theorem centered_third (p : Rat) : moment p 3 = p*(1-p)*(1-2*p) := by
  unfold moment bern
  grind

theorem centered_fourth (p : Rat) : moment p 4 = p*(1-p)*(1-3*p*(1-p)) := by
  unfold moment bern
  grind

/-- Conditional fourth-moment formula for any two-point centered variable. -/
theorem fourth_expansion (p a b rho : Rat) :
    bern p ((a+rho*b*(1-p))^4) ((a-rho*b*p)^4) =
      a^4 + 6*rho^2*a^2*b^2*moment p 2 +
      4*rho^3*a*b^3*moment p 3 + rho^4*b^4*moment p 4 := by
  unfold moment bern
  grind

private theorem sq_nonneg (a : Rat) : 0 ≤ a^2 := by
  rcases Rat.le_total (a := 0) (b := a) with h | h
  · have hh := Rat.mul_nonneg h h
    grind
  · have hn := Rat.neg_le_neg h
    have hh := Rat.mul_nonneg (a := -a) (b := -a) (by grind) (by grind)
    grind

/-- The arithmetic inequality used to bound the skew (third moment) term. -/
theorem skew_bound (a b : Rat) : 2*a*b^3 ≤ a^2*b^2+b^4 := by
  have h := sq_nonneg (a*b-b^2)
  grind

theorem skew_lower (a b : Rat) : -(2*a*b^3) ≤ a^2*b^2+b^4 := by
  have h := sq_nonneg (a*b+b^2)
  grind

/-- General fourth-moment majorization with explicit absolute third-moment
    bound.  Coefficient hypotheses are exactly the sufficient conditions
    for a one-coordinate 2-to-4 noise contraction with variance one. -/
theorem one_coordinate_contraction
    (a b rho m3 m4 B : Rat)
    (hrho : 0 ≤ rho) (hB : 0 ≤ B)
    (h3lo : -B ≤ m3) (h3hi : m3 ≤ B)
    (hc1 : 6*rho^2+2*rho^3*B ≤ 2)
    (hc2 : rho^4*m4+2*rho^3*B ≤ 1) :
    a^4+6*rho^2*a^2*b^2+4*rho^3*a*b^3*m3+rho^4*b^4*m4 ≤
      (a^2+b^2)^2 := by
  have hab : 0 ≤ a^2*b^2 := Rat.mul_nonneg (sq_nonneg a) (sq_nonneg b)
  have hb4 : 0 ≤ b^4 := by have h := sq_nonneg (b^2); grind
  have hr3 : 0 ≤ rho^3 := Rat.pow_nonneg hrho
  have hscale : 0 ≤ 2*rho^3 := by
    exact Rat.mul_nonneg (by decide) hr3
  have hsum : 0 ≤ a^2*b^2+b^4 := Rat.add_nonneg hab hb4
  have hskew : (2*a*b^3)*m3 ≤ B*(a^2*b^2+b^4) := by
    rcases Rat.le_total (a := 0) (b := 2*a*b^3) with h | h
    · have h1 := Rat.mul_le_mul_of_nonneg_left h3hi h
      have h2 := Rat.mul_le_mul_of_nonneg_right (skew_bound a b) hB
      grind
    · have hn : 0 ≤ -(2*a*b^3) := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left h3lo hn
      have h2 := Rat.mul_le_mul_of_nonneg_right (skew_lower a b) hB
      grind
  have hsk := Rat.mul_le_mul_of_nonneg_left hskew hscale
  have hlin1 := Rat.mul_le_mul_of_nonneg_right hc1 hab
  have hlin2 := Rat.mul_le_mul_of_nonneg_right hc2 hb4
  grind

#print axioms centered_first
#print axioms centered_second
#print axioms centered_third
#print axioms centered_fourth
#print axioms fourth_expansion
#print axioms skew_bound
#print axioms skew_lower
#print axioms one_coordinate_contraction
end FixedEdgeReliability1
