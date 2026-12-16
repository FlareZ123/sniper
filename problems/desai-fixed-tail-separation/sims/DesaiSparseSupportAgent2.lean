import Std

namespace DesaiSparseSupportAgent2

theorem base_dependence (e r v v4 : Rat) :
    let alpha := -e*e/8+e/8+r/6-1/12
    alpha^2*4*v/27-alpha*(2*r*v/81-v/54+v4/6561+e*v/54-e*e*v/54)
      = alpha*(v/162-v4/6561) := by grind

theorem residual_linearization (A B0 alpha S X D : Rat)
    (h : A*S*S+(B0+alpha*X)*S+alpha*alpha*D=0) :
    A*S*S+B0*S = -alpha*(X*S+alpha*D) := by grind

theorem quotient_refinement (W S Q rem V alpha D : Rat)
    (hw : W=Q*S+rem) (h : W+(V-Q)*S+alpha*D=0) :
    V*S+rem = -alpha*D := by grind

theorem frozen_identity (A B0 alpha S W Q rem V D : Rat)
    (hW : alpha*W=A*S*S+B0*S) (hw : W=Q*S+rem)
    (hd : V*S+rem = -alpha*D) :
    A*S*S+(B0+alpha*(V-Q))*S+alpha*alpha*D=0 := by grind

theorem quadratic_in_shift (A B T U : Rat) :
    A*(T+U)^2+B*(T+U)=A*U^2+(2*A*T+B)*U+(A*T*T+B*T) := by grind

theorem length_deviation (k j g g0 h W : Rat)
    (hg : W=2*k*2187*g) :
    (W-2*k*2187*g0-j*2187*h)/2187=2*k*(g-g0)-j*h := by grind

theorem sign_margin_23 : (3/2:Rat)*32^4/2^32+6*3*32^2/2^32<12 := by grind
theorem sign_margin_35 : (3/2:Rat)*32^4/2^32+(14034/605)*3*32^2/2^32<28068/605 := by grind
theorem sign_margin_57 : (3/2:Rat)*32^4/2^32+(43177582255/9677621624)*3*32^2/2^32<20159645940/1209702703 := by grind

end DesaiSparseSupportAgent2
#print axioms DesaiSparseSupportAgent2.base_dependence
#print axioms DesaiSparseSupportAgent2.residual_linearization
#print axioms DesaiSparseSupportAgent2.quotient_refinement
#print axioms DesaiSparseSupportAgent2.frozen_identity
#print axioms DesaiSparseSupportAgent2.quadratic_in_shift
#print axioms DesaiSparseSupportAgent2.length_deviation
#print axioms DesaiSparseSupportAgent2.sign_margin_23
#print axioms DesaiSparseSupportAgent2.sign_margin_35
#print axioms DesaiSparseSupportAgent2.sign_margin_57
