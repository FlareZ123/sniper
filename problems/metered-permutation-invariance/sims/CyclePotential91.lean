import Std

namespace CyclePotential91

/-- The order on integer-valued vectors is pointwise. -/
def LeV {S : Type} (f g : S → Int) : Prop := ∀ x, f x ≤ g x

def scale {S : Type} (a : Nat) (f : S → Int) : S → Int :=
  fun x => (a : Int) * f x

def iter {S : Type} (T : (S → Int) → (S → Int)) : Nat → (S → Int) → (S → Int)
  | 0, f => f
  | k+1, f => T (iter T k f)

theorem scale_mono {S : Type} (a : Nat) {f g : S → Int} (h : LeV f g) :
    LeV (scale a f) (scale a g) := by
  intro x
  exact Int.mul_le_mul_of_nonneg_left (h x) (Int.natCast_nonneg a)

theorem scale_mul {S : Type} (a b : Nat) (f : S → Int) :
    scale a (scale b f) = scale (a*b) f := by
  funext x
  simp [scale, Int.natCast_mul, Int.mul_assoc]

theorem scale_comm {S : Type} (a b : Nat) (f : S → Int) :
    scale a (scale b f) = scale b (scale a f) := by
  rw [scale_mul, scale_mul, Nat.mul_comm a b]

/-- A signed subinvariant vector yields every integer power inequality.
    No irreducibility, stationarity, or positivity of the vector is assumed. -/
theorem iterate_certificate {S : Type} (T : (S → Int) → (S → Int))
    (mono : ∀ {f g}, LeV f g → LeV (T f) (T g))
    (hom : ∀ a f, T (scale a f) = scale a (T f))
    (p q : Nat) (f : S → Int) (h : LeV (scale q f) (scale p (T f)))
    (k : Nat) : LeV (scale (q^k) f) (scale (p^k) (iter T k f)) := by
  induction k with
  | zero => simp [iter]; intro x; exact Int.le_refl _
  | succ k ih =>
    have ht := mono ih
    rw [hom, hom] at ht
    have hh := scale_mono (q^k) h
    rw [scale_mul, ← Nat.pow_succ, scale_comm (q^k) p] at hh
    have h2 := scale_mono p ht
    rw [scale_mul] at hh
    rw [scale_mul, scale_mul, Nat.mul_comm p (p^k), ← Nat.pow_succ] at h2
    intro x
    exact Int.le_trans (hh x) (h2 x)

#print axioms scale_mono
#print axioms scale_mul
#print axioms scale_comm
#print axioms iterate_certificate

end CyclePotential91
