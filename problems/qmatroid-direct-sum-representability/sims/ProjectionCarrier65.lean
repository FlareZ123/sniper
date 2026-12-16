import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Algebraic core of the two-projection-line carrier filter. The paper
uses the ordinary finite-dimensional subspace dimension theorem and exact
finite enumeration; those are not formalized here. -/
namespace ProjectionCarrier65
variable {K : Type} [Field K]

def carrier2 (F W : K → Prop) (c d x : K) : Prop :=
  ∃ w, W w ∧ ∃ a b, F a ∧ F b ∧ x = w + a*c + b*d

theorem first_plane (F W : K → Prop) (c d x a b : K)
    (ha : F a) (hb : F b) (h0 : F 0) (hx : W x)
    (hsmul : ∀ s z, F s → W z → W (s*z)) :
    carrier2 F W c d (a*x+b*c) := by
  refine ⟨a*x, hsmul _ _ ha hx, b, 0, hb, h0, ?_⟩
  grind

theorem second_plane (F W : K → Prop) (c d t x y a b : K)
    (ha : F a) (hb : F b) (h0 : F 0) (hx : W (t*x))
    (hd : d = t*y)
    (hsmul : ∀ s z, F s → W z → W (s*z)) :
    carrier2 F W c d (t*(a*x+b*y)) := by
  refine ⟨a*(t*x), hsmul _ _ ha hx, 0, b, h0, hb, ?_⟩
  grind

-- The third projected line is the sum of the first two. Its discrepancy
-- from the first two outside basis vectors is entirely in the base field.
theorem third_plane (F W : K → Prop) (ω t x y1 y2 y3 a b : K)
    (ha : F a) (hb : F b)
    (hx : W ((1+t)*x))
    (hy : W ((1+t)*y3-y1-t*y2))
    (hadd : ∀ x y, W x → W y → W (x+y))
    (hsmul : ∀ s z, F s → W z → W (s*z)) :
    carrier2 F W (ω+y1) (t*(ω+y2)) ((1+t)*(a*x+b*(ω+y3))) := by
  refine ⟨a*((1+t)*x)+b*((1+t)*y3-y1-t*y2),
    hadd _ _ (hsmul _ _ ha hx) (hsmul _ _ hb hy), b, b, hb, hb, ?_⟩
  grind

theorem solve_linear (A D t : K) (hD : D ≠ 0) (h : A+t*D = 0) :
    t = (-A)*D⁻¹ := by
  grind

theorem binary_budget (h : Nat) (hh : h ≤ 4) :
    h ≤ 4 ∧ 7 < 2*4 ∧ 4+1 ≤ 5 ∧ 3+2 ≤ 5 := by omega

end ProjectionCarrier65
#print axioms ProjectionCarrier65.first_plane
#print axioms ProjectionCarrier65.second_plane
#print axioms ProjectionCarrier65.third_plane
#print axioms ProjectionCarrier65.solve_linear
#print axioms ProjectionCarrier65.binary_budget
