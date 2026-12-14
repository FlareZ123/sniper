import Std
namespace TwoTailRank42

-- The adjugate pairing of q=(0,1) and P in the opposed-tail chart.
theorem opposed_adjugate (p0 p1 q0 q1 beta gamma : Rat) :
    - (-(p0*q1+p1*q0)+beta*p0*p1)*p0 +
      (-2*p0*q0+beta*p0*p0+gamma)*p1 =
      p0*(p0*q1-p1*q0)+gamma*p1 := by grind

theorem opposed_positive (p0 p1 gamma : Rat) (hp : 0 < p0)
    (hp1 : 0 ≤ p1) (hg : 0 ≤ gamma) : 0 < p0+gamma*p1 := by
  have h := Rat.mul_nonneg hg hp1
  grind

theorem opposed_nonzero (l r p0 p1 gamma : Rat) (hl : l ≠ 0)
    (hr : r ≠ 0) (hp : 0 < p0) (hp1 : 0 ≤ p1) (hg : 0 ≤ gamma) :
    l*r*(p0+gamma*p1) ≠ 0 := by
  have hs := opposed_positive p0 p1 gamma hp hp1 hg
  have ht : l*r ≠ 0 := by grind
  grind

-- The two outer-product expression for the same-side b,c cross block.
theorem same_side_det (q0 q1 u0 u1 a0 a1 : Rat) :
    (q0*u0)*(q1*u1-a1)-(q0*u1)*(q1*u0-a0) =
    q0*(a0*u1-a1*u0) := by grind

-- If the b-block is a congruence of an invertible indefinite 2x2
-- c-block, it cannot be negative semidefinite.
theorem congruence_det (a b c d x y z : Rat) :
    (a*a*z-2*a*b*y+b*b*x)*(c*c*z-2*c*d*y+d*d*x) -
    (a*c*z-(a*d+b*c)*y+b*d*x)^2 =
    (a*d-b*c)^2*(x*z-y*y) := by grind
theorem congruence_negative (v c : Rat) (hv : v ≠ 0) (hc : c < 0) :
    v^2*c < 0 := by
  have hs : 0 < v*v := by
    by_cases h : 0 < v
    · exact Rat.mul_pos h h
    · have hneg : 0 < -v := by grind
      have hs := Rat.mul_pos hneg hneg
      grind
  have h := Rat.mul_pos hs (show 0 < -c by grind)
  grind

-- The slope comparison in the sole possible same-side rank-one branch.
theorem slope_equality (p0 p1 q0 q1 ell x y : Rat)
    (hp : 0 < p0) (hq : 0 < q0) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hP : ell*p0 ≤ p1) (hQ : ell*q0 < q1)
    (he : p1+y*q1 = (ell-x)*(p0+y*q0)) :
    x = 0 /\ y = 0 /\ p1 = ell*p0 := by
  have h01 : 0 ≤ p1-ell*p0 := by grind
  have h02 : 0 < q1-ell*q0 := by grind
  have h03 : 0 ≤ y*(q1-ell*q0) := Rat.mul_nonneg hy (by grind)
  have h04 : 0 ≤ y*q0 := Rat.mul_nonneg hy (by grind)
  have h05 : 0 < p0+y*q0 := by grind
  have h06 : 0 ≤ x*(p0+y*q0) := Rat.mul_nonneg hx (by grind)
  have hsum : (p1-ell*p0)+y*(q1-ell*q0)+x*(p0+y*q0)=0 := by grind
  have h07 : x*(p0+y*q0)=0 := by grind
  have h08 : y*(q1-ell*q0)=0 := by grind
  have hx0 : x=0 := by
    rcases Rat.mul_eq_zero.mp h07 with hx0 | hzero
    · exact hx0
    · grind
  have hy0 : y=0 := by
    rcases Rat.mul_eq_zero.mp h08 with hy0 | hzero
    · exact hy0
    · grind
  grind

-- With a missing D slot of zero b-evaluation, removing it costs nothing.
theorem right_step (q p : Rat) : (q+p)-q=p := by grind

theorem right_telescope (q p r sumD sumR missedR : Rat)
    (hD : sumD = sumR-r*p) :
    -(q+r*p)-sumD+sumR-missedR = -q-missedR := by grind

#print axioms opposed_adjugate
#print axioms opposed_positive
#print axioms opposed_nonzero
#print axioms same_side_det
#print axioms congruence_det
#print axioms congruence_negative
#print axioms slope_equality
#print axioms right_step
#print axioms right_telescope
end TwoTailRank42
