import Std

set_option warningAsError true
set_option autoImplicit false
set_option maxHeartbeats 2000000

namespace P3Entropy53
open Lean.Grind Std

/-- The three-output transform has determinant three.  This identity is in
    an arbitrary additive commutative group, not just integer coordinates. -/
theorem detThree {G : Type} [IntModule G] (a b c : G) :
    (a+b)+(b+c)-(a-b+c) = b+b+b := by
  grind

/-- Given the three outputs and the middle input, the remaining inputs are
    determined.  Equal outputs force equal triples of the middle inputs. -/
theorem reconstruction {G : Type} [IntModule G]
    (a b c a' b' c' : G)
    (hU : a+b = a'+b') (hV : b+c = b'+c')
    (hW : a-b+c = a'-b'+c') :
    (b-b')+(b-b')+(b-b') = 0 ∧
      (b=b' → a=a' ∧ c=c') := by
  constructor
  · grind
  · intro hb
    subst b'
    constructor <;> grind

/-- Exponent-three quotient labels: the third output label is determined
    by the first two, even though the input labels need not be injective. -/
theorem quotientRelation {G : Type} [IntModule G]
    {Q : Type} [IntModule Q] (f : G → Q)
    (hf : ∀ x y, f (x+y) = f x + f y)
    (hs : ∀ x y, f (x-y) = f x - f y)
    (hq : ∀ x, x+x+x = (0 : Q)) (a b c : G) :
    f (a-b+c) = f (a+b) + f (b+c) := by
  rw [hf, hs, hf, hf]
  have := hq (f b)
  grind

/-- The equality that converts two conditionally sampled zero-sum triples
    into the entropy submodularity diagram. -/
theorem conditionalCollision {G : Type} [IntModule G]
    (x₁ y₁ x₂ y₂ z : G)
    (h₁ : x₁+y₁+z=0) (h₂ : x₂+y₂+z=0) :
    x₁-y₂ = x₂-y₁ ∧
    x₁-(x₁-y₂)=y₂ ∧ (x₁-y₂)+y₁=x₂ := by
  grind

/-- The arithmetic implication for the entropy variables in any linearly
    ordered additive group. The Shannon inequalities themselves are hypotheses,
    not formalized entropy facts. -/
theorem entropyBudget {R : Type} [IntModule R] [LE R] [LT R]
    [IsLinearOrder R] [LawfulOrderLT R] [OrderedAdd R]
    (h hbar d i logS logR logC : R)
    (h1 : hbar = h-i) (h2 : hbar+d ≤ h+2•i)
    (h3 : hbar ≤ 4•d+logC) (h4 : logS+logR ≤ hbar)
    (h5 : i ≤ -logR) : logS+13•logR ≤ logC := by
  grind

/-- Nontrivial positive-degree curves avoiding the three base points of an
    involutive quadratic Cremona map cannot map to one another: both degree
    equations would hold. -/
theorem twoRichDegreeImpossible (d e : Nat) (hd : 0 < d)
    (h1 : e = 2*d) (h2 : d = 2*e) : False := by omega

/-- A same-curve image at three smooth base points has degree 2d-3. -/
theorem invariantRichDegree (d : Nat) (hd : 2 ≤ d)
    (h : d = 2*d-3) : d = 3 := by omega

/-- Exact rational exponent arithmetic, cleared of positive denominators. -/
theorem lightExponent : (7*9+5 : Nat) = 4*17 := by decide
theorem mixedExponent : (3*9-2*5 : Nat) = 17 := by decide
theorem cubicDominates : (17*13 : Nat) < 25*9 := by decide
theorem globalLowExponent : (3*27+25 : Nat) = 2*53 := by decide
theorem globalHighExponent : (2*27-1 : Nat) = 53 := by decide

#print axioms detThree
#print axioms reconstruction
#print axioms quotientRelation
#print axioms conditionalCollision
#print axioms entropyBudget
#print axioms twoRichDegreeImpossible
#print axioms invariantRichDegree
#print axioms lightExponent
#print axioms mixedExponent
#print axioms cubicDominates
#print axioms globalLowExponent
#print axioms globalHighExponent

end P3Entropy53
