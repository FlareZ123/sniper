import Std.Tactic

-- Polynomial identity after clearing the denominator 450*m in d and e.
def qpoly (h m K : Int) : Int :=
  2*(K*K-6480000*m)*h^4 +
  (84240000*m-360*K*m-3*K*K)*h^3 +
  (16200*m*m-181440000*m+450*K*m-6*K*K)*h^2 +
  (-16200*m*m+110160000*m-495*K*m+5*K*K)*h +
  68850*m*m+64800000*m+945*K*m+6*K*K

theorem half_quartic_identity (h m K : Int) :
  let den := 450*m
  let nd := (h-2)*(K*(h+1)-90*m)
  let dN := (2*h-3)*nd
  let eN := (h+1)*nd
  let sN := 2*dN-2*(h-2)*den
  let P := (h-2)*(h+1)*(h*h-4*h+5)*(2*h*h-5*h-2)
  m*(sN*eN-sN*den-eN*den)-64*P*den^2 =
    2*m*(h-2)*(h+1)*qpoly h m K := by
  simp [qpoly]
  grind

#print axioms half_quartic_identity
