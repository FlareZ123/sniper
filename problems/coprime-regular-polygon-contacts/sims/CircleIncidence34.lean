import Std

/-!
# Algebraic circle-incidence bridge

Standalone ordered-field statements.  Three pairwise distinct unit-circle
points cannot lie in one level set of a nonzero real linear functional.  The
proof derives this from actual coordinate identities: complementary projections
have equal squares, a square has at most two roots, and the two projections give
an injective coordinate transformation when the normal is nonzero.

The module also defines the literal similarity c + M(w) eta and proves its
support-row identity.  No affine-independence assumption or geometric incidence
axiom is supplied.  Polygon containment, a polytope decomposition, and the
Smilansky theorem remain outside the scope of this algebraic certificate.
-/

namespace CircleIncidence34

open Lean.Grind

set_option maxRecDepth 4096

abbrev Point (K : Type) := K × K

def normSq {K : Type} [Field K] (p : Point K) : K := p.1^2+p.2^2

def dot {K : Type} [Field K] (c p : Point K) : K := c.1*p.1+c.2*p.2

def perpendicularProjection {K : Type} [Field K] (c p : Point K) : K :=
  -c.2*p.1+c.1*p.2

def UnitCircle {K : Type} [Field K] (p : Point K) : Prop := normSq p = 1

def distanceSq {K : Type} [Field K] (p c : Point K) : K :=
  (p.1-c.1)^2+(p.2-c.2)^2

def similarity {K : Type} [Field K] (c w eta : Point K) : Point K :=
  (c.1+w.1*eta.1-w.2*eta.2,
   c.2+w.2*eta.1+w.1*eta.2)

def supportNormal {K : Type} [Field K] (normal w : Point K) : Point K :=
  (normal.1*w.1+normal.2*w.2,
   -normal.1*w.2+normal.2*w.1)

/-- Pythagoras for the two literal linear projections. -/
theorem projection_square_identity {K : Type} [Field K] (c p : Point K) :
    (dot c p)^2 + (perpendicularProjection c p)^2 = normSq c * normSq p := by
  unfold dot perpendicularProjection normSq
  grind

/-- A square value has at most two roots; no order is required for this step. -/
theorem same_square_two_roots {K : Type} [Field K] (a b : K)
    (h : a^2=b^2) : a=b ∨ a= -b := by
  have hp : (a-b)*(a+b)=0 := by grind
  by_cases hab : a-b=0
  · left; grind
  · right; grind

/-- Among three elements having the same square, some pair is equal. -/
theorem three_equal_squares_repetition {K : Type} [Field K] (a b c : K)
    (hab : a^2=b^2) (hac : a^2=c^2) : a=b ∨ a=c ∨ b=c := by
  have h1 := same_square_two_roots a b hab
  have h2 := same_square_two_roots a c hac
  grind

/-- The two actual projections are injective whenever their determinant,
`normSq c`, is nonzero. -/
theorem projection_pair_injective {K : Type} [Field K] (c p q : Point K)
    (hc : normSq c ≠ 0) (hdot : dot c p=dot c q)
    (hperp : perpendicularProjection c p=perpendicularProjection c q) : p=q := by
  have hx : normSq c*(p.1-q.1)=0 := by
    unfold normSq dot perpendicularProjection at *
    grind
  have hy : normSq c*(p.2-q.2)=0 := by
    unfold normSq dot perpendicularProjection at *
    grind
  apply Prod.ext <;> grind

/-- The literal support inequality of c+M(w)eta is affine in eta, with the
coefficient row explicitly displayed by `supportNormal`. -/
theorem similarity_support_row {K : Type} [Field K] (normal c w eta : Point K) :
    dot normal (similarity c w eta) = dot normal c + dot (supportNormal normal w) eta := by
  unfold dot similarity supportNormal
  grind

/-- The same row, displayed directly as an affine function of the four
placement parameters (c_x,c_y,w_x,w_y). -/
theorem similarity_support_placement_row {K : Type} [Field K]
    (normal c w eta : Point K) :
    dot normal (similarity c w eta) =
      normal.1*c.1 + normal.2*c.2 +
      (normal.1*eta.1+normal.2*eta.2)*w.1 +
      (-normal.1*eta.2+normal.2*eta.1)*w.2 := by
  unfold dot similarity
  grind

/-- A similarity maps the unit circle to a circle whose actual squared radius
is normSq w.  The identity holds even for the collapsed multiplier w=0. -/
theorem similarity_distance_identity {K : Type} [Field K] (c w eta : Point K) :
    distanceSq (similarity c w eta) c = normSq w*normSq eta := by
  unfold similarity distanceSq normSq
  grind

theorem similarity_unit_circle {K : Type} [Field K] (c w eta : Point K)
    (h : UnitCircle eta) : distanceSq (similarity c w eta) c = normSq w := by
  rw [similarity_distance_identity]
  unfold UnitCircle at h
  rw [h, Semiring.mul_one]

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

/-- Ordered-field anisotropy of x^2+y^2, derived from square nonnegativity. -/
theorem normSq_zero_iff (c : Point K) : normSq c=0 ↔ c.1=0 ∧ c.2=0 := by
  constructor
  · intro h
    have hx : 0 ≤ c.1^2 := OrderedRing.sq_nonneg
    have hy : 0 ≤ c.2^2 := OrderedRing.sq_nonneg
    unfold normSq at h
    have hx0 : c.1^2=0 := by grind
    have hy0 : c.2^2=0 := by grind
    grind
  · intro h
    unfold normSq
    grind

theorem normSq_nonzero (c : Point K) (h : c.1 ≠ 0 ∨ c.2 ≠ 0) : normSq c ≠ 0 := by
  intro hn
  have hz := (normSq_zero_iff c).mp hn
  grind

/-- Main circle-incidence statement.  Affine independence is a conclusion
of the coordinate argument, not an assumed hypothesis. -/
theorem three_unit_points_constant_linear (c p q r : Point K)
    (hp : UnitCircle p) (hq : UnitCircle q) (hr : UnitCircle r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (hlinpq : dot c p=dot c q) (hlinpr : dot c p=dot c r) :
    c.1=0 ∧ c.2=0 := by
  by_cases hc : c.1=0 ∧ c.2=0
  · exact hc
  · have hc' : c.1 ≠ 0 ∨ c.2 ≠ 0 := by grind
    have hn := normSq_nonzero c hc'
    have hpident := projection_square_identity c p
    have hqident := projection_square_identity c q
    have hrident := projection_square_identity c r
    unfold UnitCircle at hp hq hr
    rw [hp, Semiring.mul_one] at hpident
    rw [hq, Semiring.mul_one] at hqident
    rw [hr, Semiring.mul_one] at hrident
    have hpqperp : (perpendicularProjection c p)^2 = (perpendicularProjection c q)^2 := by grind
    have hprperp : (perpendicularProjection c p)^2 = (perpendicularProjection c r)^2 := by grind
    have hrepeat := three_equal_squares_repetition (perpendicularProjection c p)
      (perpendicularProjection c q) (perpendicularProjection c r) hpqperp hprperp
    rcases hrepeat with h1 | h2 | h3
    · exact False.elim (hpq (projection_pair_injective c p q hn hlinpq h1))
    · exact False.elim (hpr (projection_pair_injective c p r hn hlinpr h2))
    · have hlinqr : dot c q=dot c r := by grind
      exact False.elim (hqr (projection_pair_injective c q r hn hlinqr h3))

/-- Explicit common-level version: the common level must also be zero. -/
theorem three_unit_points_common_level (c p q r : Point K) (level : K)
    (hp : UnitCircle p) (hq : UnitCircle q) (hr : UnitCircle r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (hlinp : dot c p=level) (hlinq : dot c q=level) (hlinr : dot c r=level) :
    c.1=0 ∧ c.2=0 ∧ level=0 := by
  have h0 := three_unit_points_constant_linear c p q r hp hq hr hpq hpr hqr
    (by grind) (by grind)
  refine ⟨h0.1,h0.2,?_⟩
  unfold dot at hlinp
  grind

/-- Two circles containing the same three distinct points of the unit circle
have the same center and squared radius.  This is a coordinate corollary. -/
theorem three_common_circle_points (c p q r : Point K) (radiusSq : K)
    (hp : UnitCircle p) (hq : UnitCircle q) (hr : UnitCircle r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (hdp : distanceSq p c=radiusSq) (hdq : distanceSq q c=radiusSq)
    (hdr : distanceSq r c=radiusSq) :
    c.1=0 ∧ c.2=0 ∧ radiusSq=1 := by
  have hlinpq : dot c p=dot c q := by
    unfold UnitCircle normSq distanceSq dot at *
    grind
  have hlinpr : dot c p=dot c r := by
    unfold UnitCircle normSq distanceSq dot at *
    grind
  have h0 := three_unit_points_constant_linear c p q r hp hq hr hpq hpr hqr hlinpq hlinpr
  refine ⟨h0.1,h0.2,?_⟩
  unfold UnitCircle normSq distanceSq at *
  grind

end Ordered

end CircleIncidence34

#print axioms CircleIncidence34.projection_square_identity
#print axioms CircleIncidence34.same_square_two_roots
#print axioms CircleIncidence34.three_equal_squares_repetition
#print axioms CircleIncidence34.projection_pair_injective
#print axioms CircleIncidence34.similarity_support_row
#print axioms CircleIncidence34.similarity_support_placement_row
#print axioms CircleIncidence34.similarity_distance_identity
#print axioms CircleIncidence34.similarity_unit_circle
#print axioms CircleIncidence34.normSq_zero_iff
#print axioms CircleIncidence34.normSq_nonzero
#print axioms CircleIncidence34.three_unit_points_constant_linear
#print axioms CircleIncidence34.three_unit_points_common_level
#print axioms CircleIncidence34.three_common_circle_points
#check CircleIncidence34.three_unit_points_constant_linear
