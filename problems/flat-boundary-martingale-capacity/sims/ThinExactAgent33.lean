import Std

namespace ThinExactAgent33

-- These are the algebraic identities used in the real proof. Rat is only
-- an exact symbolic arithmetic domain; no rational root of the cubic is asserted.
theorem dual_balance (l P W D : Rat)
    (hl : l*l*l-6*l*l+2=0)
    (hW : W=P*P+l*P+2*l) (hD : D=P+l/2) :
    l*((D+1)*D-(P*P/2+P*l/2+l*l/6)) =
      (l*(W+2*P)-1)/2+1/3 := by grind

theorem residual_mass (l P W : Rat)
    (hW : W=P*P+l*P+2*l) :
    P*P/2+l*P/2-1-(P-1) = W/2-(P+l) := by grind

theorem frontier_identity (l P W D q d C : Rat)
    (hW : W=P*P+l*P+2*l) (hD : D=P+l/2)
    (hq : q*W=1) (hd : d=q*(D+1)) (hC : C=1+2*l-l*l/4) :
    d*d=q*(1+2*d)-C*q*q := by grind

theorem moment_balance (l : Rat) (h : l*l*l-6*l*l+2=0) :
    l*l*l/12-l+2/3 = (l-1)*(l-1)/2 := by grind

theorem residual_strip (l P u : Rat)
    (hl : 5<=l) (hP : 20<=P) (hu : 0<=u) (hu1 : u<=1) :
    2*(1-u)+3*u+u/10 <= l/2+u := by grind

#print axioms dual_balance
#print axioms residual_mass
#print axioms frontier_identity
#print axioms moment_balance
#print axioms residual_strip
end ThinExactAgent33
