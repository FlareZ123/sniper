import Std
namespace PlusThreeSeven68
-- Arithmetic certificates used in the proof, not a formalization of monoid semantics.
theorem normalizationHeight (b l : Nat) (hb : b<=3) (hl : l<=2) (hn : b+l<=4) :
    2*b+l<=7 := by omega

theorem fourOthers (b l : Nat) (hb : b<=3) (hl : l<=2) (hn : b+l=4) :
    (b=2 ∧ l=2) ∨ (b=3 ∧ l=1) := by omega

theorem fourPairQuota (a : Nat) : 4*(2*a+1)=(7*a+3)+(a+1) := by omega

theorem countEarly (r c b l z : Nat) (hz : z=2*b+l) (_hb : b<=3) (hl : l<=2)
    (hn : b+l<=4) (hH : 7*c+z<=7*r+5) : c+b+l<=r+3 := by omega

theorem countLate (r c b l z : Nat) (hz : z=2*b+l) (_hb : b<=3) (hl : l<=2)
    (hn : b+l<=4) (hH : 7*c+z<=7*r+8) : c+b+l<=r+4 := by omega

theorem countBoundary (r c b l : Nat) (hb : b<=3) (hl : l<=2)
    (hn : b+l<=4) (hH : 7*c+2*b+l<=7*r+8) (he : c+b+l=r+4) :
    c=r ∧ ((b=2 ∧ l=2) ∨ (b=3 ∧ l=1)) := by omega

theorem shortWitnessHeight (j c b l : Nat) (hH : 7*c+2*b+l=7*j+6)
    (hn : c+b+l<=j+3) : c=j ∧ b=3 ∧ l=0 := by omega

theorem shortWitnessQuota (a j : Nat) :
    j*(7*a+3)+3*(2*a+1)+1=j*(7*a+3)+6*a+4 := by omega

theorem smallCarryOne (g M B V Av Ar : Int)
    (hv : M-3*g<=V+Av) (hr : 7*g-(M+B-V)<=Ar) : 4*g-B<=Av+Ar := by omega

theorem smallCarryTwo (g M B V Av Ar : Int)
    (hv : M-3*g<=V+Av) (hr : 14*g-(M+B-V)<=Ar) : 11*g-B<=Av+Ar := by omega

theorem smallBoundaryThree (g E S B : Int) (_hg : 0<g) (hs : S=E+1)
    (hS : S<=g) (hB : 0<=B ∧ B<=E) : 0<2*g+S+B ∧ 2*g+S+B<=4*g := by omega

theorem smallBoundaryFive (g E S B : Int) (hg : 0<g) (hs : S=E+1)
    (hS : S+E<=3*g) (hB : 0<=B ∧ B<=E) : S<=2*g ∧ 0<g+S+B ∧ g+S+B<=4*g := by omega

theorem smallFiveTransfer (g E S B : Int) (_hg : 0<g) (hs : S=E+1)
    (hS : S<=2*g) (hB : 0<=B ∧ B<=2*E) : B<4*g := by omega

theorem largeGapCarry (g d W P A : Int) (hg : 0<g) (hd : 10*g<=d)
    (hw : P+7*g<W) (ha : A<=P+d+8*g) : A-W<2*d := by omega

theorem separation (g d S Z A : Int) (hg : 0<g) (hS : 0<S) (hd : 10*g<=d)
    (hZ : Z<=4*g) (hA : A=2*d+Z-S) : A<3*d ∧ A<2*d+4*g := by omega

theorem matchingLate (g E S : Int) (hE : 2*g<=E) (hS : S=E+1) : 4*g-S<2*g := by omega

theorem deficitZeroForward (j u v k loss : Int) (_hj : 1<=j) (_hu : 1<=u)
    (hv : v<k) (_hk : 0<k) (_hL : 0<=loss) (hP : k<=u*k)
    (hA : j*loss>=0) : v-u*k-j*loss<0 := by omega

theorem deficitZeroReverse (v k jloss uk : Int) (hv : v<k) (hl : uk+k<=jloss) : v+uk-jloss<0 := by omega

#print axioms normalizationHeight
#print axioms fourOthers
#print axioms fourPairQuota
#print axioms countEarly
#print axioms countLate
#print axioms countBoundary
#print axioms shortWitnessHeight
#print axioms shortWitnessQuota
#print axioms smallCarryOne
#print axioms smallCarryTwo
#print axioms smallBoundaryThree
#print axioms smallBoundaryFive
#print axioms smallFiveTransfer
#print axioms largeGapCarry
#print axioms separation
#print axioms matchingLate
#print axioms deficitZeroForward
#print axioms deficitZeroReverse
end PlusThreeSeven68
