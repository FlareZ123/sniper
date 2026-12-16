import Std
namespace CornerLift87

theorem even_degree (h : Nat) (hh : 1 <= h) :
    let e := 2*h
    let r := h-1
    let d := h+1
    let j := h+1
    r+d=e ∧ j<=d ∧ 2*(e+1)+j=r+4*d := by omega

theorem odd_degree (h : Nat) :
    let e := 2*h+1
    let r := h
    let d := h+1
    let j := h
    r+d=e ∧ j<=d ∧ 2*(e+1)+j=r+4*d := by omega

theorem semigroup_lift (s u v e : Nat) (_hs : 1<=s)
    (huv : 1<=u+v) (he : e+2=(s+3)*u+3*v) :
    let r := 3*u+2*v-2
    r+(s*u+v)=e ∧ r+((2*s+3)*u+4*v)=2*(e+1) := by
  have h : 2<=3*u+2*v := by omega
  have hr : 3*u+2*v-2+2=3*u+2*v := by omega
  simp only
  constructor <;> grind

theorem rational_negative : (12:Nat)<13 ∧ 13^2*27 < 12^2*32 := by decide
theorem cubic_face : (5:Nat)+2<15 ∧ 100<119 := by decide
theorem quartic_face : (0:Nat)<1390 ∧ 0<5779 ∧ 5779<8911 ∧
    1390<8911+5779 ∧ 100<123 ∧ 100*37-33*70=1390 ∧
    100*70-33*37=5779 ∧ 100^2-33^2=8911 := by decide

#print axioms even_degree
#print axioms odd_degree
#print axioms semigroup_lift
#print axioms rational_negative
#print axioms cubic_face
#print axioms quartic_face
end CornerLift87
