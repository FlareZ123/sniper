import Std

namespace DenominatorThree68

-- All parameters are natural except explicit signed deficits below.
-- The semantic proofs in the manuscript reduce to these integer inequalities.

theorem residueTwoLightImpossible (M beta B : Nat)
    (hB : B + 2 * beta < M) : B + M < 2 * (M - beta) := by omega

theorem carryBudget (A W delta H J c eps : Nat)
    (ha : delta * H + W * c <= A) (hj : J <= eps + 2*c)
    (hw : 2*delta <= W) : delta * (H + J) <= A + delta * eps := by
  have h1 := Nat.mul_le_mul_left delta hj
  have h2 := Nat.mul_le_mul_right c hw
  rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm delta 2] at h1
  rw [Nat.mul_add] 
  omega

theorem sameResidueRay (A F delta h t eps : Nat)
    (_hd : 0 < delta) (he : eps <= 1) (ha : delta * (h-eps) <= A)
    (hf : F < delta * (t+1)) (hht : t+2 <= h)
    (hz : eps = 0 ∨ t = 0) (hh : 3 <= h ∨ eps = 0) :
    F + delta <= A := by
  have h1 : t+2 <= h-eps := by omega
  have h2 := Nat.mul_le_mul_left delta h1
  rw [Nat.mul_add] at h2 hf
  omega

theorem d1Count (c b a T : Nat) (_hb : b <= 1) (ha : a <= 2)
    (hab : b+a <= 2) (hh : 3*c+2*b+a <= T+1) :
    c+b+a <= (T+2)/3+1 := by omega

theorem d1BoundaryCount (c b a r : Nat) (hb : b <= 1) (ha : a <= 2)
    (hab : b+a <= 2) (hh : 3*c+2*b+a <= 3*r+2)
    (hn : r+2 <= c+b+a) : c=r ∧ b=0 ∧ a=2 := by omega

theorem d2Count (c a T : Nat) (ha : a <= 3) (hh : 3*c+a <= T+1) :
    c+a <= (T+1)/3+2 := by omega

theorem d1SmallGap (c b a T : Nat) (_hb : b <= 1) (ha : a <= 2)
    (hab : b+a <= 2) (hh : 3*c+2*b+a <= T+1) :
    c+b+a <= T/3+2 := by omega

theorem d2SmallGap (c a T : Nat) (ha : a <= 3) (hh : 3*c+a <= T+1) :
    c+a <= (T+2)/3+2 := by omega

theorem d1Subset0 (c b a r : Nat) (hb : b<=1) (ha : a<=2)
    (hab : b+a<=2) (hh : 3*r+2<=3*c+2*b+a) :
    r+1<=c ∨ (c=r ∧ b=1) ∨ (c=r ∧ b=0 ∧ a=2) := by omega

theorem d1Subset1 (c b a r : Nat) (hb : b<=1) (ha : a<=2)
    (hab : b+a<=2) (hh : 3*r+3<=3*c+2*b+a) :
    r+1<=c ∨ (c=r ∧ b=1 ∧ a=1) := by omega

theorem d1Subset2 (c b a r : Nat) (hb : b<=1) (ha : a<=2)
    (hab : b+a<=2) (hh : 3*r+4<=3*c+2*b+a) :
    r+2<=c ∨ (c=r+1 ∧ 1<=b+a) := by omega

theorem d2Subset0 (c a r : Nat) (ha : a<=3) (hh : 3*r+2<=3*c+a) :
    r+1<=c ∨ (c=r ∧ 2<=a) := by omega

theorem d2Subset1 (c a r : Nat) (ha : a<=3) (hh : 3*r+3<=3*c+a) :
    r+1<=c ∨ (c=r ∧ a=3) := by omega

theorem d2Subset2 (c a r : Nat) (ha : a<=3) (hh : 3*r+4<=3*c+a) :
    r+2<=c ∨ (c=r+1 ∧ 1<=a) := by omega

theorem boundaryLight (g S B E delta W P : Int)
    (hg : 0<g) (hs : 0<S) (hb : 0<=B) (hbe : B<=E)
    (hchi : S+E<=g) (hd : 4*g<=delta) (hw : W=P+3*g+S) :
    0<=g-S-B ∧ g-S-B<delta ∧
    (g-S-B)+W-delta >= P-delta := by omega

theorem boundaryCarrySep (g S delta A W : Int)
    (hg : 0<g) (hs : 0<S) (hd : 4*g<=delta)
    (h : A-W=2*delta+g-S) :
    A-W<2*delta+g ∧ A-W<3*delta := by omega

theorem d1NonexceptionCarry (g S B delta A W : Int)
    (h : A-W=2*delta+g-S-B) (hb : g<S+B) : A-W<2*delta := by omega

theorem d1NonexceptionMuCarry (g S B delta A W : Int)
    (h : A-W=delta+g-S-B) (hb : g<S+B) : A-W<delta := by omega

theorem d2T2NoCarryLengthThree (g S B delta A W : Int)
    (h : A-W=2*delta+g-S-B) (hb : g<S+B) : A-W<2*delta := by omega

theorem smallBandRayQuotient (F B P k : Int)
    (_hk : 0<k) (hf : F<=P-k) (hb : B<k) : F+B<P := by omega

theorem d1OrdinaryHeightTwo (d : Nat) :
    2*(d+1)=(2*d+1)+1 ∧ (2*d+1)+(d+1)=3*d+2 ∧
    2*(2*d+1)=(3*d+1)+(d+1) := by omega

theorem d2OrdinaryHeightThree (d : Nat) :
    3*(d+1)=(3*d+2)+1 ∧ (d+1)+2*(d+1)=3*d+3 := by omega

theorem d1TopHeightWitness (r c b a : Nat)
    (h : 3*c+2*b+a=3*r+2) (hn : c+b+a<=r+1) :
    c=r ∧ b=1 ∧ a=0 := by omega

theorem d2GapWitness (j c a : Nat) (h : 3*c+a=3*j) (hn : c+a<j+2) :
    c=j ∧ a=0 := by omega

#print axioms residueTwoLightImpossible
#print axioms carryBudget
#print axioms sameResidueRay
#print axioms d1Count
#print axioms d1BoundaryCount
#print axioms d2Count
#print axioms d1SmallGap
#print axioms d2SmallGap
#print axioms d1Subset0
#print axioms d1Subset1
#print axioms d1Subset2
#print axioms d2Subset0
#print axioms d2Subset1
#print axioms d2Subset2
#print axioms boundaryLight
#print axioms boundaryCarrySep
#print axioms d1NonexceptionCarry
#print axioms d1NonexceptionMuCarry
#print axioms d2T2NoCarryLengthThree
#print axioms smallBandRayQuotient
#print axioms d1OrdinaryHeightTwo
#print axioms d2OrdinaryHeightThree
#print axioms d1TopHeightWitness
#print axioms d2GapWitness
end DenominatorThree68
