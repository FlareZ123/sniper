import Std

-- Polynomial identities supporting the proof; geometry and real analysis are not formalized.

theorem mixedBB (t w z v h : Rat) :
  let D := 1 + t*w
  let E := 1 + t*z
  let Q := t*v + h
  D*E*(D+E-2*Q-1)+Q^2 =
    D*E*(D+E-1) - 2*D*E*t*v + (t*v)^2 + h^2 +
      2*(t*v-D*E)*h := by
  dsimp
  grind

theorem nonzeroRadicalCoefficient (w z v : Rat) :
  2*((0:Rat)*v-(1+0*w)*(1+0*z)) = -2 := by grind

theorem planeMembership (W k A d2 r2 q2 dz : Rat)
    (hW : W = d2-r2) :
    W*(A+k)-2*k*dz+k*q2 = W*A+k*(d2-r2-2*dz+q2) := by grind

theorem mixedAA (t w z h r : Rat) :
    (1+t*w)*(1+t*z) - (1+t*(h-r)) =
      t*(w+z-h+r)+t^2*w*z := by grind

theorem normExpansion (W k r d2 : Rat) (hW : W = d2-r) :
    W^2 - 4*W*k^2 + 4*k^2*d2 = W^2+4*k^2*r := by grind

#print axioms mixedBB
#print axioms nonzeroRadicalCoefficient
#print axioms planeMembership
#print axioms mixedAA
#print axioms normExpansion
