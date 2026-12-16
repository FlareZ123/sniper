import Std
open Lean.Grind Std
namespace LevelSquareEverySide3

variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- A pair of opposite boundary vertices of a fitting square forces the
-- maximal inscribed endpoint. Coordinates are in the orthonormal side basis.
theorem opposite_boundary_endpoint (x y t : R) (ht : 0 < t)
    (hpp : (x+t)^2+(y+t)^2 = 1)
    (hmm : (x-t)^2+(y-t)^2 = 1)
    (hpm : (x+t)^2+(y-t)^2 ≤ 1)
    (hmp : (x-t)^2+(y+t)^2 ≤ 1) : x = 0 ∧ y = 0 ∧ 2*t*t = 1 := by
  have hsum : t*(x+y) = 0 := by grind
  have hbase : x*x+y*y+2*t*t = 1 := by grind
  have hdiff : t*(x-y) = 0 := by grind
  have hx : x = 0 := by grind
  have hy : y = 0 := by grind
  grind

-- A side of length d joining two different alternating-strip lattice lines
-- at horizontal distance d, or joining the same line, must be axial.
theorem lattice_edge_axial (a b d : R) (_hd : 0 < d)
    (h : a*a+b*b=d*d) (hx : a=0 ∨ a=d ∨ a= -d) : a=0 ∨ b=0 := by
  rcases hx with hz | hp | hm
  · exact Or.inl hz
  · right; grind
  · right; grind

-- Intervals of width d of the same sign but not identical have a full
-- opposite-sign strip between them; their open points cannot be adjacent.
theorem separated_strips (d l r x y : R) (_hd : 0 < d)
    (hl : l < x ∧ x < l+d) (hr : r < y ∧ y < r+d)
    (hsep : l+2*d ≤ r) : d < y-x := by grind

-- The horizontal span of a rotated square is at least its side length.
theorem square_span (a b d : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (_hd : 0 < d)
    (hn : a*a+b*b=d*d) : d ≤ a+b := by
  have hprod : 0 ≤ a*b := OrderedRing.mul_nonneg ha hb
  apply Classical.byContradiction
  intro hnlt
  have h1 : 0 < d-(a+b) := by grind
  have h2 : 0 < d+a+b := by grind
  have hpos : 0 < (d-(a+b))*(d+a+b) := OrderedRing.mul_pos h1 h2
  grind

theorem no_single_strip_square (l x a b d : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hd : 0 < d) (hn : a*a+b*b=d*d) (hlo : l < x)
    (hhi : x+a+b < l+d) : False := by
  have hs := square_span a b d ha hb hd hn
  grind

-- The weighted row limit used in the perturbation argument. The two
-- first-order shifts have opposite slopes, so the common height depends
-- only on the sum of the two nodal-line perturbations.
theorem weighted_row_identity (A B s u p q k : R)
    (hl : k=A*(s*u+p)) (hr : k=B*(-s*u+q)) :
    (A+B)*k=A*B*(p+q) := by grind

theorem weighted_row_boundary (A B s u p q k : R)
    (hl : k=A*(s*u+p)) (hr : k=B*(-s*u+q))
    (hz : A=0 ∨ B=0) : k=0 := by
  rcases hz with h | h <;> grind

-- No issue at an endpoint where exactly one disk factor is zero:
-- nonnegative factors with one strictly positive give a nonzero denominator.
theorem row_denominator (A B : R) (ha : 0 ≤ A) (hb : 0 ≤ B)
    (h : 0 < A ∨ 0 < B) : 0 < A+B := by
  rcases h with hp | hp <;> grind

-- This is the exact algebraic use of a d-periodic function in the
-- prescribed-shift construction; existence and smoothness are analytic.
theorem shift_increment (d M y a b : R) (hperiod : b=a) :
    (y+d+M-2*M*b)-(y+M-2*M*a)=d := by grind

theorem strict_increment_survives_approx (d u v U V : R) (hd : 0 < d)
    (h : v-u=d) (h1 : -d/4 ≤ U-u ∧ U-u ≤ d/4)
    (h2 : -d/4 ≤ V-v ∧ V-v ≤ d/4) : U < V := by grind

-- Algebra of the direct antipodal-pair reconstruction of A52.
def cubic (x y : R) := x*(1-x*x-y*y)

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem antipodal_difference (x y a b : R) :
    cubic (x+a) (y+b)-cubic (x-a) (y-b) =
      2*((1-x*x-y*y-a*a-b*b)*a-2*x*(x*a+y*b)) := by
  unfold cubic
  grind

theorem axial_cubic_common (x t T : R) (h : 3*x*x+T=1) :
    (x+t)*(1-x*x-T-2*x*t)=2*x*(x*x-t*t) ∧
    (x-t)*(1-x*x-T+2*x*t)=2*x*(x*x-t*t) := by
  constructor <;> grind

#print axioms opposite_boundary_endpoint
#print axioms lattice_edge_axial
#print axioms separated_strips
#print axioms square_span
#print axioms no_single_strip_square
#print axioms weighted_row_identity
#print axioms weighted_row_boundary
#print axioms row_denominator
#print axioms shift_increment
#print axioms strict_increment_survives_approx
#print axioms antipodal_difference
#print axioms axial_cubic_common
end LevelSquareEverySide3
