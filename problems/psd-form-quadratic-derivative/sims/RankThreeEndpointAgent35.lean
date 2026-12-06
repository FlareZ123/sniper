import Std

/-! Rational scalar core for the rank-three strict SOS endpoint.
The real frame construction, existence of the algebraic parameter,
finite orbit averaging and covering lemma are proved in the manuscript. -/
namespace RankThreeEndpointAgent35

-- The smaller root of 5 q^2 - 43 q + 8 is in (19/100, 1/5).
theorem parameter_bracket :
    0 < (5:Rat)*(19/100)^2-43*(19/100)+8 ∧
    (5:Rat)*(1/5)^2-43*(1/5)+8 < 0 := by grind

theorem parameter_cleared (q : Rat) (h : 5*q^2-43*q+8=0) :
    (28-5*q)*(1-q)=10*(2+q) := by grind

-- Trace of the ternary cubic tensor in its orthonormal support.
theorem cubic_trace (d : Rat) :
    (d-1)/2-1/6+(5/3-d/2)=1 := by grind

-- At the two active atoms, a = 1/(2d).
theorem active_u (d a : Rat) (ha : d*a=1/2) :
    ((d-1)/2)*a-(1-a)/6=1/12-a/3 := by grind

theorem active_e (x y : Rat) : 2*(-1/6)*x*y=-(x*y)/3 := by grind

-- Sum of squared entries of an idempotent's column after deleting
-- the two active entries d and d-1.
theorem passive_column_budget (d : Rat) :
    d-d^2-(d-1)^2=(1-d)*(2*d-1) := by grind

theorem passive_norm_cleared (d : Rat) :
    16-2*d+4*(1-d)=12*(5/3-d/2) := by grind

-- Fourth derivative product-rule contraction, with isotropic mass 16.
theorem fourth_square_contraction (t M : Rat) :
    216*(16*t^2/144-2*t^2/36+M/9)=12*t^2+24*M := by grind

theorem quadratic_trace (d a : Rat) :
    (-36*((d-1)/2)+12+24*a)+(6+24*(1-a))=36*(5/3-d/2) := by grind

-- Positive-sign vector: its four remaining first-group entries
-- have squared weight (3/2)^2 times the common rescaled entry.
theorem positive_norm_cleared (q : Rat) :
    2*(1-q)+(4*(3/2)^2)*(q/6)*2=2+q := by grind

theorem positive_external_cleared (q : Rat) :
    2*(15-q)-(2+q)-2*q=28-5*q := by grind

-- At x = alpha*pi e_i + beta*pi e_j, the active-pair cubic bracket
-- simplifies using E^2=(2d-1)/2, E F=p, and 3c w_j^2=dj/4+F^2/2.
theorem two_atom_bracket (d dj alpha beta E F p C : Rat)
    (hE : E^2=(2*d-1)/2) (hEF : E*F=p) (hC : C=dj/4+F^2/2) :
    ((d-1)/2)*alpha^2/2-(alpha*E+beta*F)^2/2+beta^2*C =
      (-d*alpha^2-4*p*alpha*beta+dj*beta^2)/4 := by grind

theorem two_atom_sum (d dj alpha beta p : Rat) :
    (-d*alpha^2-4*p*alpha*beta+dj*beta^2)/4+
      (-dj*beta^2-4*p*alpha*beta+d*alpha^2)/4 = -2*p*alpha*beta := by grind

theorem two_atom_nonzero (d dj alpha beta p : Rat)
    (ha : alpha ≠ 0) (hb : beta ≠ 0) (hp : p ≠ 0) :
    ¬ ((-d*alpha^2-4*p*alpha*beta+dj*beta^2)/4=0 ∧
      (-dj*beta^2-4*p*alpha*beta+d*alpha^2)/4=0) := by
  intro h
  have hz : -2*p*alpha*beta=0 := by
    rw [← two_atom_sum d dj alpha beta p, h.1, h.2]
    grind
  have hpa : p*alpha ≠ 0 := by
    intro h0
    rcases Rat.mul_eq_zero.mp h0 with h1 | h1
    · exact hp h1
    · exact ha h1
  have hh : (p*alpha)*beta=0 := by grind
  rcases Rat.mul_eq_zero.mp hh with h0 | h0
  · exact hpa h0
  · exact hb h0

-- Balance the two equal block traces, then the global line trace.
theorem mixing_balance (x y AB BA GA GB GP : Rat)
    (hx : x*AB=BA-GB) (hy : y*GP=-(x*GA+2*GB)) :
    -x*AB+BA-GB=0 ∧ x*GA+2*GB+y*GP=0 := by grind

end RankThreeEndpointAgent35
#print axioms RankThreeEndpointAgent35.parameter_bracket
#print axioms RankThreeEndpointAgent35.parameter_cleared
#print axioms RankThreeEndpointAgent35.cubic_trace
#print axioms RankThreeEndpointAgent35.active_u
#print axioms RankThreeEndpointAgent35.active_e
#print axioms RankThreeEndpointAgent35.passive_column_budget
#print axioms RankThreeEndpointAgent35.passive_norm_cleared
#print axioms RankThreeEndpointAgent35.fourth_square_contraction
#print axioms RankThreeEndpointAgent35.quadratic_trace
#print axioms RankThreeEndpointAgent35.positive_norm_cleared
#print axioms RankThreeEndpointAgent35.positive_external_cleared
#print axioms RankThreeEndpointAgent35.two_atom_bracket
#print axioms RankThreeEndpointAgent35.two_atom_sum
#print axioms RankThreeEndpointAgent35.two_atom_nonzero
#print axioms RankThreeEndpointAgent35.mixing_balance
