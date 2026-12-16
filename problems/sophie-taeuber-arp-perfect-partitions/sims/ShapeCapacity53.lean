import Lean

namespace ShapeCapacity53

-- Signed span/clip coordinates, so no positivity assumption on W_j.
def q (x y c d : Int) : Int := 2*x*y-c*c-d*d
def p (x1 y1 c1 d1 x2 y2 c2 d2 : Int) : Int :=
  x1*y2+x2*y1-c1*c2-d1*d2

-- The coefficient direction (b,-a) has zero short span if
-- y1=k*a, y2=k*b. Its negative norm is a sum of two squares.
theorem transverse_square (x1 x2 c1 c2 d1 d2 a b k : Int) :
    -(b*b*q x1 (k*a) c1 d1 + a*a*q x2 (k*b) c2 d2 -
      2*a*b*p x1 (k*a) c1 d1 x2 (k*b) c2 d2) =
      (b*c1-a*c2)^2+(b*d1-a*d2)^2 := by
  unfold q p
  grind

-- All three numerators are divisible by the common span gcd.
theorem span_divisibility (x1 x2 c1 c2 d1 d2 a b k : Int) :
    k ∣ q x1 (k*a) c1 d1+c1*c1+d1*d1 ∧
    k ∣ q x2 (k*b) c2 d2+c2*c2+d2*d2 ∧
    k ∣ p x1 (k*a) c1 d1 x2 (k*b) c2 d2+c1*c2+d1*d2 := by
  refine ⟨?_, ?_, ?_⟩
  · exact ⟨2*x1*a, by unfold q; grind⟩
  · exact ⟨2*x2*b, by unfold q; grind⟩
  · exact ⟨x1*b+x2*a, by unfold p; grind⟩

-- If the short spans are nonzero then simultaneous vanishing of the
-- first two numerators forces both long spans to vanish.
theorem zero_numerators (x1 x2 y1 y2 : Int)
    (hy1 : y1 ≠ 0) (hy2 : y2 ≠ 0)
    (h1 : 2*x1*y1=0) (h2 : 2*x2*y2=0) : x1=0 ∧ x2=0 := by
  constructor
  · rcases Int.mul_eq_zero.mp h1 with h | h
    · rcases Int.mul_eq_zero.mp h with h | h
      · omega
      · exact h
    · contradiction
  · rcases Int.mul_eq_zero.mp h2 with h | h
    · rcases Int.mul_eq_zero.mp h with h | h
      · omega
      · exact h
    · contradiction

-- Axis stratum: determinant is a quadratic residue modulo the
-- nonzero short span, with an explicit integer quotient.
theorem axis_det_residue (x1 x2 y a b c d : Int) :
    (a*d-b*c)^2 -
        (q x1 0 a b*q x2 y c d-(p x1 0 a b x2 y c d)^2) =
      y*(x1*x1*y-2*x1*(a*c+b*d)+2*x2*(a*a+b*b)) := by
  unfold q p
  grind

theorem axis_det_divisibility (x1 x2 y a b c d : Int) :
    y ∣ (a*d-b*c)^2 -
      (q x1 0 a b*q x2 y c d-(p x1 0 a b x2 y c d)^2) := by
  exact ⟨_, axis_det_residue x1 x2 y a b c d⟩

-- If the short-zero vector has zero clips, its polar product is
-- the product of its long span and the other short span.
theorem axis_null (x1 x2 y c d : Int) :
    p x1 0 0 0 x2 y c d=x1*y := by
  unfold p
  grind

-- Homothetic rank-one axis capacity: canonical polygon short span
-- is at most the square root of its area.
theorem canonical_short_area (x y c d : Int)
    (hxy : y ≤ x) (hy : 0 ≤ y) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hcd : c+d ≤ y) : y*y ≤ q x y c d := by
  have hyx := Int.mul_nonneg (show 0 ≤ x-y by omega) hy
  have hsum := Int.mul_nonneg (show 0 ≤ y-(c+d) by omega)
    (show 0 ≤ y+(c+d) by omega)
  have hprod := Int.mul_nonneg hc hd
  have h1 : (x-y)*y=x*y-y*y := by grind
  have h2 : (y-(c+d))*(y+(c+d))=y*y-c*c-c*d-c*d-d*d := by grind
  have h3 : q x y c d=x*y+x*y-c*c-d*d := by unfold q; grind
  omega

#print axioms transverse_square
#print axioms span_divisibility
#print axioms zero_numerators
#print axioms axis_det_residue
#print axioms axis_det_divisibility
#print axioms axis_null
#print axioms canonical_short_area

end ShapeCapacity53
