import Std

/-! Generic ordered-field scalar core for the height-span obstruction.
The geometric reduction (strict convex partitions, perimeter variation,
fan classification) is proved separately in the manuscript. -/
namespace QuadFairObstruction145
open Lean.Grind

variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

/-- The area fraction of the apex quad is a weighted sum of its two
    side fractions, and is bounded by the larger side fraction times
    their remaining barycentric mass. -/
theorem apex_area_bound (x y z u v A : F)
    (hxy : x ≤ y) (hu : 0 ≤ u) (_hv : 0 ≤ v)
    (hs : u+v=1-z) (hA : A=(1-y)*u+(1-x)*v) :
    A ≤ (1-x)*(1-z) := by
  have h : 0 ≤ (y-x)*u := OrderedRing.mul_nonneg (by grind) hu
  have he : (1-x)*(1-z)-A=(y-x)*u := by
    rw [← hs,hA]
    grind
  grind

/-- A common normalized half-perimeter lies in each span interval
    [span,span+delta]. Therefore every two spans differ by at most delta. -/
theorem common_span_difference (p s t delta : F)
    (hs : s ≤ p) (hs' : p ≤ s+delta)
    (ht : t ≤ p) (ht' : p ≤ t+delta) :
    s ≤ t+delta ∧ t ≤ s+delta := by grind

/-- Given lower bounds on the smaller and larger of x,z, the product
    of their complements is bounded by an explicit symmetric product. -/
theorem span_product_bound (x y z delta : F)
    (hd : 0 ≤ delta) (hy0 : 0 ≤ y) (hy1 : y ≤ 1)
    (hxy : x ≤ y) (hzy : z ≤ y)
    (hx : 1-y-delta ≤ x) (hz : 1-y-delta ≤ z)
    (hmax : y-delta ≤ x ∨ y-delta ≤ z) :
    (1-x)*(1-z) ≤ (y+delta)*(1-y+delta) := by
  have hx0 : 0 ≤ 1-x := by grind
  have hz0 : 0 ≤ 1-z := by grind
  have hyD : 0 ≤ y+delta := by grind
  have h1yD : 0 ≤ 1-y+delta := by grind
  rcases hmax with h | h
  · have h1 : (1-x)*(1-z) ≤ (1-y+delta)*(1-z) :=
      OrderedRing.mul_le_mul_of_nonneg_right (by grind) hz0
    have h2 : (1-y+delta)*(1-z) ≤ (1-y+delta)*(y+delta) :=
      OrderedRing.mul_le_mul_of_nonneg_left (by grind) h1yD
    grind
  · have h1 : (1-x)*(1-z) ≤ (y+delta)*(1-z) :=
      OrderedRing.mul_le_mul_of_nonneg_right (by grind) hz0
    have h2 : (y+delta)*(1-z) ≤ (y+delta)*(1-y+delta) :=
      OrderedRing.mul_le_mul_of_nonneg_left (by grind) hyD
    grind

/-- Multiplying by four avoids fractional constants in an arbitrary field. -/
theorem symmetric_product_max (y delta : F) :
    4*((y+delta)*(1-y+delta)) ≤ 1+4*delta+4*delta*delta := by
  have hs := OrderedRing.sq_nonneg (a := 2*y-1)
  grind

/-- Full scalar fan bound. x≤y are cut heights, z is center height,
    u,v are base-vertex barycentric masses. The three actual spans are
    s=max(x,z), y, r=1-min(x,z). p is the normalized half-perimeter.
    Instead of using min/max typeclasses, their exact defining disjunctions
    and inequalities are supplied explicitly. -/
theorem apex_fraction_height_bound
    (x y z u v A s r p delta : F)
    (hd : 0 ≤ delta) (hy0 : 0 ≤ y) (hy1 : y ≤ 1)
    (hxy : x ≤ y) (hzy : z ≤ y)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hsum : u+v=1-z)
    (hA : A=(1-y)*u+(1-x)*v)
    (hmax : s=x ∨ s=z)
    (hrx : 1-x ≤ r) (hrz : 1-z ≤ r)
    (hsp : s ≤ p) (hps : p ≤ s+delta)
    (hyp : y ≤ p) (hpy : p ≤ y+delta)
    (hrp : r ≤ p) (hpr : p ≤ r+delta) :
    4*A ≤ 1+4*delta+4*delta*delta := by
  have hsy := (common_span_difference p s y delta hsp hps hyp hpy).2
  have hry := (common_span_difference p r y delta hrp hpr hyp hpy).1
  have hx : 1-y-delta ≤ x := by grind
  have hz : 1-y-delta ≤ z := by grind
  have hm : y-delta ≤ x ∨ y-delta ≤ z := by rcases hmax with h|h <;> grind
  have h1 := apex_area_bound x y z u v A hxy hu hv hsum hA
  have h2 := span_product_bound x y z delta hd hy0 hy1 hxy hzy hx hz hm
  have h3 := symmetric_product_max y delta
  grind

/-- At height 26 and transverse width 2, delta=1/13. The upper bound
    is (1/4 + 1/13 + 1/169) = 225/676 < 1/3. No equal-area fan. -/
theorem height26_contradiction (A delta : F)
    (hd : 13*delta=1) (hA : 3*A=1)
    (hb : 4*A ≤ 1+4*delta+4*delta*delta) : False := by
  have hd2 : 169*(delta*delta)=1 := by
    have he : (13*delta)*(13*delta)=1 := by grind
    grind
  grind

/-- The full specialized contradiction with all scalar hypotheses exposed. -/
theorem no_equal_area_perimeter_height26_fan
    (x y z u v A s r p delta : F)
    (hd0 : 0 ≤ delta) (hd : 13*delta=1)
    (hy0 : 0 ≤ y) (hy1 : y ≤ 1) (hxy : x ≤ y) (hzy : z ≤ y)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hsum : u+v=1-z)
    (hA : A=(1-y)*u+(1-x)*v) (hf : 3*A=1)
    (hmax : s=x ∨ s=z) (hrx : 1-x ≤ r) (hrz : 1-z ≤ r)
    (hsp : s ≤ p) (hps : p ≤ s+delta) (hyp : y ≤ p) (hpy : p ≤ y+delta)
    (hrp : r ≤ p) (hpr : p ≤ r+delta) : False := by
  exact height26_contradiction A delta hd hf
    (apex_fraction_height_bound x y z u v A s r p delta hd0 hy0 hy1 hxy hzy
      hu hv hsum hA hmax hrx hrz hsp hps hyp hpy hrp hpr)

/-- Angle incidence arithmetic for 3 strict quadrilaterals dissecting a triangle.
    In units of pi, 6 = 1 + b + interior contribution. No interior
    junction implies b=5; a triple T-junction with one flat incidence
    implies b=4; an all-strict triple implies b=3. -/
theorem three_quad_no_junction (b : Nat) (hsum : 6=1+b) (hb : b ≤ 4) : False := by omega

theorem three_quad_no_flat_junction (b : Nat) (hsum : 6=1+b+1) (hb : b ≤ 3) : False := by omega

theorem three_quad_strict_junction_count (b : Nat) (hsum : 6=1+b+2) : b=3 := by omega

#print axioms apex_area_bound
#print axioms common_span_difference
#print axioms span_product_bound
#print axioms symmetric_product_max
#print axioms apex_fraction_height_bound
#print axioms height26_contradiction
#print axioms no_equal_area_perimeter_height26_fan
#print axioms three_quad_no_junction
#print axioms three_quad_no_flat_junction
#print axioms three_quad_strict_junction_count
end QuadFairObstruction145
