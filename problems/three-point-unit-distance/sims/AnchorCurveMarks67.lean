import Std

-- Projected conic forced by the two tangent-plane restrictions.
def q67 (a b g u v s : Rat) : Rat := a*v*(s-v)+b*u*(s-u)+g*u*v

theorem anchor67_projected_conic_u (a b g v s : Rat) :
    q67 a b g s v s = v*((a+g)*s-a*v) := by unfold q67; grind

theorem anchor67_projected_conic_v (a b g u s : Rat) :
    q67 a b g u s s = u*((b+g)*s-b*u) := by unfold q67; grind

theorem anchor67_ratio_constant (a b u v s : Rat)
    (h : q67 a b 0 u v s=0) : a*v*(s-v) = -b*u*(s-u) := by unfold q67 at h; grind

-- Reflection of normalized cofactor pair, even and odd cases.
theorem anchor67_reflect_pair (A B a b h : Rat) :
    (A-a*h)*(B+b*h)-(A+a*h)*(B-b*h)=2*h*(A*b-B*a) ∧
    (A-a*h)*(B+b*h)+(A+a*h)*(B-b*h)=2*(A*B-a*b*h^2) := by grind

-- New local curve-occupancy multiplicity gives global n^4/M^5.
theorem anchor67_balance :
    (4:Rat)+24/79-9*(16/79)=196/79 ∧
    (4:Rat)-5*(24/79)=196/79 ∧
    (12:Rat)/5+2/5*(16/79)=196/79 ∧
    (77:Rat)/31-196/79=7/2449 ∧
    (206:Rat)/83-196/79=6/6557 := by grind

theorem anchor67_large_slack :
    (4:Rat)-7*(24/79)<196/79 ∧
    (4:Rat)-9*(24/79)<196/79 ∧
    (3:Rat)-4*(24/79)<196/79 ∧
    (4:Rat)+7/2*(7/10)-17*(24/79)<196/79 ∧
    (2:Rat)+7*(7/10)-17*(24/79)<196/79 ∧
    (2:Rat)+7/10-2*(24/79)<196/79 ∧
    (4:Rat)+5/2*(7/10)-17*(24/79)<196/79 ∧
    (3:Rat)+5*(7/10)-17*(24/79)<196/79 ∧
    (3:Rat)-3*(24/79)<196/79 ∧
    (3:Rat)-2*(24/79)<196/79 ∧
    (1:Rat)+7/10<196/79 ∧ (2:Rat)<196/79 := by
  repeat' apply And.intro
  all_goals grind

#print axioms anchor67_projected_conic_u
#print axioms anchor67_projected_conic_v
#print axioms anchor67_ratio_constant
#print axioms anchor67_reflect_pair
#print axioms anchor67_balance
#print axioms anchor67_large_slack
