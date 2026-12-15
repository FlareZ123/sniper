import Std

namespace PureAxes106
/-- Exceptional head at absolute depth two: H(1)=J(1)=0 and f(2)>0. -/
theorem exceptional_stock (u d v H J : Int)
    (hu0 : 0 ≤ u) (hu1 : u ≤ 1) (hd : 0 ≤ d) (hv : 0 ≤ v)
    (hH : H = u-d) (hJ : J = H-v) (hpos : 1 ≤ J) :
    u = 1 ∧ d = 0 ∧ v = 0 ∧ H = 1 ∧ J = 1 := by omega

/-- At depth three, pay rank-two and optional axis, retain rank one. -/
theorem exceptional_payment (a : Nat) (ha : a ≤ 1) :
    ∃ z x y : Nat, z ≤ 1 ∧ x ≤ 1 ∧ y ≤ 1 ∧
      4*z+2*x+y = 4*a+1 ∧ x=0 ∧ z=a ∧ y=1 := by
  exact ⟨a,0,1,ha,by omega,by omega,by omega,rfl,rfl,rfl⟩

/-- A gap exchange returns two smaller coins for one larger free coin. -/
theorem gap_exchange (a b n m w : Nat)
    (ha : 1 ≤ a) (hn : a ≤ n) (hb : b = 0) (hm : 2 ≤ m)
    (hw : w = 2*a+b) :
    ∃ a' b' : Nat, a' ≤ n ∧ b' ≤ m ∧ b'=2 ∧
      2*a'+b'=w ∧ a'=a-1 := by
  exact ⟨a-1,2,by omega,hm,rfl,by omega,rfl⟩

#print axioms exceptional_stock
#print axioms exceptional_payment
#print axioms gap_exchange
end PureAxes106
