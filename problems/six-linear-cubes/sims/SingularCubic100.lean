import Std

namespace SingularCubic100

-- Coefficient identities after the two moment equations factor through q and f.
theorem projected_cube (B f Q L k lam z : Int)
    (hq : 3*Q = 2*k*f) (hl : 3*L = lam*f) :
    B - 3*z*L + 3*z^2*Q - z^3*f = B-z*(z^2-2*k*z+lam)*f := by
  calc
    B - 3*z*L + 3*z^2*Q - z^3*f = B-z*(3*L)+z^2*(3*Q)-z^3*f := by grind
    _ = B-z*(z^2-2*k*z+lam)*f := by rw [hl,hq]; grind

theorem projected_polar (q k lam z : Int) :
    lam*q-2*z*(k*q)+z^2*q = q*(z^2-2*k*z+lam) := by grind

theorem complete_square (k lam z : Int) :
    z^2-2*k*z+lam = (z-k)^2-(k^2-lam) := by grind

theorem e3_zero_sum (a b c : Int) :
    a*b*c+a*b*(-a-b-c)+a*c*(-a-b-c)+b*c*(-a-b-c) =
    -(a+b)*(a+c)*(b+c) := by grind

theorem newton_four (a b c d : Int) :
    a^3+b^3+c^3+d^3 =
    (a+b+c+d)^3 - 3*(a+b+c+d)*(a*b+a*c+a*d+b*c+b*d+c*d) +
      3*(a*b*c+a*b*d+a*c*d+b*c*d) := by grind

def triplePattern (a b c d : Fin 3) : Bool :=
    let xs := [a,b,c,d]
    (xs.count 0 == 1) && ((xs.count 1 == 3) || (xs.count 2 == 3))

theorem isotropic_pattern : ∀ a b c d : Fin 3,
    (a.val+b.val+c.val+d.val)%3=0 →
    (a.val^2+b.val^2+c.val^2+d.val^2)%3=0 →
    ¬ (a=0 ∧ b=0 ∧ c=0 ∧ d=0) →
    triplePattern a b c d = true := by decide

theorem paired_isotropic : ∀ a b : Fin 3,
    (2*(a.val^2+b.val^2))%3=0 → a=0 ∧ b=0 := by decide

end SingularCubic100

#print axioms SingularCubic100.projected_cube
#print axioms SingularCubic100.projected_polar
#print axioms SingularCubic100.complete_square
#print axioms SingularCubic100.e3_zero_sum
#print axioms SingularCubic100.newton_four
#print axioms SingularCubic100.isotropic_pattern
#print axioms SingularCubic100.paired_isotropic
