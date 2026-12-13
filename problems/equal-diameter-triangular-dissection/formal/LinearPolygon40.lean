import Std
open Lean.Grind Std
namespace LinearPolygon40
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- Ordered base anchors on the two sides of an empty projection interval.
theorem thin_anchors (L D a b x y : R)
    (hD : 0 < D) (ha : 0 ≤ a) (hb : b ≤ L) (hg : 2*D ≤ b-a)
    (hx : 0 ≤ x ∧ x ≤ a) (hy : b ≤ y ∧ y ≤ L) :
    0 ≤ x+D ∧ x+D ≤ L ∧ 0 ≤ y-D ∧ y-D ≤ L ∧ x+D ≤ y-D := by grind

-- The central vertical cross-section of a thick polygon gives long
-- radial chords even when shifting toward the midpoint is capped.
-- u,v are the upper/lower ordinates at x=L/2. U,V are the
-- absolute upper/lower extreme heights; H=U+V, D=H/12.
theorem thick_central (L D H U V u v t yu yv : R)
    (hL : 0 < L) (hD : 0 < D) (hH : H=12*D) (hHL : H ≤ L)
    (hUV : U+V=H) (hU : 0 ≤ U) (hV : 0 ≤ V)
    (hu : U/2 ≤ u ∧ u ≤ U) (hv : -V ≤ v ∧ v ≤ -V/2)
    (ht : 0 ≤ t ∧ t ≤ 2*D/L)
    (huy : (1-t)*u ≤ yu) (hvy : yv ≤ (1-t)*v) :
    D ≤ yu-(u+v)/2 ∧ D ≤ (u+v)/2-yv := by
  have hL0 : L ≠ 0 := by grind
  have hLinv : 0 < L⁻¹ := Field.IsOrdered.inv_pos_iff.mpr hL
  have hLinvprod := Field.mul_inv_cancel hL0
  have htL := OrderedRing.mul_le_mul_of_nonneg_right ht.2 (show 0 ≤ L by grind)
  have he : (2*D/L)*L=2*D := by simp [Field.div_eq_mul_inv]; grind
  rw [he] at htL
  have huL : u ≤ L := by grind
  have hvL : -v ≤ L := by grind
  have htu := OrderedRing.mul_le_mul_of_nonneg_left huL ht.1
  have htv := OrderedRing.mul_le_mul_of_nonneg_left hvL ht.1
  grind

-- Coordinatewise diameter estimate for an anchored quadrilateral.
theorem span (D H x y p q : R) (hxy : x ≤ y) (hH : H ≤ 12*D)
    (hp : x-D ≤ p ∧ p ≤ y+D) (hq : x-D ≤ q ∧ q ≤ y+D) :
    p-q+H ≤ y-x+14*D ∧ q-p+H ≤ y-x+14*D := by grind

-- Altitude bound from the bounding rectangle, when vertices are ordered
-- by their x coordinates.  z is the interpolation ordinate on AC at B.x.
theorem altitude_rect (ell H w h z y : R)
    (he : 0 < ell) (hw : 0 ≤ w ∧ w ≤ ell) (hH : 0 ≤ H)
    (hy : -H ≤ y-z ∧ y-z ≤ H)
    (hdet : ell*h = w*(y-z) ∨ ell*h = w*(z-y)) : h ≤ H := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hy.2 hw.1
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show z-y ≤ H by grind) hw.1
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hw.2 hH
  by_cases hh : H < h
  · have h4 := OrderedRing.mul_lt_mul_of_pos_left hh he
    grind
  · grind

-- Each vertical strip has width in [D,2D); the distant-base fan has
-- longest edge at least w/2 and at most w+H.
theorem strip_scale (D H w ell : R) (hD : 0 < D)
    (hH : H ≤ 12*D) (hw : D ≤ w ∧ w < 2*D)
    (he : w/2 ≤ ell ∧ ell ≤ w+H) : D/2 ≤ ell ∧ ell < 14*D := by grind

-- Median length from the meeting point of the two larger sides.
theorem median_lower (L b a M : R) (hL : 0 < L) (hM : 0 ≤ M)
    (ha : 0 ≤ a ∧ a ≤ b) (hb : b ≤ L) (ht : L < a+b)
    (hm : 4*M*M=2*L*L+2*b*b-a*a) : 3*L/4 < M := by
  have hb2 : L/2 < b := by grind
  have hba := OrderedRing.mul_nonneg (show 0 ≤ b-a by grind) (show 0 ≤ b+a by grind)
  have hbb := OrderedRing.mul_pos (show 0 < 2*b-L by grind) (show 0 < 2*b+L by grind)
  by_cases h : 3*L/4 < M
  · exact h
  · have hbad : 0 ≤ 3*L-4*M := by grind
    have hprod := OrderedRing.mul_nonneg hbad (show 0 ≤ 3*L+4*M by grind)
    grind

-- Target d=D/8 is in the range of the bounded-scale median/grid routine.
theorem target_range (D d ell child : R) (hD : 0 < D) (hd : 8*d=D)
    (he : D/2 ≤ ell ∧ ell < 14*D)
    (hc : 3*ell/4 < child ∧ child ≤ ell) : 0 < d ∧ 3*d < child ∧ child < 112*d := by grind

theorem grid_order_bound (r m : R) (hr : 3 < r ∧ r < 112)
    (hm : 2*r/3 ≤ m ∧ m < 2*r/3+1) : 0 < m ∧ m < r ∧ m < 76 := by grind

-- Summing over the n+2 original chain edges at most two triangles each.
theorem strip_count_bound (n S : Nat) (hn : 3 ≤ n) (hS : S ≤ 76*n+56) : S ≤ 95*n := by omega

theorem linear_count (n S T C : Nat) (hn : 3 ≤ n) (hS : S ≤ 95*n)
    (hT : T ≤ 3*S) (hC : C ≤ (2*3*75^2)*T) : C ≤ 9618750*n := by omega

theorem cofinite_cutoff (n q N : Nat) (hq : q ≤ 9618750*n)
    (hN : 230850000*n+14 ≤ N) : 24*q+14 ≤ N := by omega

#print axioms thin_anchors
#print axioms thick_central
#print axioms span
#print axioms altitude_rect
#print axioms strip_scale
#print axioms median_lower
#print axioms target_range
#print axioms grid_order_bound
#print axioms strip_count_bound
#print axioms linear_count
#print axioms cofinite_cutoff
end LinearPolygon40
