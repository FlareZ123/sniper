import Lean

namespace InvariantThreeRow40

-- The matrix-geometric premises are proved in the accompanying note.
-- These theorems check the integer arithmetic consequences only.
theorem rowBound (b r : Nat) (h : 6 - b - r <= 4) :
    2 <= b+r := by omega

theorem profileMoment (c0 c1 c2 n : Nat)
    (hc : c0+c1+c2=31)
    (hm : 7*c0+3*c1+c2=49+8*n) :
    3*c0+c1=9+4*n := by omega

theorem rankTwoBudget (n j h m : Nat) (hn : n <= 1)
    (eq : 2*j+3*h+m+4*n=6) :
    (n=0 ∧ j+h<=3) ∨ (n=1 ∧ h=0 ∧ ((j=1 ∧ m=0) ∨ (j=0 ∧ m=2))) := by
  omega

theorem commonBudget (n h m : Nat) (hn : n <= 1)
    (eq : 3*h+m+4*n=6) :
    (n=0 ∧ h<=2) ∨ (n=1 ∧ h=0 ∧ m=2) := by omega

theorem lineExcludes (a b c : Nat) (ha : 3<=a) (hb : 1<=b) (hc : 1<=c) :
    ¬ a+b+c<=4 := by omega

theorem commonLineExcludes (a b c : Nat) (ha : 2<=a) (hb : 2<=b) (hc : 1<=c) :
    ¬ a+b+c<=4 := by omega

theorem outsideCount (b r : Nat) (hb : b<=2) (hr : r<=2)
    (h : 2<=b+r) :
    (2^(1+b)-2^(3-r) = (2^(b+r-2)-1)*2^(3-r)) := by
  have B : b=0 ∨ b=1 ∨ b=2 := by omega
  have R : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases B with h0|h1|h2 <;> rcases R with r0|r1|r2 <;> subst b <;> subst r <;> decide +revert

#print axioms rowBound
#print axioms profileMoment
#print axioms rankTwoBudget
#print axioms commonBudget
#print axioms lineExcludes
#print axioms commonLineExcludes
#print axioms outsideCount
end InvariantThreeRow40
