import Std
set_option autoImplicit false
set_option warningAsError true
namespace Anchor108

-- The two lower planes for a product on a rectangle.
theorem lower_plane (a b x y : Rat) (hx : a ≤ x) (hy : b ≤ y) :
    a*y+b*x-a*b ≤ x*y := by
  have h1 : 0 ≤ x-a := by grind
  have h2 : 0 ≤ y-b := by grind
  have h := Rat.mul_nonneg h1 h2
  grind

theorem upper_plane (a b x y : Rat) (hx : x ≤ a) (hy : y ≤ b) :
    a*y+b*x-a*b ≤ x*y := by
  have h1 : 0 ≤ a-x := by grind
  have h2 : 0 ≤ b-y := by grind
  have h := Rat.mul_nonneg h1 h2
  grind

-- The scalar tangent inequality underlying the diagonal PSD cut.
theorem tangent (a x t : Rat) (ha : 0 ≤ a) :
    2*a*t*x-a*t*t ≤ a*x*x := by
  have hs : 0 ≤ (x-t)*(x-t) := by
    rcases (Rat.le_total (a:=t) (b:=x)) with h|h
    · have h' : 0 ≤ x-t := by grind
      exact Rat.mul_nonneg h' h'
    · have h' : 0 ≤ t-x := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hp := Rat.mul_nonneg ha hs
  grind

-- A nonnegative Green weight times a bounded harmonic value.
theorem leak_envelope (a h H : Rat) (ha : 0 ≤ a) (hh : h ≤ H) :
    a*h ≤ a*H := Rat.mul_le_mul_of_nonneg_left hh ha

#print axioms lower_plane
#print axioms upper_plane
#print axioms tangent
#print axioms leak_envelope
end Anchor108
