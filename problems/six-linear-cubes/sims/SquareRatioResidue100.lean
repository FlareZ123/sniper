import Std

namespace SquareRatioResidue100

def G (r s : Int) := 1+s^2-r^2
def H (r s z : Int) := G r s*z^2+(s^2-r^2)*(1+s^2)*(1-r^2)

theorem residue_identity (r s z : Int) :
    8*(s^6-r^6)+G r s ^ 3+3*G r s*z^2 =
      1+3*H r s z+9*(s^6-r^6) := by
  unfold H G
  grind

theorem norm_identity (r s z : Int) :
    H r s z+1=(r^2+1)^2+G r s*(z^2+s^2-r^2*s^2)-3*r^2 := by
  unfold H G
  grind

theorem singular_linear_term (r u z : Int) :
    H r (1+u) z-2 =
      6*u + 7*u^2+4*u^3+u^4
      -(4+8*u+8*u^2+4*u^3+u^4)*r^2
      +(2+2*u+u^2)*r^4 + (2+2*u+u^2-r^2)*z^2 := by
  unfold H G
  grind

theorem constant_s (r z : Int) :
    (2-r^2)*(z^2+1-r^2)+(r^2+1)^2 =
      (2-r^2)*(z^2+r^2)+3*(1+r^4-r^2) := by grind

theorem common_slope_root :
    G (-1) 0 % 3 = 0 ∧ (((-1 : Int)^2+1)^2)%3=1 := by decide

theorem anisotropic_sum_two_squares : ∀ a b : Fin 3,
    (a.val^2+b.val^2)%3=0 → a=0 ∧ b=0 := by decide

end SquareRatioResidue100

#print axioms SquareRatioResidue100.residue_identity
#print axioms SquareRatioResidue100.norm_identity
#print axioms SquareRatioResidue100.singular_linear_term
#print axioms SquareRatioResidue100.constant_s
#print axioms SquareRatioResidue100.common_slope_root
#print axioms SquareRatioResidue100.anisotropic_sum_two_squares
