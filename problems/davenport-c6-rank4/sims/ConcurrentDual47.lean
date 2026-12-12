import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace ConcurrentDual47
variable {K : Type} [Field K]

-- Four G3 consequences, for the two complementary parity pairs.
-- x,y use U_A; z,w use V_A.  The scaled cross target is 2*k.
theorem pairedCentre (p q x y z w k : K) (hk : k ≠ 0)
    (h2 : (2:K) ≠ 0)
    (h0 : p*x+q*w=2*k) (h1 : x+w=0)
    (h3 : q*y+p*z=2*k) (h4 : y+z=0) :
    p ≠ q ∧ x=z ∧ y=w := by
  have hpq : p ≠ q := by
    intro h
    have hz : (2:K)*k=0 := by grind
    grind
  have hdiff : (p-q)*(x-z)=0 := by grind
  have hx : x=z := by grind
  grind

-- The earlier single-absent proof needs only the zero cross block of A3.
-- These are the six surviving orbit identities after the forced cancellation.
theorem reciprocalImpossible (a b l p r k : K)
    (hk : k ≠ 0)
    (h0 : a*p+b*r=k) (h1 : b*p+a*r=0)
    (h2 : (1-l)*p+b*k-2*a*b*r=0)
    (h3 : (1-l)*r+a*k-2*a*b*p=0) : False := by
  have h : (a-b)^2*k=0 := by grind
  have hab : a=b := by grind
  grind

-- The exact four signed sums at a common line (sign product +1).
theorem twoSingular (a b c q : K) (h2 : (2:K) ≠ 0)
    (h0 : a+b+c=q) (h1 : a-b-c=q)
    (h3 : -a+b-c ≠ q) (h4 : -a-b+c ≠ q) :
    a=q ∧ b= -c ∧ b ≠ q ∧ b ≠ -q ∧ c ≠ q ∧ c ≠ -q := by
  have ha : a=q := by
    have h : (2:K)*(a-q)=0 := by grind
    grind
  grind

theorem threeSingular (a b c q : K) (h2 : (2:K) ≠ 0)
    (h0 : a+b+c=q) (h1 : a-b-c=q) (h3 : -a+b-c=q)
    (h4 : -a-b+c ≠ q) : a=q ∧ b=q ∧ c= -q ∧ q≠0 := by
  have ha : a=q := by
    have h : (2:K)*(a-q)=0 := by grind
    grind
  have hb : b=q := by
    have h : (2:K)*(b-q)=0 := by grind
    grind
  grind

theorem fourSingular (a b c q : K) (h2 : (2:K) ≠ 0)
    (h0 : a+b+c=q) (h1 : a-b-c=q) (h3 : -a+b-c=q)
    (h4 : -a-b+c=q) : a=0 ∧ b=0 ∧ c=0 ∧ q=0 := by
  have ha : a=q := by
    have h : (2:K)*(a-q)=0 := by grind
    grind
  have hb : b=q := by
    have h : (2:K)*(b-q)=0 := by grind
    grind
  have hc : c=q := by
    have h : (2:K)*(c-q)=0 := by grind
    grind
  have hq : q=0 := by
    have h : (2:K)*q=0 := by grind
    grind
  grind

-- Singular paired-line normal form: on U_B and V_B, the two Q evaluations
-- and the mixed L equation force membership of E_C and the own C eigenline.
theorem forcedPair (a b c l : K) (h2 : (2:K) ≠ 0)
    (h0 : a+c=2) (h1 : b-l=2) (h3 : b+c-a+l=0) :
    a=b ∧ c+l=0 := by
  have h : (2:K)*(a-b)=0 := by grind
  grind

-- All four signed sums cannot vanish: in the normalized all-W case, the
-- off-line S_A forces L_B+L_C to vanish on E_A. If its normal coefficient
-- is nonzero, the V_A target forces all three Q evaluations to equal one,
-- contradicting the common-line Q=0. This is the scalar part.
theorem allWtarget (a b c la lb lc : K) (h2 : (2:K) ≠ 0)
    (h0 : b=c) (h1 : b+c=2) (h3 : a=la) (h4 : a+la=2) :
    a=1 ∧ b=1 ∧ c=1 := by
  have ha : (2:K)*(a-1)=0 := by grind
  have hb : (2:K)*(b-1)=0 := by grind
  grind

-- The four linear equations are a Walsh transform of the signed-sum equations.
theorem slopeWalsh (a b c q u x y z : K)
    (h0 : (a+b+c-q)*(u+x+y+z)=2)
    (h1 : (a-b-c-q)*(u+x-y-z)=2)
    (h2 : (-a+b-c-q)*(u-x+y-z)=2)
    (h3 : (-a-b+c-q)*(u-x-y+z)=2)
    (hchar : (2:K) ≠ 0) :
    q*u-a*x-b*y-c*z= -2 ∧
    a*u-q*x+c*y+b*z=0 ∧
    b*u+c*x-q*y+a*z=0 ∧
    c*u+b*x+a*y-q*z=0 := by
  have h4 : (2:K)*((2:K)*(q*u-a*x-b*y-c*z+2))=0 := by grind
  have h5 : (2:K)*((2:K)*(a*u-q*x+c*y+b*z))=0 := by grind
  have h6 : (2:K)*((2:K)*(b*u+c*x-q*y+a*z))=0 := by grind
  have h7 : (2:K)*((2:K)*(c*u+b*x+a*y-q*z))=0 := by grind
  have hh4 : (2:K)*(q*u-a*x-b*y-c*z+2)=0 := by grind
  have hh5 : (2:K)*(a*u-q*x+c*y+b*z)=0 := by grind
  have hh6 : (2:K)*(b*u+c*x-q*y+a*z)=0 := by grind
  have hh7 : (2:K)*(c*u+b*x+a*y-q*z)=0 := by grind
  grind

#print axioms pairedCentre
#print axioms reciprocalImpossible
#print axioms twoSingular
#print axioms threeSingular
#print axioms fourSingular
#print axioms forcedPair
#print axioms allWtarget
#print axioms slopeWalsh
end ConcurrentDual47
