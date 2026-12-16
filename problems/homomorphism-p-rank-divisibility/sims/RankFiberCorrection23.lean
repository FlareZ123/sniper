import Std

theorem centralRootFactor (t : Int) :
  t^3-3*t+2=(t-1)^2*(t+2) := by grind

theorem circuitShift (B v s t : Int) :
  (B+v*s-v*t)-(B)=v*(s-t) := by grind

theorem fullDummyRank (j r a b rk c i : Nat)
    (ha : a+r=j) (hc : c+b=a+rk) (hi : i+b=j)
    (hr : rk<=r) (ht : j<=c) (_ht' : c<=i) :
  b=0 ∧ i=j ∧ c=j ∧ rk=r := by omega

theorem heisenbergH1 : 1+2*729+6*81+18*81*9=15067 ∧ (15067:Nat)=13*19*61 := by decide
theorem exceptionalOrders : (3^9:Nat)%19=18 ∧ (3^5:Nat)%61=60 ∧ (3^3:Nat)%7=6 := by decide

#print axioms centralRootFactor
#print axioms circuitShift
#print axioms fullDummyRank
#print axioms heisenbergH1
#print axioms exceptionalOrders
