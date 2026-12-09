import Std

/- Scalar algebra for the projective simplex capacity theorem. The convex-order,
   integration and weak-compactness arguments remain analytic. -/
namespace SimplexProjectiveAgent18

theorem perspectiveBarycenter (t HA HB H XA XB xA xB wa wb : Rat)
    (hH : H=t*HA+(1-t)*HB)
    (hWA : wa*H=t*HA) (hWB : wb*H=(1-t)*HB)
    (hA : xA*HA=XA) (hB : xB*HB=XB) :
    wa*H+wb*H=H ∧ H*(wa*xA+wb*xB)=t*XA+(1-t)*XB := by grind

theorem projectiveH (t s Rp g H : Rat)
    (hg : g=s+Rp*(1-s)) (ht : t*g=s)
    (hH : H*Rp=t*Rp+(1-t)) : H*Rp*g=Rp := by grind

theorem twoFacetB (r v W Rp c : Rat)
    (hv : v=1-W) (hRp : Rp*(1+(r-1)*W)=r)
    (hc : r*c=r-1) : Rp*r*(1-c*v)=r := by grind

theorem derivativeGap (n Sder Pder I J K : Rat)
    (hS : Sder=n+1-(n+2)*I)
    (hP : Pder=(n+1)*(1-J)) (hK : K=Pder-Sder) :
    K=(n+2)*I-(n+1)*J := by grind

theorem manyDerivativeGap (n k Sder Pder I J K : Rat)
    (hS : Sder=n+3-k-(n+2)*I)
    (hP : Pder=n+3-k-(n+1)*J) (hK : K=Pder-Sder) :
    K=(n+2)*I-(n+1)*J := by grind

theorem coefficientMatch (d K A B R q hSq : Rat)
    (hA : (d+2)*A=K) (hB : B=(d+1)*R)
    (hh : hSq=4*A*B*q) :
    (d+2)*hSq=4*K*(d+1)*R*q := by grind

theorem medialCenter (k mi qi : Rat) (hqi : qi=1-(k-1)*mi) :
    qi+(k-1)*mi=1 := by grind

theorem affineReconstruct (k S Ai L : Rat)
    (hL : L=S-(k-1)*Ai) : S-L=(k-1)*Ai := by grind

theorem scalarSquare (d lambda L K : Rat)
    (hK : 4*(d+1)*K=d+2) :
    4*(d+1)*(d+2)*K - 4*lambda*(d+2)*L+4*lambda*lambda*L*L =
    (2*lambda*L-(d+2))*(2*lambda*L-(d+2)) := by grind

#print axioms perspectiveBarycenter
#print axioms projectiveH
#print axioms twoFacetB
#print axioms derivativeGap
#print axioms manyDerivativeGap
#print axioms coefficientMatch
#print axioms medialCenter
#print axioms affineReconstruct
#print axioms scalarSquare
end SimplexProjectiveAgent18
