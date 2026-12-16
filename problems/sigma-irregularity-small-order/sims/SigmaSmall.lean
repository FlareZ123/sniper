import Lean

namespace SigmaSmall

def H (A a q : Int) := a*((a+1)^2+2*A*(q-a))
def g (A a : Int) := a*((a+1)^2+2*A)

theorem fullFunding (A a : Int) : H A a (a+1)=g A a := by
  unfold H g; grind

theorem zeroFundingNegative (A a : Int) (hA : 4<=A) (ha : 1<=a) (haA : a<=A-1) : H A a 0 < 0 := by
  have h : a+3-2*A < 0 := by omega
  have hm : a*(a+3-2*A) < 0 := Int.mul_neg_of_pos_of_neg (by omega) h
  have he : (a+1)^2-2*A*a = a*(a+3-2*A)+1-a := by grind
  have ht : (a+1)^2-2*A*a < 0 := by omega
  unfold H
  have hn := Int.mul_neg_of_pos_of_neg (show 0<a by omega) ht
  grind

theorem fundingDifference (A a p q : Int) : H A a q-H A a p=2*A*a*(q-p) := by
  unfold H; grind

theorem gSuperaddIdentity (A a b : Int) : g A (a+b)-g A a-g A b=a*b*(3*(a+b)+4) := by
  unfold g; grind

theorem gSuperadd (A a b : Int) (ha : 0<a) (hb : 0<b) : g A a+g A b < g A (a+b) := by
  have hm : 0<a*b := Int.mul_pos ha hb
  have hn : 0<3*(a+b)+4 := by omega
  have hp := Int.mul_pos hm hn
  have he := gSuperaddIdentity A a b
  omega

theorem efficiencyIdentity (A a b : Int) :
  g A b*(a+1)-g A a*(b+1)=(b-a)*((a+1)*(b+1)*(a+b+1)+2*A) := by
  unfold g; grind

theorem efficiencyStrict (A a b : Int) (hA : 0<=A) (ha : 0<=a) (hab : a<b) :
  g A a*(b+1) < g A b*(a+1) := by
  have h1 : 0 < (a+1)*(b+1) := Int.mul_pos (by omega) (by omega)
  have h2 : 0 < (a+1)*(b+1)*(a+b+1) := Int.mul_pos h1 (by omega)
  have h3 : 0 < (a+1)*(b+1)*(a+b+1)+2*A := by omega
  have h4 := Int.mul_pos (show 0<b-a by omega) h3
  have h5 := efficiencyIdentity A a b
  omega

theorem massTransferIdentity (A p t v : Int) :
  g A (p+v)+g A (t-v)-g A p-g A t=v*(p-t+v)*(3*(p+t)+4) := by
  unfold g; grind

theorem massTransfer (A p t v : Int) (ht : 0<=t) (hp : t<=p) (hv : 0<=v) :
  g A p+g A t <= g A (p+v)+g A (t-v) := by
  have hm : 0<=v*(p-t+v) := Int.mul_nonneg hv (by omega)
  have hn : 0<=3*(p+t)+4 := by omega
  have h := Int.mul_nonneg hm hn
  have he := massTransferIdentity A p t v
  omega

theorem sharedEdgeSlack (A a b : Int) (ha : 0<=a) (hab : a<=b) :
  4*a*(A-b)<=A^2 := by
  have h1 : 0<=a*(b-a) := Int.mul_nonneg ha (by omega)
  have h2s := Int.sq_nonneg (A-2*a)
  have h2 : 0<=(A-2*a)*(A-2*a) := by grind
  have he : A^2-4*a*(A-b)=(A-2*a)*(A-2*a)+4*(a*(b-a)) := by grind
  omega

theorem fullGap (A : Int) : g A A-g A (A-1)=3*A*(A+1) := by
  unfold g; grind

theorem marginIdentity (A : Int) : 2*(g A A-g A (A-1))-A^2-4*A*(A-2)=A^2+14*A := by
  unfold g; grind

theorem marginPositive (A : Int) (hA : 4<=A) : A^2+4*A*(A-2)<2*(g A A-g A (A-1)) := by
  have h := Int.sq_nonneg A
  have he := marginIdentity A
  omega

theorem edgeSwitch (D x y : Int) : (D-x)^2+(D-y)^2-(x-y)^2=2*(D-x)*(D-y) := by grind

theorem leafTransferSecondDifference (x y : Int) :
  (x+1)^2*(x+2)+(x-1)^2*x+(y+1)^2*(y+2)+(y-1)^2*y-2*(x^2*(x+1)+y^2*(y+1))=6*(x+y)+4 := by grind

theorem fullIncrement (D : Int) : D*(D-1)^2-(4*D-6)=g (D-2) (D-2) := by
  unfold g; grind

#print axioms fullFunding
#print axioms zeroFundingNegative
#print axioms fundingDifference
#print axioms gSuperaddIdentity
#print axioms gSuperadd
#print axioms efficiencyIdentity
#print axioms efficiencyStrict
#print axioms massTransferIdentity
#print axioms massTransfer
#print axioms sharedEdgeSlack
#print axioms fullGap
#print axioms marginIdentity
#print axioms marginPositive
#print axioms edgeSwitch
#print axioms leafTransferSecondDifference
#print axioms fullIncrement

end SigmaSmall
