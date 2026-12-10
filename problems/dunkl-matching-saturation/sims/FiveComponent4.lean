import Std
namespace FiveComponent4
set_option maxHeartbeats 3000000
section Ring
variable {R : Type} [Lean.Grind.CommRing R]
def polar (a b c d e f g h : R) : R := a*h+d*e-b*g-c*f
theorem polarEntries (a b c d e f g h : R) :
  a*h-b*g+e*d-f*c = polar a b c d e f g h ∧
  -a*f+b*e-e*b+f*a = 0 ∧
  c*h-d*g+g*d-h*c = 0 ∧
  -c*f+d*e-g*b+h*a = polar a b c d e f g h := by
  simp [polar]
  grind
theorem rankOnePolar (a b c d x y z w : R) :
  polar (a*c) (a*d) (b*c) (b*d) (x*z) (x*w) (y*z) (y*w) =
  (a*y-b*x)*(c*w-d*z) := by
  simp [polar]
  grind
theorem veroneseMinor (a b c d e f : R) :
  a*a*(c*d*f*f-d*d*e*f) - c*c*(a*b*f*f-b*b*e*f) +
  e*e*(a*b*d*d-b*b*c*d) = (a*d-b*c)*(a*f-b*e)*(c*f-d*e) := by grind
theorem symmetricSlice (a b c d x y : R) :
  (a*y-b*x)*(c*y-d*x) = a*c*y*y-(a*d+b*c)*x*y+b*d*x*x := by grind
end Ring
#print axioms polarEntries
#print axioms rankOnePolar
#print axioms veroneseMinor
#print axioms symmetricSlice
end FiveComponent4
