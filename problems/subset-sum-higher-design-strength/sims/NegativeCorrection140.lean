import Lean

namespace NegativeCorrection140

theorem quadratic_residual (r ell e s h C L F Q B G : Int)
    (hC : C=4*e-2*s) (hL : L=2*s-e)
    (hF : F=s*(r-ell)-h) (hQ : ell*Q=r*r-F)
    (hB : B = -12*ell*s*s+s*(24*e*ell+18*ell*ell-12*h)-12*e*ell*ell+16*h*ell)
    (hG : G = 12*s*s*ell*ell+s*(-30*e*ell*ell-2*ell^3+24*h*ell)
          +e*ell^3-32*e*h*ell+12*h*h-2*h*ell*ell) :
    12*h*r*r+B*r+G =
      ell*((C*r+L*ell+2*h)*(8*r-ell-2*s)-(8*C*ell-12*h)*Q) := by
  grind

theorem resonance_residual (ell e s h : Int) :
    (12*s*s*ell*ell+s*(-30*e*ell*ell-2*ell^3+24*h*ell)
      +e*ell^3-32*e*h*ell+12*h*h-2*h*ell*ell)
    +ell*(-12*ell*s*s+s*(24*e*ell+18*ell*ell-12*h)-12*e*ell*ell+16*h*ell)
    +12*h*ell*ell =
      2*ell*s*(-3*e*ell+8*ell*ell+6*h)-11*e*ell^3-32*e*h*ell+12*h*h+26*h*ell*ell := by
  grind

theorem endpoint_coefficient (j : Int) :
    -18*j*(2*j-1)+108*j-12*(2*j-1) = -6*(6*j*j-17*j-2) := by
  grind

theorem shifted_margin (t : Int) :
    176*(3+t)^2-508*(3+t)-60 = 548*t+176*t*t := by
  grind

#print axioms quadratic_residual
#print axioms resonance_residual
#print axioms endpoint_coefficient
#print axioms shifted_margin

end NegativeCorrection140
