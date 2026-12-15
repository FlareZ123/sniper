import Std

/-! Division-free companion-matrix identities for finite fringe moments.
The full binary-form algorithm and complexity proof are in the manuscript. -/
namespace FringeDivisionFree93
open Lean.Grind
section Ring
variable {R : Type u} [CommRing R]

theorem state_step_top (b q x y : R) :
    q*(x+q*y)+b*y = b*y+q*(x+q*y) := by grind

theorem state_step_right (b q x y : R) :
    q*(b*y)+b*x = b*(x+q*y) := by grind

theorem state_square_top (b q x y : R) :
    (x+q*y)^2+b*y^2 = (x^2+b*y^2)+q*(2*x*y+q*y^2) := by grind

theorem state_square_right (b q x y : R) :
    (x+q*y)*(b*y)+(b*y)*x = b*(2*x*y+q*y^2) := by grind

theorem state_square_bottom (q x y : R) :
    y*(x+q*y)+x*y = 2*x*y+q*y^2 := by grind

theorem recurrence_quadratic (b q x y c d e : R) (h : e=b*c+q*d) :
    c*(x^2+b*y^2)+d*(2*x*y+q*y^2) = c*x^2+2*d*x*y+e*y^2 := by
  rw [h]
  grind

theorem binary_form_step (c0 c1 c2 a b c d x y : R) :
    c0*(a*x+b*y)^2+c1*(a*x+b*y)*(c*x+d*y)+c2*(c*x+d*y)^2 =
      (c0*a^2+c1*a*c+c2*c^2)*x^2+
      (2*c0*a*b+c1*(a*d+b*c)+2*c2*c*d)*x*y+
      (c0*b^2+c1*b*d+c2*d^2)*y^2 := by grind

end Ring

#print axioms state_step_top
#print axioms state_step_right
#print axioms state_square_top
#print axioms state_square_right
#print axioms state_square_bottom
#print axioms recurrence_quadratic
#print axioms binary_form_step
end FringeDivisionFree93
