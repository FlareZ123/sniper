import Std

/-! Exact arithmetic for the single-direction planar star-shaped realization.
These are scaled-integer forms of the scalar hole and quadratic chord arguments.
They do not axiomatize or purport to formalize the full planar construction. -/
namespace PlanarLine54

def PairSlice (W l u v r x : Int) : Prop :=
  -W <= x ∧ x <= W ∧ ¬ (l < x ∧ x < u) ∧ ¬ (v < x ∧ x < r)

/-- A pair of interior open holes whose possible half differences avoid
an allowed step s cannot destroy centrality for s. D scales the max step. -/
theorem pair_slice_central (D W l u v r s x : Int)
    (hs : 0 <= s) (hsD : s <= D) (hW : D <= W)
    (hl : -W+2*D <= l) (hlu : l <= u) (huv : u <= v)
    (hvr : v <= r) (hr : r <= W-2*D)
    (hgap : 2*s <= v-u ∨ r-l <= 2*s)
    (hx : PairSlice W l u v r x) :
    PairSlice W l u v r (x+s) ∨ PairSlice W l u v r (x-s) := by
  unfold PairSlice at *
  omega

/-- At the final activation height, the retained center excludes exactly
all tested magnitudes lying strictly inside its assigned open gap. -/
theorem pair_slice_gap (W p l r s : Int)
    (hl : 0 <= l) (hls : l < s) (hsr : s < r)
    (hp1 : -W <= p) (hp2 : p <= W) :
    PairSlice W (p-r) (p-l) (p+l) (p+r) p ∧
      ¬ PairSlice W (p-r) (p-l) (p+l) (p+r) (p+s) ∧
      ¬ PairSlice W (p-r) (p-l) (p+l) (p+r) (p-s) := by
  unfold PairSlice
  omega

/-- At the beginning of a band the open holes are empty. -/
theorem collapsed_holes (W l r x : Int) :
    PairSlice W l l r r x ↔ -W <= x ∧ x <= W := by
  unfold PairSlice
  omega

/-- If normalized holes enlarge as height increases, the lower fiber
contains every normalized point that was retained at the higher height,
provided the outer interval is nested as well. -/
theorem nested_pair_slice (W0 W1 l0 u0 v0 r0 l1 u1 v1 r1 x : Int)
    (hw : W1 <= W0) (hl : l1 <= l0) (hu : u0 <= u1)
    (hv : v1 <= v0) (hr : r0 <= r1)
    (hx : PairSlice W1 l1 u1 v1 r1 x) :
    PairSlice W0 l0 u0 v0 r0 x := by
  unfold PairSlice at *
  omega

/-- All higher normalized fibers after the drop lie to the left of the
old holes, so the drop cannot repair an earlier gap. -/
theorem cut_avoids_pair (W l u v r q x : Int)
    (hl : q <= l) (hu : l <= u) (hv : u <= v) (_hr : v <= r)
    (hx1 : -W <= x) (hx2 : x <= W) (hxq : x <= q) :
    PairSlice W l u v r x := by
  unfold PairSlice
  omega

/-- A linear endpoint taper of a hole pair has a concave physical lower
half-difference. This verifies the underlying chord inequality by exact
products with integer scaled coordinates. -/
theorem concave_product_chord (a b k n p q : Int)
    (ha : a <= b) (hp : q <= p) (hk : 0 <= k) (hkn : k <= n) :
    ((n-k)*a+k*b)*((n-k)*p+k*q) >=
      n*((n-k)*(a*p)+k*(b*q)) := by
  have h1 := Int.mul_nonneg (show 0 <= n-k by omega) hk
  have h2 := Int.mul_nonneg (show 0 <= b-a by omega) (show 0 <= p-q by omega)
  have h3 := Int.mul_nonneg h1 h2
  grind

/-- Strictly concave width: a translated point just below the lower endpoint
of a missing boundary chord leaves the original convex body in the backward
chord direction. Coordinates use a common denominator D. -/
def width (C K y : Int) : Int := C-K*y*y

theorem chord_backward_outside (C K yn y0 b : Int)
    (hK : 0 < K) (hb : 0 < b) (hy : y0 < yn) :
    width C K (y0-b) < width C K y0 - (width C K (yn+b)-width C K yn) := by
  have h := Int.mul_pos hK (Int.mul_pos hb (show 0 < yn-y0+b by omega))
  unfold width
  grind

/-- A point translated forward along the chord is above the restored width;
the truncation bound immediately before the restoration is below that width. -/
theorem chord_forward_outside (W0 Wn WY cut : Int)
    (hw : Wn < W0) (hc : cut < WY) :
    cut < W0 + (WY-Wn) := by omega

/-- On a support face containing only two points, the only nonzero central
step on the face must exchange the two endpoints. -/
theorem two_point_face (P Q a : Int) (hneq : a ≠ 0)
    (h : P+a=P ∨ P+a=Q ∨ P-a=P ∨ P-a=Q) :
    a=Q-P ∨ a=P-Q := by omega

#print axioms pair_slice_central
#print axioms pair_slice_gap
#print axioms collapsed_holes
#print axioms nested_pair_slice
#print axioms cut_avoids_pair
#print axioms concave_product_chord
#print axioms chord_backward_outside
#print axioms chord_forward_outside
#print axioms two_point_face
end PlanarLine54
