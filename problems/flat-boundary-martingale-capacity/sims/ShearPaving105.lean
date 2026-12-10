import Std
open Lean.Grind Std
namespace ShearPaving105
set_option maxHeartbeats 1500000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Polynomial on the expanding cube, subsequently extended by supporting planes.
def inv (t u v : R) : R := v-t*u
def pol (n t u v : R) : R := 16*n^7*u^2+n*(inv t u v)^2+(t^2+v^2)/n

def gap (n t u v a b c : R) : R :=
  pol n (t+a) (u+b) (v+c)+pol n (t-a) (u-b) (v-c)-2*pol n t u v

def hess (n t u v a b c : R) : R :=
  32*n^7*b^2+2*n*(c-u*a-t*b)^2-4*n*(inv t u v)*a*b+2*(a^2+c^2)/n

theorem sq_nonnegative (x : R) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  · have := OrderedRing.mul_nonneg hx hx
    grind
  · have hn : 0 <= -x := by grind
    have := OrderedRing.mul_nonneg hn hn
    grind

theorem cube_inv_bound (n t u v : R) (hn : 1 <= n)
    (htl : -n <= t) (hth : t <= n) (hul : -n <= u) (huh : u <= n)
    (hvl : -n <= v) (hvh : v <= n) : (inv t u v)^2 <= 4*n^4 := by
  have hn0 : 0 <= n := by grind
  have hn2 : n <= n*n := by
    have := OrderedRing.mul_le_mul_of_nonneg_right hn hn0
    grind
  have hu : -n*n <= t*u ∧ t*u <= n*n := by
    by_cases h : 0 <= u
    · have h1 := OrderedRing.mul_le_mul_of_nonneg_right htl h
      have h2 := OrderedRing.mul_le_mul_of_nonneg_right hth h
      have h3 := OrderedRing.mul_le_mul_of_nonneg_left huh hn0
      grind
    · have hn' : 0 <= -u := by grind
      have h1 := OrderedRing.mul_le_mul_of_nonneg_right htl hn'
      have h2 := OrderedRing.mul_le_mul_of_nonneg_right hth hn'
      have h3 := OrderedRing.mul_le_mul_of_nonneg_left (show -u <= n by grind) hn0
      grind
  have hq : -2*n*n <= inv t u v ∧ inv t u v <= 2*n*n := by unfold inv; grind
  have hn' : 0 <= 2*n*n := by
    have := sq_nonnegative n
    grind
  by_cases h : 0 <= inv t u v
  · have h1 := OrderedRing.mul_le_mul_of_nonneg_right hq.2 h
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hq.2 hn'
    grind
  · have h0 : 0 <= -(inv t u v) := by grind
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right (show -(inv t u v)<=2*n*n by grind) h0
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show -(inv t u v)<=2*n*n by grind) hn'
    grind

-- Exact completion of the square in the Hessian quadratic form.
theorem hessian_square_identity (n t u v a b c : R) (hn : n ≠ 0) :
    hess n t u v a b c =
      (a-2*n^2*inv t u v*b)^2/n +
      (32*n^7-4*n^3*(inv t u v)^2)*b^2+
      2*n*(c-u*a-t*b)^2+a^2/n+2*c^2/n := by
  unfold hess
  grind

theorem hessian_psd (n t u v a b c : R) (hn : 1 <= n)
    (hq : (inv t u v)^2 <= 4*n^4) : 0 <= hess n t u v a b c := by
  have hn0 : 0 < n := by grind
  have hni : 0 <= n⁻¹ := by
    have := Field.IsOrdered.inv_pos_iff.mpr hn0
    grind
  have hn3 : 0 <= 4*n^3 := by
    have hh := OrderedRing.mul_nonneg (show 0 <= n by grind) (sq_nonnegative n)
    grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hq hn3
  have hcoef : 0 <= 32*n^7-4*n^3*(inv t u v)^2 := by
    have hn7 : 0 <= n^7 := by
      have h := sq_nonnegative (n^3)
      have := OrderedRing.mul_nonneg (show 0 <= n by grind) h
      grind
    grind
  have h1 := OrderedRing.mul_nonneg (sq_nonnegative (a-2*n^2*inv t u v*b)) hni
  have h2 := OrderedRing.mul_nonneg hcoef (sq_nonnegative b)
  have h3 := OrderedRing.mul_nonneg (show 0 <= 2*n by grind) (sq_nonnegative (c-u*a-t*b))
  have h4 := OrderedRing.mul_nonneg (sq_nonnegative a) hni
  have h5 := OrderedRing.mul_nonneg (sq_nonnegative c) hni
  rw [hessian_square_identity n t u v a b c (by grind)]
  grind

theorem hessian_psd_on_cube (n t u v a b c : R) (hn : 1 <= n)
    (htl : -n <= t) (hth : t <= n) (hul : -n <= u) (huh : u <= n)
    (hvl : -n <= v) (hvh : v <= n) : 0 <= hess n t u v a b c := by
  exact hessian_psd n t u v a b c hn (cube_inv_bound n t u v hn htl hth hul huh hvl hvh)

-- When u is fixed the shear invariant is affine along the tested direction.
theorem fixed_u_gap (n t u v a c : R) (hn : n ≠ 0) :
    gap n t u v a 0 c=2*n*(c-u*a)^2+2*(a^2+c^2)/n := by
  unfold gap pol inv
  grind

theorem tangent_gap (n t u v a c : R) (hn : n ≠ 0) (hc : c=u*a) :
    gap n t u v a 0 c=2*(a^2+c^2)/n := by
  rw [fixed_u_gap n t u v a c hn]
  grind

-- A nonzero change of u forces the n^7 leading gap to dominate any negative
-- contribution of the squared shear invariant.
theorem transverse_gap_lower (n t u v a b c : R) (hn : 0 < n) :
    32*n^7*b^2-2*n*(inv t u v)^2 <= gap n t u v a b c := by
  have hni : 0 <= n⁻¹ := by
    have := Field.IsOrdered.inv_pos_iff.mpr hn
    grind
  have h1 := OrderedRing.mul_nonneg (show 0 <= n by grind) (sq_nonnegative (inv (t+a) (u+b) (v+c)))
  have h2 := OrderedRing.mul_nonneg (show 0 <= n by grind) (sq_nonnegative (inv (t-a) (u-b) (v-c)))
  have h3 := OrderedRing.mul_nonneg (sq_nonnegative a) hni
  have h4 := OrderedRing.mul_nonneg (sq_nonnegative c) hni
  unfold gap pol
  grind

-- A smooth skew-line partition has Jacobian 1+t^2, which can violate the
-- codimension-two measure-contraction inequality. This is a geometric
-- counterexample for arbitrary convex partitions, NOT a Bass paving example.
theorem twist_det (t : R) : 1*1-(-t)*t=1+t^2 := by grind

theorem twist_mcp_counterexample (s : R) (hs : 0 < s) (hsmall : s < 2/7) :
    1+(1-4*s)^2 < (1-s)^2*2 := by
  have h := OrderedRing.mul_lt_mul_of_pos_left hsmall (show 0 < 14*s by grind)
  grind

-- Noncrossing graph slopes: scalar evaluation of the slope difference at
-- the maximizing direction gives the Lipschitz bound in codimension one.
theorem noncrossing_bound (delta r slope : R) (hr : 0 < r)
    (hs : 0 <= slope) (h : 0 <= delta-r*slope) : slope <= delta/r := by
  have hi : 0 <= r⁻¹ := by
    have := Field.IsOrdered.inv_pos_iff.mpr hr
    grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_right (show r*slope <= delta by grind) hi
  have hne : r ≠ 0 := by grind
  grind

#print axioms cube_inv_bound
#print axioms hessian_square_identity
#print axioms hessian_psd_on_cube
#print axioms fixed_u_gap
#print axioms tangent_gap
#print axioms transverse_gap_lower
#print axioms twist_det
#print axioms twist_mcp_counterexample
#print axioms noncrossing_bound
end ShearPaving105
