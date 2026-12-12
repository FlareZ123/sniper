import Lean

/- Algebraic core of the hidden-tip quadrilateral and pentagon obstruction.
The type is an arbitrary ordered commutative ring, so these are not
rational-only tests. Euclidean area, segment visibility, and finite coverage
are reduced to the displayed hypotheses in the accompanying manuscript. -/
namespace Radius88
open Lean.Grind Std
variable {K : Type} [CommRing K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K]

-- Extrapolate from x=1 and x=1+e/2 to a tip at x<=1+e.
-- At x=1+e/2 the neck has height at most e/4.
theorem hidden_extrapolation (e a b t : K)
    (ha : 0 <= a) (hb : 0 <= b) (hb' : 4*b <= e)
    (ht0 : 1 <= t) (ht1 : t <= 2) :
    2*((1-t)*a+t*b) <= e := by
  have h1 := OrderedRing.mul_nonneg (show 0 <= t-1 by grind) ha
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right ht1 hb
  grind

-- A pair of points in the small visibility box has squared distance <=5e².
theorem box_distance (e dx dy : K)
    (hx0 : -e <= dx) (hx1 : dx <= e)
    (hy0 : -2*e <= dy) (hy1 : dy <= 2*e) : dx*dx+dy*dy <= 5*e*e := by
  have h1 := OrderedRing.mul_nonneg (show 0 <= e-dx by grind) (show 0 <= e+dx by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 <= 2*e-dy by grind) (show 0 <= 2*e+dy by grind)
  grind

-- Every positive side length in that box is <=3e, using squared lengths.
theorem side_bound (e s : K) (he : 0 < e) (_hs : 0 <= s)
    (h : s*s <= 5*e*e) : s <= 3*e := by
  by_cases hh0 : s <= 3*e
  · exact hh0
  have h1 : 0 < s-3*e := by grind
  have h2 : 0 < s+3*e := by grind
  have h3 := OrderedRing.mul_pos h1 h2
  have h4 := OrderedRing.mul_nonneg (show 0 <= e by grind) (show 0 <= e by grind)
  grind

-- Cleared area identity for a triangle with circumradius rho.
theorem triangle_area_bound (e a b c rho area : K)
    (_he : 0 <= e) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c)
    (ha' : a <= 3*e) (hb' : b <= 3*e) (hc' : c <= 3*e)
    (harea : 4*rho*area = a*b*c) : 4*rho*area <= 27*e*e*e := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right ha' hb
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hb' (show 0 <= 3*e by grind)
  have h3 : a*b <= (3*e)*(3*e) := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right h3 hc
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left hc'
    (OrderedRing.mul_nonneg (show 0 <= 3*e by grind) (show 0 <= 3*e by grind))
  grind

-- Both shapes have a hidden rectangle of area e^2/16.
theorem cap_radius (e N rho : K) (he : 0 < e)
    (hcap : rho*e*e <= 108*N*e*e*e) : rho <= 108*N*e := by
  have he2 := OrderedRing.mul_pos he he
  by_cases hh0 : rho <= 108*N*e
  · exact hh0
  have hp : 0 < rho-108*N*e := by grind
  have hh := OrderedRing.mul_pos hp he2
  grind

-- Quadrilateral: N tiles cover a bottom edge of length at least 1.
theorem quadrilateral_count (e N rho : K) (he : 0 < e) (hN : 0 <= N)
    (hedge : 1 <= 2*N*rho) (hcap : rho*e*e <= 108*N*e*e*e) :
    1 <= 216*N*N*e := by
  have h1 := cap_radius e N rho he hcap
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h1 (show 0 <= 2*N by grind)
  grind

-- Pentagon: area >= 1/2, each triangle's area <= 2*rho^2.
theorem pentagon_count (e N rho : K) (he : 0 < e) (hN : 0 <= N)
    (hrho : 0 <= rho) (harea : 1 <= 4*N*rho*rho)
    (hcap : rho*e*e <= 108*N*e*e*e) : 1 <= 46656*N*N*N*e*e := by
  have h1 := cap_radius e N rho he hcap
  have h2 := OrderedRing.mul_nonneg (show 0 <= 108*N*e-rho by grind)
    (show 0 <= 108*N*e+rho by
      have hp := OrderedRing.mul_nonneg hN (show 0 <= e by grind)
      grind)
  have h3 : rho*rho <= (108*N*e)*(108*N*e) := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h3 (show 0 <= 4*N by grind)
  grind

#print axioms hidden_extrapolation
#print axioms box_distance
#print axioms side_bound
#print axioms triangle_area_bound
#print axioms cap_radius
#print axioms quadrilateral_count
#print axioms pentagon_count
end Radius88
