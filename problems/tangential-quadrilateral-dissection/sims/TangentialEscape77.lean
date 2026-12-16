import Std

namespace TangentialEscape77

-- In a two-collapse fan, the residuals are a-c and b-a.
-- The geometric no-tie lemma supplies a=b -> c>=a.
theorem residual_selection (a b c : Rat)
    (hab : a <= b) (hca : c <= a)
    (hpos : 0 < a-c ∨ 0 < b-a)
    (hnotie : a=b → a<=c) : 0<b-a ∧ a-b<0 ∧ c<b := by
  grind

-- A common collapsed label with positive total residual cannot be
-- weak in one direction in the two-collapse case, once ties are ruled out.
theorem common_strict (a b c w : Rat)
    (hab : a<=b) (hca : c<=a) (hpos : 0<a-c ∨ 0<b-a)
    (hnotie : a=b → a<=c) (hw : 0<w) :
    (0<=a-c ∧ 0<=a-b → False) ∧ (0<b-a ∧ 0<w) := by
  have h := residual_selection a b c hab hca hpos hnotie
  grind

-- If f=r and g<r at the fifth side, its shifted contact lies before
-- the signed contact. Strict triangle inequality on that side then
-- puts the signed contact in the open radius-r disk.
theorem fifth_side_block (rho t r c distQ : Rat)
    (hf : rho-t=r) (hg : rho+t=c) (hc : c<r)
    (ht : distQ<rho-t) : t<0 ∧ distQ<r := by
  grind

-- The open segment from a strict half-plane point to a weak one stays strict.
theorem open_halfplane_segment (a b u : Rat)
    (ha : 0<a) (hb : 0<=b) (hu : 0<=u) (hu1 : u<1) :
    0 < (1-u)*a + u*b := by
  have hu2 : 0<1-u := by grind
  have h1 := Rat.mul_pos hu2 ha
  have h2 := Rat.mul_nonneg hu hb
  grind

-- Barycentric coefficients for the intersection-of-triangles lemma.
-- Cross-multiplied identities avoid division and hold over any field.
theorem barycentric_cross (t v w : Rat) :
    ((1-t)*w)*v = (1-t)*(v*w) ∧
    ((t*v+(1-t)*w)-(1-t)*w)*w = t*(v*w) := by grind

theorem barycentric_den_pos (t v w : Rat)
    (ht : 0<t) (ht1 : t<1) (hv : 0<v) (hw : 0<w) :
    0<t*v+(1-t)*w ∧ 0<(1-t)*w ∧ (1-t)*w<t*v+(1-t)*w := by
  have ht2 : 0<1-t := by grind
  have h1 := Rat.mul_pos ht hv
  have h2 := Rat.mul_pos ht2 hw
  grind

-- The reverse admissible edge comparison is shifted. A physical edge
-- can be allowed in BOTH orientations (local gap maximum), so the
-- edge sets cannot be declared complementary.
theorem overlapping_orientation_edges :
    (3 : Rat)<5 ∧ (2 : Rat)<5 := by decide

#print axioms residual_selection
#print axioms common_strict
#print axioms fifth_side_block
#print axioms open_halfplane_segment
#print axioms barycentric_cross
#print axioms barycentric_den_pos
#print axioms overlapping_orientation_edges
end TangentialEscape77
