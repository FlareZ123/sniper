import Std
namespace PrismLayers4
set_option maxHeartbeats 2000000
section Ring
variable {R : Type} [Lean.Grind.CommRing R]
def f (a b c d : R) : R := (a-b)*(c-d)
def g (a b c d : R) : R := (a-d)*(b-c)
def h (a b c A B C : R) : R :=
  -a*b*A*C+a*b*B*C+a*c*A*B-a*c*B*C-b*c*A*B+b*c*A*C
theorem tripleBoundary (a b c d A B C D : R) :
  f a b c d * g A B C D - g a b c d * f A B C D =
  h a b c A B C - h a b d A B D + h a c d A C D - h b c d B C D := by
  simp [f,g,h]
  grind
theorem localKernel (a b c d : R) (h1 : a=0) (h2 : d=0)
    (h3 : a-b-c+d=0) : a=0 ∧ d=0 ∧ c = -b := by grind
end Ring
#print axioms tripleBoundary
#print axioms localKernel
end PrismLayers4
