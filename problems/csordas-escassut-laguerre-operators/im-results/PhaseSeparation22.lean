import Std

namespace PhaseSeparation22

/-- Rootwise second log-modulus derivative after clearing its positive
    denominator. -/
theorem root_curvature (t : Rat) :
    t - t * (1 - 2*t) * (1-t) = t*t*(3-2*t) := by
  grind

/-- If t <= 1-1/A and 1/(1-t) <= A, the rootwise coefficient
    t*(2+1/(1-t)) is at most (A-1)*(A+2)/A.
    Here q is the reciprocal of 1-t and m is (A-1)/A. -/
theorem root_coefficient (t q m A : Rat)
    (htm : t <= m) (hm : 0 <= m)
    (hq : 0 <= q) (hqa : q <= A) :
    t*(2+q) <= m*(2+A) := by
  have h1 := Rat.mul_nonneg (show 0 <= m-t by grind) (show 0 <= 2+q by grind)
  have h2 := Rat.mul_nonneg hm (show 0 <= A-q by grind)
  grind

/-- The arithmetic gap used to separate phase-branch slopes. -/
theorem square_gap (u T C : Rat) :
    (u+T)*(u+T)-C*T = (u-T)*(u-T)+(4*u-C)*T := by
  grind

theorem square_gap_positive (u T C : Rat)
    (hu : 0 < u) (hT : 0 <= T) (hC : C < 4*u) :
    0 < (u+T)*(u+T)-C*T := by
  rw [square_gap]
  by_cases h : T = 0
  · subst T
    have hp := Rat.mul_pos hu hu
    grind
  · have hp := Rat.mul_pos (show 0 < 4*u-C by grind) (show 0 < T by grind)
    have hs : 0 <= (u-T)*(u-T) := by
      by_cases hle : 0 <= u-T
      · exact Rat.mul_nonneg hle hle
      · have hneg : 0 <= -(u-T) := by grind
        have hs := Rat.mul_nonneg hneg hneg
        grind
    grind

/-- Laguerre form of a product, including the phase-opposite evaluation. -/
theorem laguerre_product (h hp hpp a r rp rpp w : Rat) :
    (hp*(a-r)-h*rp)*(hp*(a-r)-h*rp)
      - h*(a-r)*(hpp*(a-r)-2*hp*rp+h*(-rpp+r*w*w)) =
    (hp*hp-h*hpp)*(a-r)*(a-r)+h*h*(rp*rp+(a-r)*(rpp-r*w*w)) := by
  grind

/-- A negative curvature gap and bounded quadratic background force
    a lower bound on squared slope near the threshold. -/
theorem threshold_slope (e C K v : Rat)
    (he : 0 < e) (hCe : C*e <= K/2)
    (hL : 0 <= C*e*e+v*v-K*e) :
    K*e/2 <= v*v := by
  have hh := Rat.mul_nonneg (show 0 <= K/2-C*e by grind) (show 0 <= e by grind)
  grind

/-- The subcritical Gaussian inverse-heat parameter comparison. -/
theorem gaussian_parameter (alpha gamma L W : Rat)
    (h : alpha*W <= L*(1-4*gamma*alpha)) :
    alpha*(W+4*gamma*L) <= L := by
  grind

/-- Nontrivial input-positive range: the upper Gaussian bound exceeds
    the strict-Laguerre threshold for every a>1. -/
theorem nontrivial_range (a : Rat) (h : 1 < a) : a+2 < 4*a := by
  grind

#print axioms root_curvature
#print axioms root_coefficient
#print axioms square_gap
#print axioms square_gap_positive
#print axioms laguerre_product
#print axioms threshold_slope
#print axioms gaussian_parameter
#print axioms nontrivial_range

end PhaseSeparation22
