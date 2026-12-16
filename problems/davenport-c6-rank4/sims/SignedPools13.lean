import Std

/-! Numerical and actual-count bridges for the signed four-pool theorem.
The vector relation and binary quotient argument are written mathematics. -/
namespace SignedPools13

theorem pairBudgetSplit (a b r : Nat) (h : r ≤ a+b) :
    ∃ u v : Nat, u ≤ a ∧ v ≤ b ∧ u+v = r := by
  by_cases hr : r ≤ a
  · exact ⟨r,0,hr,by omega,by omega⟩
  · exact ⟨a,r-a,by omega,by omega,by omega⟩

theorem oddBothSelection (a b r : Nat) (h : r ≤ a+b) :
    ∃ u v : Nat, u ≤ 2*a+1 ∧ v ≤ 2*b+1 ∧
      u % 2 = 1 ∧ v % 2 = 1 ∧ u+v = 2*r+2 := by
  obtain ⟨u,v,hu,hv,hs⟩ := pairBudgetSplit a b r h
  exact ⟨2*u+1,2*v+1,by omega,by omega,by omega,by omega,by omega⟩

theorem complementaryBudget (p u v : Nat)
    (hu : u+3 ≤ p) (hv : v+3 ≤ p) (h : p ≤ u+v+2) :
    ∃ r s : Nat, 1 ≤ r ∧ 1 ≤ s ∧ r ≤ u+1 ∧ s ≤ v+1 ∧ r+s = p := by
  refine ⟨p-(v+1),v+1,?_,?_,?_,?_,?_⟩ <;> omega

theorem fourPoolMass (p a b c d : Nat)
    (hab : a+b+3 ≤ p) (hc : c+3 ≤ p) (hd : d+3 ≤ p) :
    a+b+c+d+9 ≤ 3*p := by omega

theorem remainingMass (p n m : Nat)
    (hn : n+9 ≤ 3*p) (ht : n+m+7 = 4*p) :
    p+2 ≤ m := by omega

theorem tripleBudgetSplit (a b c r : Nat) (h : r ≤ a+b+c) :
    ∃ x y z : Nat, x ≤ a ∧ y ≤ b ∧ z ≤ c ∧ x+y+z = r := by
  obtain ⟨x,v,hx,hv,hs⟩ := pairBudgetSplit a (b+c) r (by omega)
  obtain ⟨y,z,hy,hz,ht⟩ := pairBudgetSplit b c v hv
  exact ⟨x,y,z,hx,hy,hz,by omega⟩

theorem fivePoolStrict (q a b c d e u v : Nat)
    (hab : a+b ≤ q+u) (hcd : c+d ≤ q+v)
    (hs : u+v+e+1 ≤ q) :
    a+b+c+d+e+1 ≤ 3*q := by omega

theorem fivePoolEquality (q u v e : Nat) (h : u+v+e = q) :
    2*u+2*v+e ≤ 2*q := by omega

theorem remainingMassFive (p n m : Nat)
    (hn : n+10 ≤ 3*p) (ht : n+m+7 = 4*p) :
    p+3 ≤ m := by omega

#print axioms pairBudgetSplit
#print axioms oddBothSelection
#print axioms complementaryBudget
#print axioms fourPoolMass
#print axioms remainingMass
#print axioms tripleBudgetSplit
#print axioms fivePoolStrict
#print axioms fivePoolEquality
#print axioms remainingMassFive

end SignedPools13
