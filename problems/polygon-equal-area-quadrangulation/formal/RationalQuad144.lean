import Lean

namespace RationalQuad144

-- Twice the area to the left of a cut in a strict convex quadrilateral.
-- The bottom and top endpoints are parameterized independently.
def cutArea (a b c t s : Rat) : Rat := a*t+c*s+b*t*s

theorem cut_area_affine (a b c t s : Rat) :
    cutArea a b c t s = a*t+(c+b*t)*s := by
  unfold cutArea
  grind

theorem cut_area_exact (a b c t s target : Rat)
    (h : (c+b*t)*s=target-a*t) : cutArea a b c t s=target := by
  rw [cut_area_affine]
  grind

-- All four endpoint partial derivatives lie in [m,M].
-- Intermediate partial derivatives do too by convexity.
theorem interpolation_bounds (x y t m M : Rat)
    (ht : 0 ≤ t ∧ t ≤ 1) (hx : m ≤ x ∧ x ≤ M)
    (hy : m ≤ y ∧ y ≤ M) :
    m ≤ (1-t)*x+t*y ∧ (1-t)*x+t*y ≤ M := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ x-m by grind)
  have h2 := Rat.mul_nonneg ht.1 (show 0 ≤ y-m by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ M-x by grind)
  have h4 := Rat.mul_nonneg ht.1 (show 0 ≤ M-y by grind)
  grind

theorem positive_derivative (b c t m M : Rat) (ht : 0 ≤ t ∧ t ≤ 1)
    (hc : m ≤ c ∧ c ≤ M) (hcb : m ≤ c+b ∧ c+b ≤ M) :
    m ≤ c+b*t ∧ c+b*t ≤ M := by
  have h := interpolation_bounds c (c+b) t m M ht hc hcb
  grind

-- Diagonal cut area has a uniform positive lower and upper slope.
theorem diagonal_slope (a b c s t m M : Rat)
    (hs : 0 ≤ s ∧ s ≤ 1) (ht : 0 ≤ t ∧ t ≤ 1) (hst : s ≤ t)
    (ha : m ≤ a ∧ a ≤ M) (hab : m ≤ a+b ∧ a+b ≤ M)
    (hc : m ≤ c ∧ c ≤ M) (hcb : m ≤ c+b ∧ c+b ≤ M) :
    2*m*(t-s) ≤ cutArea a b c t t-cutArea a b c s s ∧
      cutArea a b c t t-cutArea a b c s s ≤ 2*M*(t-s) := by
  have h1 := positive_derivative b a s m M hs ha hab
  have h2 := positive_derivative b c t m M ht hc hcb
  have hlo := Rat.mul_nonneg (show 0 ≤ t-s by grind)
    (show 0 ≤ a+b*s+c+b*t-2*m by grind)
  have hhi := Rat.mul_nonneg (show 0 ≤ t-s by grind)
    (show 0 ≤ 2*M-(a+b*s+c+b*t) by grind)
  unfold cutArea
  grind

-- A rational t is chosen just below the diagonal solution r. Solve
-- the affine equation for s. The exact solution has s≥t; the distance
-- is bounded by the diagonal area error divided by m>0.
theorem solved_cut_error (d s t err E : Rat)
    (hd : 0 < d) (he : 0 ≤ err ∧ err ≤ d*E)
    (h : d*(s-t)=err) : t ≤ s ∧ s-t ≤ E := by
  have hlo : 0 ≤ s-t := by
    by_cases hpos : 0 ≤ s-t
    · exact hpos
    · have hh := Rat.mul_pos hd (show 0 < t-s by grind)
      grind
  have hhi : s-t ≤ E := by
    by_cases hpos : s-t ≤ E
    · exact hpos
    · have hh := Rat.mul_pos hd (show 0 < s-t-E by grind)
      grind
  grind

-- If target diagonal roots have a gap at least 4E, perturbing each
-- endpoint by at most E preserves strict order, including endpoints.
theorem strict_order_from_margin (r1 r2 s1 s2 E : Rat)
    (hE : 0 < E) (hgap : 4*E ≤ r2-r1)
    (h1 : -E ≤ s1-r1 ∧ s1-r1 ≤ E)
    (h2 : -E ≤ s2-r2 ∧ s2-r2 ≤ E) : s1 < s2 := by grind

-- Rational triangle strips: the area determinant of the subtriangle
-- at apex O scales by the product of its two ray parameters.
theorem radial_area (ux uy vx vy r s : Rat) :
    (r*ux)*(s*vy)-(r*uy)*(s*vx) = r*s*(ux*vy-uy*vx) := by grind

-- For successive crosscuts, independent increasing ray parameters
-- yield positive turn determinants (coefficient of original area).
theorem radial_strip_turns (r s p q : Rat)
    (hr : 0 < r) (hs : r < s) (hp : 0 < p) (hq : p < q) :
    0 < (s-r)*q ∧ 0 < s*(q-p) ∧
    0 < r*(q-p) ∧ 0 < (s-r)*p := by
  exact ⟨Rat.mul_pos (by grind) (by grind),
    Rat.mul_pos (by grind) (by grind),
    Rat.mul_pos hr (by grind),
    Rat.mul_pos (by grind) hp⟩

-- If a linear projection value has a positive margin on both sides,
-- perturbing it by at most half the margin keeps the foot interior.
theorem projection_margin (v l margin dx : Rat)
    (hm : 0 < margin) (h1 : margin ≤ v)
    (h2 : margin ≤ l-v) (hd : -margin/2 ≤ dx ∧ dx ≤ margin/2) :
    0 < v+dx ∧ v+dx < l := by grind

#print axioms cut_area_affine
#print axioms cut_area_exact
#print axioms interpolation_bounds
#print axioms positive_derivative
#print axioms diagonal_slope
#print axioms solved_cut_error
#print axioms strict_order_from_margin
#print axioms radial_area
#print axioms radial_strip_turns
#print axioms projection_margin

end RationalQuad144
