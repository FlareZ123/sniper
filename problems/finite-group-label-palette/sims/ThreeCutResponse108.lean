import Lean

/-! Modular and cut arithmetic used in the minimum three-cut response proof.
    The all-order finite mask closures are separate exact C++ certificates. -/
namespace ThreeCutResponse108
abbrev R := Fin 4
def bit (b : Bool) : R := if b then 1 else 0
def lo (x : R) : Bool := x.val % 2 == 1
def hi (x : R) : Bool := x.val / 2 == 1
def res (c f q : Bool) : R := bit (c^^f) + 2*bit (c^^q)
def diff (a b : Bool) : R := if a==b then (if a then 3 else 1) else 2

theorem crossingDifference : ∀ a b q : Bool,
    res a true q - res b false q = diff a b := by decide

theorem crossingDifferenceConverse : ∀ a b : Bool, ∀ U V : R,
    lo U = !a → lo V = b → U-V=diff a b → (hi U^^a)=(hi V^^b) := by decide

theorem commonPhase : ∀ c f q : Bool, ∀ b : R,
    res c f (!q)-b = res c f q-b+2 := by decide

theorem crossingBitRestoresLows : ∀ U V B C : R, ∀ a b : Bool,
    (lo (U+B) ^^ lo (V+C)) = ((!a) ^^ b) →
    ∃ x : Bool, lo (U+B+bit x) = !a ∧ lo (V+C+bit x) = b := by decide

def signed (s z : Bool) : R := if s then bit z else 0-bit z

theorem tripleNotSignedKernel : ∀ s1 s2 s3 p : Bool,
    ∃ a b c a' b' c' : Bool,
      (a^^b^^c)=p ∧ (a'^^b'^^c')=p ∧
      signed s1 a + signed s2 b + signed s3 c + 2 =
        signed s1 a' + signed s2 b' + signed s3 c' := by decide

theorem capCount (n k : Nat) (h : 3≤n) :
    k%4≤n ∧ (k%4)%2=k%2 := by omega

theorem minShoreInternal (d k : Nat) (hk:k≤1) (h:4≤d+k) : 3≤d := by omega

theorem otherShoreInternal (d k : Nat) (hk:k≤1) (h:3≤d+k) : 2≤d := by omega

theorem combinedCutCredit (a b : Nat) (ha:3≤a) (hb:2≤b) : 5≤a+b := by omega

#print axioms crossingDifference
#print axioms crossingDifferenceConverse
#print axioms commonPhase
#print axioms crossingBitRestoresLows
#print axioms tripleNotSignedKernel
#print axioms capCount
#print axioms minShoreInternal
#print axioms otherShoreInternal
#print axioms combinedCutCredit
end ThreeCutResponse108
