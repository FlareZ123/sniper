import Std
namespace PureQuartic99
-- In the diagonal S2 chart the linear-factor cross coefficient yields
-- the indicated identity; this lemma checks the discriminant algebra.
theorem discriminant (r s N t U V A2 D : Int)
    (hv : V = N*t-r*U) (huv : U*V = 2*A2*s)
    (hA : A2 = 3*N*N-5) (hD : D = V-r*U) :
    D*D = (t*t-24*r*s)*N*N+40*r*s := by
  subst D V
  grind

-- Useful bounded gcd combinations; N=2H in the manuscript.
theorem center_gcd_identity (N : Int) :
    (3*N*N-5)-3*(N*N-5)=10 := by grind
theorem diag_gcd_identity (D E lam N r s t : Int)
    (h : 4*D*D=E*E*(lam*N*N+40*r*s))
    (hl : lam=t*t-24*r*s) :
    12*D*D-E*E*lam*(3*N*N-5)=5*E*E*t*t := by
  grind

-- For t=0, after the scalar comparison gives theta^2=16*r*alpha,
-- the completed square of Q has a nonzero constant modulo its M coefficient.
theorem centered_square (a2 c4 N alpha r theta A2 : Int)
    (ha : 2*r*a2=N*theta)
    (hTheta : theta*theta=16*r*alpha)
    (hc : 2*r*c4=2*A2*alpha-r*a2*a2)
    (hA : A2=3*N*N-5) :
    r*r*(a2*a2-4*c4)=20*r*alpha := by
  grind

theorem theta_comparison (r a theta gamma : Int)
    (h1 : theta*(24*r*a-theta*theta) = -32*r*r*gamma)
    (h2 : theta*a = -4*r*gamma) :
    theta*(16*r*a-theta*theta)=0 := by grind

-- Agent37's exact factorization after denominator clearing.
theorem coefficient_factor (r s N t u : Int)
    (h : 2*r*u*u-N*t*u+(3*N*N-5)*s=0) :
    u*(2*r*u-N*t)=s*(5-3*N*N) := by grind

#print axioms discriminant
#print axioms center_gcd_identity
#print axioms diag_gcd_identity
#print axioms centered_square
#print axioms theta_comparison
#print axioms coefficient_factor
end PureQuartic99
