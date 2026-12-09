import Lean
open Lean.Grind

-- The cochain diagram chase uses commuting U_A and U_B. This is
-- its scalar local cancellation identity, not a proof of Cech exactness.
theorem chaseCancel (u v a b e : Int) :
  u*(a-v*e)+v*(b+u*e)=u*a+v*b := by grind

theorem closedFirst (v da de : Int) (h : da=v*de) :
    da-v*de=0 := by omega
theorem closedSecond (u db de : Int) (h : db= -(u*de)) :
    db+u*de=0 := by omega

theorem bracketSplit (x y z : Int) : x-y=(x-z)+(z-y) := by omega
theorem bracketCross (a b x y : Int) :
    (a-x)*(b-y)-(a-y)*(b-x)=(a-b)*(x-y) := by grind

theorem pairedSum (x y : Int) : (x+y)*(x-y)=x*x-y*y := by grind

theorem reachableHall (n r x h matched free : Nat)
    (hn : n=matched+x) (hh : h=matched+free)
    (hall : n+r<=h) : x+r<=free := by omega

theorem threeComponentsImpossible (a b r a1 a2 a3 b1 b2 b3 restA restB : Nat)
    (ha : a=a1+a2+a3+restA) (hb : b=b1+b2+b3+restB)
    (h1 : a1+r<=b1) (h2 : a2+r<=b2) (h3 : a3+r<=b3)
    (hrest : restA<=restB) (ht : b=a+2*r) (hr : 0<r) : False := by omega

theorem twoRestrictions (j delta removed n : Nat)
    (hd : 1<=delta) (hr : removed<=2) (hn : n+removed=2*j+delta) :
    2*j<=n+1 := by omega
theorem threeRestrictions (j delta removed n : Nat)
    (hd : 2<=delta) (hr : removed<=3) (hn : n+removed=2*j+delta) :
    2*j<=n+1 := by omega

theorem padding (a k r s b : Nat) (ha : k=a+r)
    (hb : b=a+2*r+s) : (a+s)+b=2*(k+s) ∧ k+s=(a+s)+r := by omega

theorem diagonalRange (i s p : Nat) (hs : s<=i) (hp : i+1<p) :
    0<i+1-s ∧ i+1-s<p := by omega

#print axioms chaseCancel
#print axioms closedFirst
#print axioms closedSecond
#print axioms bracketSplit
#print axioms bracketCross
#print axioms pairedSum
#print axioms reachableHall
#print axioms threeComponentsImpossible
#print axioms twoRestrictions
#print axioms threeRestrictions
#print axioms padding
#print axioms diagonalRange
