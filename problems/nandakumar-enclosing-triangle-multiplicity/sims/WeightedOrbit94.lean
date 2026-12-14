import Std.Tactic

/-! Algebraic derivative checks for the common normalized support ODE.
The real analytic powers, ODE, and strict convexity are proved in prose. -/
namespace WeightedOrbit94
open Lean.Grind
variable {F : Type} [Field F]

theorem weightedChain (w0 w1 w2 d0 d1 d2 H0 H1 H2
    v0 v1 v2 J0 J1 J2 k : F)
    (h0 : w0*J0=v0*(d0*(H0+H1)-d2*(H2+H0)+k*(d2-d0)))
    (h1 : w1*J1=v1*(d1*(H1+H2)-d0*(H0+H1)+k*(d0-d1)))
    (h2 : w2*J2=v2*(d2*(H2+H0)-d1*(H1+H2)+k*(d1-d2))) :
    w0*J0+w1*J1+w2*J2+d0*(H0+H1)*(v1-v0)+
      d1*(H1+H2)*(v2-v1)+d2*(H2+H0)*(v0-v2)=
      k*(d0*(v1-v0)+d1*(v2-v1)+d2*(v0-v2)) := by grind

-- At lambda=1/2, normalizing P by sqrt(S) gives twice sqrt(area).
theorem areaNormalization (P S A q : F) (hp : P*P=4*S*A)
    (hq : q*q*S=P*P) (hs : S ≠ 0) : q*q=4*A := by grind

#print axioms weightedChain
#print axioms areaNormalization
end WeightedOrbit94
