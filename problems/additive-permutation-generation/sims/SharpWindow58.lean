import Std

namespace SharpWindow58

-- In a nondegenerate literal rectangle, opposite anti-diagonals
-- cannot both coincide. This is the fourth Schatten moment cancellation.
theorem oppositeRectangle (a a' b b' : Int)
    (h1 : a+b=a'+b') (h2 : a'+b=a+b') : a=a' ∧ b=b' := by omega

theorem adjacentRectangle (a a' b b' : Int) (ha : a≠a') (hb : b≠b') :
    a+b≠a'+b ∧ a'+b≠a'+b' ∧ a'+b'≠a+b' ∧ a+b'≠a+b := by omega

theorem oppositePairingImpossible (a a' b b' : Int) (ha : a≠a') (hb : b≠b') :
    ¬ (a+b=a'+b' ∧ a'+b=a+b') := by omega

-- Each witness substitution preserves the exact three label coordinates.
theorem witnessA (a b c : Int) (h : a+b+c=0) :
    -(0: Int)-(-1)=1 ∧ -(1:Int)-(-1)=0 ∧ -b-c=a := by omega

theorem witnessB (a b c : Int) (h : a+b+c=0) :
    -(1: Int)-(-1)=0 ∧ -(0:Int)-(-1)=1 ∧ -a-c=b := by omega

theorem witnessC (a b c : Int) (h : a+b+c=0) :
    -(1: Int)-0=(-1) ∧ -(0:Int)-1=(-1) ∧ -a-b=c := by omega

-- Exactly two specified tagged vertices determine at most one third.
theorem tripleUnique (a b c c' : Int) (h : a+b+c=0) (h' : a+b+c'=0) : c=c' := by omega
theorem extraRelationCount (g v k ell rank : Nat)
    (hg : g=v+k) (hr : rank+3+ell=v) : rank+(ell+k)+3=g := by omega

#print axioms oppositeRectangle
#print axioms adjacentRectangle
#print axioms oppositePairingImpossible
#print axioms witnessA
#print axioms witnessB
#print axioms witnessC
#print axioms tripleUnique
#print axioms extraRelationCount

end SharpWindow58
