import Std

namespace CardonDiagonalReview81

-- The real finite-rank counterexample is an exact polynomial identity.
theorem quartic_probe (z x r : Rat) :
    ((z-x)^2+r^2)*((z+x)^2+r^2) =
      z^4+2*(r^2-x^2)*z^2+(x^2+r^2)^2 := by grind

-- Its surviving quadratic has arbitrarily large squared root height.
-- At r=1 choose x=1-e; the following is a cleared quantitative bound.
theorem finite_rank_probe (e M : Rat) (he : 0 < e) (he1 : e < 1)
    (hM : 0 < M) (h : 4*M*e < 1) :
    0 < 2*(1-(1-e)^2) ∧
    M*(2*(1-(1-e)^2)) < ((1-e)^2+1)^2 := by
  have hh : 0 < e*(2-e) := Rat.mul_pos he (by grind)
  have he2 : 0 < e^2 := Rat.pow_pos he
  have hMe2 : 0 < M*e^2 := Rat.mul_pos hM he2
  have hs : 0 <= (1-e)^2 := Rat.pow_nonneg (by grind)
  have hs4 : 0 <= ((1-e)^2)^2 := Rat.pow_nonneg hs
  grind

-- The quadratic coefficient inequality gives the sharp real degree-two bound:
-- if the input has nonreal pair u +/- iv, the output's squared height
-- is gamma0/gamma2*v^2 + (gamma0/gamma2-(gamma1/gamma2)^2)*u^2.
-- The inequality is written without division, with v^2 <= r^2.
theorem quadratic_sharp_bound (g0 g1 g2 u v r : Rat)
    (h0 : 0 < g0) (h2 : 0 < g2) (h : g0*g2 <= g1^2)
    (hv : v^2 <= r^2) :
    g0*g2*(u^2+v^2)-g1^2*u^2 <= g0*g2*r^2 := by
  have hgu : 0 <= u^2 := by
    by_cases h : 0 <= u
    · exact Rat.pow_nonneg h
    · have hp : 0 <= -u := by grind
      have hs := Rat.pow_nonneg (n := 2) hp
      grind
  have hmul := Rat.mul_le_mul_of_nonneg_right h hgu
  have hgg : 0 <= g0*g2 := by grind [Rat.mul_pos h0 h2]
  have hmul2 := Rat.mul_le_mul_of_nonneg_left hv hgg
  grind

-- Complex rank-two counterexample: evaluate the surviving linear factor
-- at -i*y for a purely imaginary input centre i*r.
theorem complex_rank_two_probe (g0 g1 r x y : Rat)
    (h : 2*r*g1*y = g0*(r^2+x^2)) :
    -g0*(r^2+x^2)+2*r*g1*y = 0 := by grind

-- Derivative term never changes the top degree of h + lambda z h'.
-- At a zero of exact multiplicity s>0 the derivative lowers it by one;
-- this coefficient cannot cancel because lambda*z != 0.
theorem derivative_boundary_coeff (lam z s b : Rat)
    (hl : 0 < lam) (hz : z ≠ 0) (hs : 0 < s) (hb : b ≠ 0) :
    lam*z*s*b ≠ 0 := by
  have hl' : lam ≠ 0 := by grind
  have hs' : s ≠ 0 := by grind
  grind

#print axioms quartic_probe
#print axioms finite_rank_probe
#print axioms quadratic_sharp_bound
#print axioms complex_rank_two_probe
#print axioms derivative_boundary_coeff

end CardonDiagonalReview81
