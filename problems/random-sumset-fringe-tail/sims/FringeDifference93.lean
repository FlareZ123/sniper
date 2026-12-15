import Std
namespace FringeDifference93
open Lean.Grind

section Ring
variable {R : Type u} [CommRing R]

theorem parity_determinant_left (delta x y : R)
    (h1 : (1+delta)*x+(1-delta)*y=0)
    (h2 : (1-delta)*x+(1+delta)*y=0) :
    4*delta*x=0 := by
  have h3 : (1+delta)*((1+delta)*x+(1-delta)*y)=0 := by rw [h1]; grind
  have h4 : (1-delta)*((1-delta)*x+(1+delta)*y)=0 := by rw [h2]; grind
  grind (splits := 0)

theorem parity_determinant_right (delta x y : R)
    (h1 : (1+delta)*x+(1-delta)*y=0)
    (h2 : (1-delta)*x+(1+delta)*y=0) :
    4*delta*y=0 := by
  exact parity_determinant_left delta y x (by grind) (by grind)

theorem parity_pair_common (B E C D x y : R) :
    1-C*D+(B-E*C)*x+(E-B*D)*y =
    1-C*D+((-B)-(-E)*C)*(-x)+((-E)-(-B)*D)*(-y) := by grind

theorem pair_ratio_cleared (a b z h : R) :
    (1+b)*h*(1-b)=(1-b)*h*(1+b) := by grind

end Ring

theorem weight_identity (a c d : Nat) :
    (a+2*d)+2*c = a+2*(c+d) := by omega

#print axioms parity_determinant_left
#print axioms parity_determinant_right
#print axioms parity_pair_common
#print axioms pair_ratio_cleared
#print axioms weight_identity
end FringeDifference93
