import Std
namespace PlusTwoFive68

-- Supporting arithmetic only: monoid semantics are proved in prose.
theorem ordinaryRecord (g : Nat) (hg : 0<g) :
    0<g ∧ g<3*g ∧ g<4*g ∧ g<2*g := by omega

theorem triplePairQuota (a : Nat) : 3*(2*a+1)=(5*a+2)+(a+1) := by omega

theorem countEarly (r t c b l : Nat) (ht : t<=2) (_hb : b<=2) (hl : l<=2)
    (hn : b+l<=3) (hz : 5*c+2*b+l<=5*r+t+1) : c+b+l<=r+2 := by omega

theorem countDelayedEarly (r c b l : Nat) (_hb : b<=2) (hl : l<=2)
    (hn : b+l<=3) (hz : 5*c+2*b+l<=5*r+3) : c+b+l<=r+2 := by omega

theorem countDelayedLate (r c b l : Nat) (_hb : b<=2) (hl : l<=2)
    (hn : b+l<=3) (hz : 5*c+2*b+l<=5*r+6) : c+b+l<=r+3 := by omega

theorem equalityAtThree (r c b l : Nat) (hb : b<=2) (hl : l<=2)
    (hn : b+l<=3) (hz : 5*c+2*b+l<=5*r+6) (he : c+b+l=r+3) :
    c=r ∧ ((b=1 ∧ l=2) ∨ (b=2 ∧ l=1)) := by omega

theorem witnessShortOnly (j c b l : Nat) (hh : 5*c+2*b+l=5*j+4)
    (hn : c+b+l<=j+2) : c=j ∧ b=2 ∧ l=0 := by omega

theorem witnessQuotaMismatch (a j : Nat) :
    j*(5*a+2)+2*(2*a+1)+1=j*(5*a+2)+4*a+3 := by omega

theorem residueCapacity (g S B Z R : Int) (_hg : 0<g) (hs : 0<S)
    (hb : 0<=B) (hz : Z=2*g ∨ Z=3*g) (hc : S+B<=Z)
    (hr : R=6*g-Z+S+B) : 0<R ∧ R<=6*g := by omega

theorem boundaryLight (g S B M beta : Int) (_hg : 0<g) (hs : 0<S)
    (hb : 0<=B) (hc : S+B<=2*g) (hbeta : 3*g<=beta) :
    0<=2*g-S-B ∧ M-beta<=M+B-3*g ∧ M+B-3*g<M := by omega

theorem matchingMu (g E S : Int) (_hg : 0<g) (_he : 0<=E)
    (hs : S=E+1) (hc : S+E<=2*g) : S<=g ∧ E+1<=g := by omega

theorem matchingCarry (g M B V Av Arest : Int)
    (hV : M-2*g<=V+Av) (hrest : 10*g-(M+B-V)<=Arest) :
    8*g-B<=Av+Arest := by omega

theorem gapInteriorCarry (g d W P A : Int) (hg : 0<g) (hd : 2*g<=d)
    (hw : P+5*g<W) (ha : A<=P+d+6*g) : A-W<2*d := by omega

theorem separation (g d S Z A : Int) (hg : 0<g) (hd : 7*g<=d)
    (hs : 0<S) (hz : Z<=3*g) (ha : A=2*d+Z-S) :
    A<3*d ∧ A<2*d+3*g := by omega

theorem matchingTopCases (g S : Int) (hg : 0<g) (hs : 0<S) :
    7*g-S<7*g ∧ 5*g-S<7*g ∧ 3*g-S<7*g ∧ g-S<2*g := by omega

theorem matchingLateResidue (g E S : Int) (_hg : 0<g) (he : g<=E) (hs : S=E+1) :
    3*g-S<2*g := by omega

#print axioms ordinaryRecord
#print axioms triplePairQuota
#print axioms countEarly
#print axioms countDelayedEarly
#print axioms countDelayedLate
#print axioms equalityAtThree
#print axioms witnessShortOnly
#print axioms witnessQuotaMismatch
#print axioms residueCapacity
#print axioms boundaryLight
#print axioms matchingMu
#print axioms matchingCarry
#print axioms gapInteriorCarry
#print axioms separation
#print axioms matchingTopCases
#print axioms matchingLateResidue
end PlusTwoFive68
