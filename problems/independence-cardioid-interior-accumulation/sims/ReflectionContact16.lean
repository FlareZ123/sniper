import Std
set_option warningAsError true
open Lean.Grind
namespace ReflectionContact16
variable {F : Type} [Field F]

def g (t w : F) : F := 1+t/w

theorem reflect_inverse (t w : F) (ht : t ≠ 0) (hw : w ≠ 0) :
    g t (1-g t w)=1-w := by
  unfold g
  grind

theorem reflected_contact (a b l : F) (hb : b ≠ 0) (h : a*b = -l) :
    1+l/b=1-a := by grind

theorem inverse_contact (a b l : F) (hb : b ≠ 0) (h : 1+l/b=1-a) :
    a*b = -l := by grind

theorem mobius_difference (A B x y r : F) (hx : x-r ≠ 0) (hy : y-r ≠ 0) :
    (A+B/(x-r))-(A+B/(y-r))=B*(y-x)/((x-r)*(y-r)) := by grind

theorem reciprocal_derivatives (B x r : F) (hB : B ≠ 0) (hx : x-r ≠ 0) :
    (-B/((x-r)*(x-r)))*(-B/((B/(x-r))*(B/(x-r))))=1 := by grind

-- A path's log-activity response is its one-slot derivative times the
-- bottom cavity's occupied-ratio value. The next derivative multiplies it.
theorem susceptibility_step (t w h u : F) (_hw : w ≠ 0) :
    (-t/(w*w))*(h*u) = ((-t/(w*w))*h)*u := by grind

variable [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

theorem not_both_contract (a b : F) (_ha : 0 ≤ a) (hb : 0 ≤ b) (h : a*b=1) :
    1 ≤ a ∨ 1 ≤ b := by
  by_cases ha1 : 1 ≤ a
  · exact Or.inl ha1
  · by_cases hb1 : 1 ≤ b
    · exact Or.inr hb1
    · have ha2 : a < 1 := by grind
      have hb0 : 0 < b := by grind
      have hh := OrderedRing.mul_lt_mul_of_pos_right ha2 hb0
      grind

theorem block_margin (m d eps B : F) (_he : 0 < eps) (hd : eps < d) (hB : B ≤ (d-eps)*(d-eps)/4)
    (hm : d-eps ≤ m) : B ≤ m*m/4 := by
  have hp : 0 ≤ d-eps := by grind
  have hmp : 0 ≤ m := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hm hp
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hm hmp
  grind

#print axioms reflect_inverse
#print axioms reflected_contact
#print axioms inverse_contact
#print axioms mobius_difference
#print axioms reciprocal_derivatives
#print axioms susceptibility_step
#print axioms not_both_contract
#print axioms block_margin
end ReflectionContact16
