import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace LayerFactor41
variable {R : Type} [CommRing R]
-- In the k-th layer u = r^k, modulo r^(k+1), the higher coefficient
-- appears linearly and only against the other constant terms.
theorem highestLayer (a b c d x y r u : R)
    (hur : u*r=0) (huu : u*u=0) :
    (a+r*b+u*x)*(c+r*d+u*y) =
      (a+r*b)*(c+r*d)+u*(x*c+a*y) := by grind
-- A second factor can be multiplied into a known constant-plus-r term.
theorem constantPart (a b c d r : R) :
    (a+r*b)*(c+r*d) = a*c+r*(a*d+b*c+r*b*d) := by grind
#print axioms highestLayer
#print axioms constantPart
end LayerFactor41
