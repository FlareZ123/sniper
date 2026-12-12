import Std

/-! Scalar identities supporting the simultaneous regular-polygon construction.
The real trigonometric normalization and convex-body arguments are analytic. -/
namespace RegularSections27

-- A facet of a circumscribed regular polygon has squared length 1+t^2.
-- Subtracting the smallest horizontal component t puts it in the unit disk.
theorem shifted_facet (a b t : Rat)
    (ht : 0 ≤ t) (ha : t ≤ a)
    (h : a*a + b*b = 1+t*t) :
    (a-t)*(a-t)+b*b ≤ 1 := by
  have hs : 0 ≤ a-t := by grind
  have hnon : 0 ≤ t*(a-t) := Rat.mul_nonneg ht hs
  grind

-- The other polygon is in both the disk and the top-edge diamond.
-- The absolute coefficient of a crossed lift never exceeds the larger
-- of its two nonnegative components.
theorem cross_positive (l t : Rat) (_hl : 0 ≤ l) (ht : 0 ≤ t)
    (h : t ≤ l) : 0 ≤ l-t ∧ l-t ≤ l := by grind

theorem cross_negative (l t : Rat) (hl : 0 ≤ l) (_ht : 0 ≤ t)
    (h : l ≤ t) : 0 ≤ t-l ∧ t-l ≤ t := by grind

#print axioms shifted_facet
#print axioms cross_positive
#print axioms cross_negative
end RegularSections27
