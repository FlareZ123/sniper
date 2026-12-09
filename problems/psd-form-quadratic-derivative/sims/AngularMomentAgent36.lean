import Std

/-! Rational coefficient identities for angular sixth-moment lifts.
Real sphere integration and cone separation are proved in the manuscript. -/
namespace AngularMomentAgent36

-- The sixth power averaged over the two signs, also for scaled pairs.
theorem pair_binomial (a b : Rat) :
    (a+b)^6 + (a-b)^6 = 2*a^6 + 30*a^4*b^2 + 30*a^2*b^4 + 2*b^6 := by grind

-- Cross-block integration: a,b are the block multiplier weights;
-- u,v are scalar evaluations of the directions. Avoid square roots by
-- using x,y such that x^2=b, y^2=a.
theorem scaled_pair (u v x y : Rat) :
    (x*u+y*v)^6 + (x*u-y*v)^6 =
      2*x^6*u^6 + 30*x^4*y^2*u^4*v^2 +
      30*x^2*y^4*u^2*v^4 + 2*y^6*v^6 := by grind

-- Equatorial integration after clearing its positive denominator D.
-- q,S,R denote fourth, sixth, and quadratic scalar symbol values.
theorem equator (r q S R E D : Rat)
    (h : D*E = -15*S + 45*q*R + 15*(r-3)*R^3) :
    45*q*R = D*E + 15*S + 15*(3-r)*R^3 := by grind

-- The angular kernel at squared latitude s; all coefficients have
-- common positive denominator (r-1)(r+1)(r+3).
theorem latitude_radial (r s : Rat) :
    (45*s*(1-s)^2*(r+3)-45*(1-s)^3) + r*15*(1-s)^3 =
    15*(1-s)^2*(3*s*(r+3)+(r-3)*(1-s)) := by grind

theorem latitude_radial_pos (r s : Rat) (hr : 3 < r)
    (hs : 0 ≤ s) (ht : s < 1) :
    15*(1-s)^2*(3*s*(r+3)+(r-3)*(1-s)) > 0 := by
  have ha : 0 < 1-s := by grind
  have hb : 0 < r-3 := by grind
  have hc : 0 < (r-3)*(1-s) := Rat.mul_pos hb ha
  have hd : 0 ≤ 3*s*(r+3) := Rat.mul_nonneg (by grind) (by grind)
  have he : 0 < 3*s*(r+3)+(r-3)*(1-s) := by grind
  have hf : 0 < (1-s)^2 := by
    have h := Rat.mul_pos ha ha
    simpa [Rat.pow_succ] using h
  exact Rat.mul_pos (Rat.mul_pos (by decide) hf) he

-- Cleared-denominator inversion for the spherical density of q*R.
-- H0 = 3C/[r(r+2)], H2 = 6(M-C/r)/(r+4).
theorem density_inversion (r C M q H0 H2 H4 d : Rat)
    (h0 : r*(r+2)*H0 = 3*C)
    (h2 : r*(r+4)*H2 = 6*(r*M-C))
    (h4 : H4 = q-H2-H0)
    (hd : (r+6)*(r+8)*d =
        (r+6)*(r+8)*H4+4*(r+6)*H2+24*H0)
    (hr : r ≠ 0) (hr2 : r+2 ≠ 0) (hr4 : r+4 ≠ 0) :
    (r+6)*(r+8)*d = (r+6)*(r+8)*q-6*(r+6)*M+3*C := by
  have h : r*((r+6)*(r+8)*d - ((r+6)*(r+8)*q-6*(r+6)*M+3*C)) = 0 := by
    calc
      _ = -(r+6)*(r*(r+4)*H2)-(r+12)*(r*(r+2)*H0)+6*r*(r+6)*M-3*r*C := by
        rw [hd,h4]
        clear h0 h2 hr hr2 hr4 hd h4
        grind
      _ = 0 := by rw [h2,h0]; clear hd h4 hr hr2 hr4 h2 h0; grind
  rcases Rat.mul_eq_zero.mp h with h | h
  · exact (hr h).elim
  · grind

-- Exact block budget in the convenient parameterization b_i^2 = 1/c_i.
theorem block_budget (r alpha c b2 total : Rat)
    (hc : c = 15*alpha+r) (hb : c*b2=1) (ht : total ≤ 1) :
    total-r*b2 ≤ 15*alpha*b2 := by
  have he : 15*alpha*b2 = 1-r*b2 := by grind
  rw [he]
  grind

-- One-, two-, and three-dimensional block costs are 1/16, 2/16, 6/16.
theorem block_cost (n1 n2 n3 m : Rat)
    (hm : m=n1+2*n2+3*n3) :
    n1/16+n2/8+3*n3/8 = (m+3*n3)/16 := by grind

theorem block_condition (n1 n2 n3 m : Rat)
    (hm : m=n1+2*n2+3*n3) (h : m+3*n3 ≤ 16) :
    n1/16+n2/8+3*n3/8 ≤ 1 := by
  rw [block_cost n1 n2 n3 m hm]
  grind

-- Exact local pure-power reserve for an orthonormal pair.
theorem binary_reserve (x y : Rat) :
    30*((x^4+y^4)*(x^2+y^2)-(14/15)*(x^6+y^6)) =
       (x+y)^6+(x-y)^6 := by grind

-- Exact weighted pair budget (arbitrary real weight values represented in Rat).
theorem pair_budget (w r : Rat) :
    30*w^2-2*w*(r-w) = 2*w*(16*w-r) := by grind

#print axioms pair_binomial
#print axioms scaled_pair
#print axioms equator
#print axioms latitude_radial
#print axioms latitude_radial_pos
#print axioms density_inversion
#print axioms block_budget
#print axioms block_cost
#print axioms block_condition
#print axioms binary_reserve
#print axioms pair_budget
end AngularMomentAgent36
