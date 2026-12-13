import Std

namespace SmallTwoThirds68

-- Arithmetic certificate for the all-orientation ratio delta/k=2/3.
-- The manuscript supplies the literal Leamer membership and factorization semantics.

theorem ceilingClass (T : Nat) :
    3*((2*T+2)/3) = 2*T + (if T%3=0 then 0 else if T%3=1 then 1 else 2) := by
  split
  · omega
  · split <;> omega

theorem rayFloor (T : Nat) :
    (3*((2*T+2)/3))/2 = T + (if T%3=2 then 1 else 0) := by
  rw [ceilingClass]
  split <;> (try split) <;> (try split) <;> omega

theorem roundedRay (T : Nat) : 3*((2*T+2)/3) <= 2*(T+1) := by omega

theorem rayBeforeWrap (T : Nat) (hT : 1<=T) : 3*((2*T+2)/3)-3 < 2*T := by omega

theorem shortHeight0 (c a r : Nat) (ha : a<=3) (hh : 3*c+a<=3*r+1) : c+a<=r+2 := by omega

theorem shortHeight1 (c a r : Nat) (ha : a<=3) (hh : 3*c+a<=3*r+2) : c+a<=r+2 := by omega

theorem shortHeight2 (c a r : Nat) (ha : a<=3) (hh : 3*c+a<=3*r+4) : c+a<=r+3 := by omega

theorem subset0 (c a r : Nat) (ha : a<=3) (hh : 3*r+2<=3*c+a) :
    c>=r+1 ∨ (c=r ∧ a>=2) := by omega

theorem subset1 (c a r : Nat) (ha : a<=3) (hh : 3*r+3<=3*c+a) :
    c>=r+1 ∨ (c=r ∧ a=3) := by omega

theorem subset2 (c a r : Nat) (ha : a<=3) (hh : 3*r+5<=3*c+a) :
    c>=r+2 ∨ (c=r+1 ∧ a>=2) := by omega

theorem minWitnessHeight (T : Nat) : 3*((T+1)/3)<=T+1 := by omega

theorem minWitnessOrdinary (c a j : Nat) (hh : 3*c+a=3*j) (hn : c+a<j+2) :
    c=j ∧ a=0 := by omega

theorem bandRounding (g B : Nat) (_hg : 0<g) (hb : B<=g) :
    2*g+B<=3*g ∧ 3*g<=2*g+B+g := by omega

theorem bandComplement (g r : Nat) (_hg : 0<g) (hr : r<3*g) (hbad : g<r) :
    0 < 3*g-r ∧ 3*g-r < 2*g := by omega

theorem witnessNoCarryInterior (g P V W e : Int)
    (_hg : 0<g) (he : 0<=e ∧ e<=g) (hv : V<=P-2*g)
    (hw : P+3*g<W) :
    V+6*g+e-W < 2*g := by omega

theorem witnessNoCarryTop (g P W : Int) (_hg : 0<g) (hw : P+3*g<W) :
    P+7*g-W < 4*g := by omega

theorem witnessThreeSinglesQuota (q j : Nat) (hj : 1<=j) (hq : 2*j<=q+1) :
    2*(j-1)+3<=q+2 := by omega

theorem noTwoLight (M b B : Nat) (hb : B+2*b<M) :
    B+M<2*(M-b) := by omega

theorem noThreeLight (M b B : Nat) (hb : 2*b<M) (hB : B<M-b) :
    B+M<3*(M-b) := by omega

theorem exceptionParameters (g S E : Nat) (hS : 0<S) (hE : E+1=S)
    (hc : S+E<=g) : S<=g ∧ E<g ∧ 2*S<=g+1 := by omega

theorem exceptionRayLow (g S B : Nat) (_hS : 0<S) (hSg : S<=g) (hB : S<=B) :
    S<=min B g ∧ min B g<=g ∧ min B g<=B := by omega

theorem exceptionRayHigh (g S B L K : Nat) (_hg : 0<g) (hS : S<=g)
    (hL : L+g=K+S) (hB : L<=B) :
    L<=min B K ∧ K-min B K<=g-S := by omega

theorem exceptionRayLowResidual (g A R : Nat) (hA : 8*g<=A) (hR : R<=g) :
    4*g<=A-(3*g-R) := by omega

theorem exceptionRayHighResidual (g A F : Nat) (hA : 6*g<=A) (hF : F<=g) :
    4*g<=A-F := by omega

theorem exceptionFourQuota (g S A q B : Nat) (_hg : 0<g) (hs : 0<S)
    (ha : 11*g+S<=A) (hq : A+B=3*g*q) (hql : q<=3) : False := by
  have h1 := Nat.mul_le_mul_left (3*g) hql
  rw [Nat.mul_comm (3*g) 3] at h1
  omega

theorem exceptionLight (g S B M : Nat) (_hg : 0<g) (hs : 0<S) (hb : S+B<=g)
    (hm : 2*g<=M) :
    g-S-B<2*g ∧ M+B-2*g<M ∧ (g-S-B)+(M+B-2*g)=M-g-S := by omega

theorem exceptionHeightTwo (g W A : Nat) (hw : 7*g<W) : 2*g<=A+W-2*g := by omega

theorem exceptionSeparate (g S A : Nat) (hs : 0<S) (ha : A+S=5*g) : A<5*g := by omega

theorem nonexceptionTopFour (g S B : Int) (h : g<S+B) : 5*g-S-B<4*g := by omega

#print axioms ceilingClass
#print axioms rayFloor
#print axioms roundedRay
#print axioms rayBeforeWrap
#print axioms shortHeight0
#print axioms shortHeight1
#print axioms shortHeight2
#print axioms subset0
#print axioms subset1
#print axioms subset2
#print axioms minWitnessHeight
#print axioms minWitnessOrdinary
#print axioms bandRounding
#print axioms bandComplement
#print axioms witnessNoCarryInterior
#print axioms witnessNoCarryTop
#print axioms witnessThreeSinglesQuota
#print axioms noTwoLight
#print axioms noThreeLight
#print axioms exceptionParameters
#print axioms exceptionRayLow
#print axioms exceptionRayHigh
#print axioms exceptionRayLowResidual
#print axioms exceptionRayHighResidual
#print axioms exceptionFourQuota
#print axioms exceptionLight
#print axioms exceptionHeightTwo
#print axioms exceptionSeparate
#print axioms nonexceptionTopFour
end SmallTwoThirds68
