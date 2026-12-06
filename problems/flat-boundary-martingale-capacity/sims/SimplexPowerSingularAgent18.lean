import Std

namespace SimplexPowerSingularAgent18

theorem moment_identity (S Q R h2 h3 e2 : Rat)
    (hh2 : 2*h2 = S*S+Q)
    (hh3 : 6*h3 = S*S*S+3*S*Q+2*R)
    (he : 2*e2 = S*S-Q) :
    3*S*h3 - 2*h2*h2 = Q*e2 + S*R := by
  grind

theorem weighted_identity (S Q R h2 h3 e2 a A1 A2 : Rat)
    (hm : 3*S*h3-2*h2*h2 = Q*e2+S*R)
    (ha1 : e2*A1 = a*S*h2)
    (ha2 : e2*A2 = a*(Q*e2+S*R)) :
    e2*(h2*S*A2) = e2*A1*(3*S*h3-2*h2*h2) := by
  grind

theorem weighted_identity_cancel (S h2 h3 e2 A1 A2 : Rat)
    (he : e2 ≠ 0)
    (h : e2*(h2*S*A2) = e2*A1*(3*S*h3-2*h2*h2)) :
    h2*(h2*A1-S*A2) = 3*A1*(h2*h2-S*h3) := by
  grind

theorem hinge_square (lambda R : Rat) :
    24*lambda*(R/2-lambda*R*R/6) = 9-(2*lambda*R-3)*(2*lambda*R-3) := by
  grind

theorem gamma_identity (K Q J c h2 : Rat)
    (hh : 3*J*h2 = 8*K*Q*c) :
    8*K*Q*c = 3*J*h2 := by
  grind

#print axioms moment_identity
#print axioms weighted_identity
#print axioms weighted_identity_cancel
#print axioms hinge_square
#print axioms gamma_identity

end SimplexPowerSingularAgent18
