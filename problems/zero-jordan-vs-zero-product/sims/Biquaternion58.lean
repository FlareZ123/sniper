import Lean
open Lean.Grind

namespace Biquaternion58

/-- The noncommutative polynomial clearing used before conjugating a factor.
No division or commutative-ring normalizer is assumed. -/
theorem clearProduct {R : Type} [Ring R] (z b : R) :
    (1+z)*b*(1-z)=b+(z*b-b*z)-z*b*z := by grind

/-- The inverse denominator is valid in both orders. -/
theorem clearInverse {R : Type} [Ring R] (z : R) :
    (1+z)*(1-z)=1-z*z ∧ (1-z)*(1+z)=1-z*z := by grind

/-- Odd-even conversion identity from Theorem 1 of the first note. -/
theorem evenCommutator {R : Type} [Ring R] (a b m n : R)
    (hmn : m*n=1) :
    a*b-b*a=(a*m)*(n*b)-(n*b)*(a*m)+ (n*(b*a*m)-(b*a*m)*n) := by
  have h₁ : (a*m)*(n*b)=a*b := by
    rw [Semiring.mul_assoc a m, ← Semiring.mul_assoc m n, hmn, Semiring.one_mul]
  have h₂ : (b*a*m)*n=b*a := by
    rw [Semiring.mul_assoc (b*a) m n, hmn, Semiring.mul_one]
  have h₃ : (n*b)*(a*m)=n*(b*a*m) := by
    rw [Semiring.mul_assoc n b, ← Semiring.mul_assoc b a m]
  rw [h₁,h₂,h₃]
  grind

/-- Same-coefficient pure directions anticommute. -/
theorem sameCoefficientAnti {R : Type} [Ring R] (s t w : R)
    (hst : t*s=-(s*t)) (hsw : w*s=s*w) (htw : w*t=t*w) :
    (s*w)*(t*w)+(t*w)*(s*w)=0 := by
  have h₁ : (s*w)*(t*w)=(s*t)*(w*w) := by
    rw [Semiring.mul_assoc s w, ← Semiring.mul_assoc w t, htw,
        Semiring.mul_assoc t w, ← Semiring.mul_assoc s t]
  have h₂ : (t*w)*(s*w)=(t*s)*(w*w) := by
    rw [Semiring.mul_assoc t w, ← Semiring.mul_assoc w s, hsw,
        Semiring.mul_assoc s w, ← Semiring.mul_assoc t s]
  rw [h₁,h₂,hst,Ring.neg_mul]
  grind

/-- First conjugation identity with the scalar parameter absorbed into u. -/
theorem conjugateSame {R : Type} [Ring R] (s u v : R)
    (hsu : u*s=s*u) (hsv : v*s=s*v) :
    (1+s*u)*(s*v)*(1-s*u) = s*v + (s*s)*(u*v-v*u) - (s*s)*s*(u*v*u) := by
  rw [clearProduct]
  have h₁ : (s*u)*(s*v)=(s*s)*(u*v) := by
    rw [Semiring.mul_assoc s u, ← Semiring.mul_assoc u s, hsu,
        Semiring.mul_assoc s u, ← Semiring.mul_assoc s s]
  have h₂ : (s*v)*(s*u)=(s*s)*(v*u) := by
    rw [Semiring.mul_assoc s v, ← Semiring.mul_assoc v s, hsv,
        Semiring.mul_assoc s v, ← Semiring.mul_assoc s s]
  have h₃ : (s*u)*(s*v)*(s*u)=(s*s)*s*(u*v*u) := by
    rw [h₁, Semiring.mul_assoc (s*s) (u*v), ← Semiring.mul_assoc (u*v) s,
        Semiring.mul_assoc u v s, hsv, ← Semiring.mul_assoc u s v,
        hsu, Semiring.mul_assoc s u v, Semiring.mul_assoc s (u*v) u,
        ← Semiring.mul_assoc (s*s) s]
  rw [h₃,h₁,h₂]
  grind

/-- Conjugation of a distinct anticommuting direction. -/
theorem conjugateOther {R : Type} [Ring R] (s t u v : R)
    (hst : t*s=-(s*t)) (hsu : u*s=s*u) (hsv : v*s=s*v)
    (htu : u*t=t*u) :
    (1+s*u)*(t*v)*(1-s*u) =
      t*v+(s*t)*(u*v+v*u)+(s*s)*t*(u*v*u) := by
  rw [clearProduct]
  have h₁ : (s*u)*(t*v)=(s*t)*(u*v) := by
    rw [Semiring.mul_assoc s u, ← Semiring.mul_assoc u t, htu,
      Semiring.mul_assoc t u, ← Semiring.mul_assoc s t]
  have h₂ : (t*v)*(s*u)=(t*s)*(v*u) := by
    rw [Semiring.mul_assoc t v, ← Semiring.mul_assoc v s, hsv,
      Semiring.mul_assoc s v, ← Semiring.mul_assoc t s]
  have h₃ : (s*u)*(t*v)*(s*u)=-((s*s)*t*(u*v*u)) := by
    rw [h₁, Semiring.mul_assoc (s*t) (u*v), ← Semiring.mul_assoc (u*v) s,
      Semiring.mul_assoc u v s, hsv, ← Semiring.mul_assoc u s v,
      hsu, Semiring.mul_assoc s u v, Semiring.mul_assoc s (u*v) u,
      ← Semiring.mul_assoc (s*t) s, Semiring.mul_assoc s t s,
      hst, Ring.mul_neg, ← Semiring.mul_assoc s s, Ring.neg_mul]
  rw [h₃,h₁,h₂,hst,Ring.neg_mul]
  grind

/-- Scalar component under the same cleared conjugation. -/
theorem conjugateScalar {R : Type} [Ring R] (s u b : R)
    (hsu : u*s=s*u) (hsb : b*s=s*b) :
    (1+s*u)*b*(1-s*u) = b+s*(u*b-b*u)-(s*s)*(u*b*u) := by
  rw [clearProduct]
  have h₁ : b*(s*u)=s*(b*u) := by
    rw [← Semiring.mul_assoc b s u, hsb, Semiring.mul_assoc s b u]
  have h₂ : (s*u)*b*(s*u)=(s*s)*(u*b*u) := by
    rw [Semiring.mul_assoc s u b, Semiring.mul_assoc s (u*b),
      ← Semiring.mul_assoc (u*b) s, Semiring.mul_assoc u b s, hsb,
      ← Semiring.mul_assoc u s b, hsu, Semiring.mul_assoc s u b,
      Semiring.mul_assoc s (u*b) u, ← Semiring.mul_assoc s s]
  rw [h₁,h₂]
  grind

/-- Four-variable sign symmetry forces the alternating obstruction to vanish.
The hypothesis h13 is precisely the polarized shared-commutator identity. -/
theorem alternatingFour {I E : Type} [IntModule E] (f : I → I → I → I → E)
    (h12 : ∀ a b c d, f b a c d = -(f a b c d))
    (h34 : ∀ a b c d, f a b d c = -(f a b c d))
    (h13 : ∀ a b c d, f c b a d = -(f a b c d))
    (hpair : ∀ a b c d, f c d a b = -(f a b c d))
    (h2 : ∀ x : E, x+x=0 → x=0) (a b c d : I) : f a b c d=0 := by
  have q₁ := h13 a b c d
  have q₂ := h12 c b a d
  have q₃ := h13 b c a d
  have q₄ := h34 a c b d
  have q₅ := h13 a c d b
  have q₆ := h12 d c a b
  have q₇ := hpair a b c d
  apply h2
  grind

abbrev V := Fin 16

def vadd (x y : V) : V := Fin.ofNat 16 (x.val ^^^ y.val)

def pair (x y : V) : Bool :=
  ((x.val.testBit 0 && y.val.testBit 1) ^^ (x.val.testBit 1 && y.val.testBit 0)) ^^
  ((x.val.testBit 2 && y.val.testBit 3) ^^ (x.val.testBit 3 && y.val.testBit 2))

/-- A common anticommuting direction for any distinct nonzero pair. -/
theorem commonAnti : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∃ t : V, pair x t = true ∧ pair y t = true := by decide

/-- Every nonzero direction occurs as the sum of an anticommuting pair. -/
theorem antiRepresent : ∀ z : V, z≠0 → ∃ x : V, pair x z = true := by decide

/-- The commuting-decomposition graph for z has three mutually
nonorthogonal unordered decompositions. This is its exact pair condition. -/
theorem commuteDecomp : ∀ z x y : V, (z≠0 ∧ x≠0 ∧ x≠z ∧ y≠0 ∧ y≠z ∧
    pair x z = false ∧ pair y z = false ∧ y≠x ∧ y≠vadd x z) →
    pair x y = true := by decide

/-- The alternative quaternion plane is perpendicular to x+y and has
nonzero common projection of x,y; s,t give a symplectic basis. -/
theorem alternativePlane : ∀ x y : V, pair x y = true →
    ∃ s t : V, pair s t = true ∧ pair s (vadd x y) = false ∧
      pair t (vadd x y) = false ∧ pair x t = true := by decide

/-- For every conjugating direction x and target z, a commuting pair
representing z can be chosen entirely outside {0,x}. -/
theorem spectator : ∀ x z : V, x≠0 → z≠0 →
    ∃ y : V, y≠0 ∧ y≠z ∧ y≠x ∧ y≠vadd x z ∧ pair y z = false := by decide

#print axioms clearProduct
#print axioms clearInverse
#print axioms evenCommutator
#print axioms sameCoefficientAnti
#print axioms conjugateSame
#print axioms conjugateOther
#print axioms conjugateScalar
#print axioms alternatingFour
#print axioms commonAnti
#print axioms antiRepresent
#print axioms commuteDecomp
#print axioms alternativePlane
#print axioms spectator

end Biquaternion58
