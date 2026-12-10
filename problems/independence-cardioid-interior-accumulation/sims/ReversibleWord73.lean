import Std
set_option warningAsError true

namespace ReversibleWord73
open Lean.Grind
variable {F : Type} [Field F]

def A (a c x : F) : F := c/(x-a)
def B (a c x : F) : F := a+c/x

-- Two inverse substitutions extract a product with scaled parameter.
theorem binary_inverse (lam t x y : F) (ht : t ≠ 0)
    (hx : x ≠ 0) (hy : y ≠ 0) :
    lam/((1+(t/x-1))*(1+(t/y-1))) = (lam/(t*t))*x*y := by grind

-- Multiplicative recovery of the affine shift from the inverse map.
theorem affine_product (a c x : F) (hx : x ≠ 0) :
    x * B a c x = a*x+c := by
  simp only [B]
  grind

theorem affine_shift (a c x : F) (ha : a ≠ 0) (hx : x ≠ 0) :
    (1/a)*x*B a c x = x+c/a := by
  simp only [B]
  grind

-- The conjugate substitution at a scaled value really has this form.
theorem scaled_mobius (beta t x : F) (hb : beta ≠ 0)
    (hx : x ≠ -beta) :
    beta*(t/(1+x/beta)) = A (-beta) (beta*beta*t) x := by
  simp only [A]
  grind

-- All remaining field operations are exact once the analytic argument
-- has supplied c, -c and the reciprocals of a and c.
theorem generatesField
    (P : F → Prop) (a c : F) (ha : a ≠ 0) (hc : c ≠ 0)
    (hA : P a) (hC : P c) (hNC : P (-c))
    (hia : P (1/a)) (hic : P (1/c))
    (hm : ∀ x y, P x → P y → P (x*y))
    (hi : ∀ x, P x → x ≠ 0 → P (B a c x)) :
    P 1 ∧ P (-1) ∧
      (∀ x, P x → P (-x)) ∧
      (∀ x, P x → x ≠ 0 → P (1/x)) ∧
      (∀ x y, P x → P y → P (x+y)) := by
  have hOne : P 1 := by
    have h := hm a (1/a) hA hia
    have he : a*(1/a) = 1 := by grind
    simpa only [he] using h
  have hMinus : P (-1) := by
    have h := hm (-c) (1/c) hNC hic
    have he : (-c)*(1/c) = -1 := by grind
    simpa only [he] using h
  have hneg : ∀ x, P x → P (-x) := by
    intro x hx
    have h := hm _ _ hMinus hx
    have he : (-1 : F)*x = -x := by grind
    simpa only [he] using h
  let s := c/a
  have hs : s ≠ 0 := by dsimp [s]; grind
  have hS : P s := by
    have h := hm c (1/a) hC hia
    have he : c*(1/a) = s := by dsimp [s]; grind
    simpa only [he] using h
  have hSI : P (1/s) := by
    have h := hm a (1/c) hA hic
    have he : a*(1/c) = 1/s := by dsimp [s]; grind
    simpa only [he] using h
  have hshift : ∀ x, P x → P (x+s) := by
    intro x hx
    by_cases hz : x = 0
    · subst x
      have he : 0+s = s := by grind
      simpa only [he] using hS
    · have h := hm _ _ (hm _ _ hia hx) (hi _ hx hz)
      have he : (1/a)*x*B a c x = x+s := by
        simpa [s] using affine_shift a c x ha hz
      simpa only [he] using h
  have haddone : ∀ x, P x → P (x+1) := by
    intro x hx
    have h := hm _ _ (hshift _ (hm _ _ hS hx)) hSI
    have he : (s*x+s)*(1/s) = x+1 := by grind
    simpa only [he] using h
  have hsubone : ∀ x, P x → P (x-1) := by
    intro x hx
    have h := hneg _ (haddone _ (hneg x hx))
    have he : -(-x+1) = x-1 := by grind
    simpa only [he] using h
  have hsuba : ∀ x, P x → P (x-a) := by
    intro x hx
    have h := hm _ _ (hsubone _ (hm _ _ hx hia)) hA
    have he : (x*(1/a)-1)*a = x-a := by grind
    simpa only [he] using h
  have hinv : ∀ x, P x → x ≠ 0 → P (1/x) := by
    intro x hx hz
    have h := hm _ _ (hsuba _ (hi _ hx hz)) hic
    have he : (B a c x-a)*(1/c) = 1/x := by simp only [B]; grind
    simpa only [he] using h
  have hadd : ∀ x y, P x → P y → P (x+y) := by
    intro x y hx hy
    by_cases hz : y = 0
    · subst y
      have he : x+0 = x := by grind
      simpa only [he] using hx
    · have h := hm _ _ (haddone _ (hm _ _ hx (hinv _ hy hz))) hy
      have he : (x*(1/y)+1)*y = x+y := by grind
      simpa only [he] using h
  exact ⟨hOne, hMinus, hneg, hinv, hadd⟩

-- A reversible word with a final invertible factor yields the inverse
-- of that factor by composing the inverse word with its preceding part.
theorem factor_inverse_preserves {X : Type} (P : X → Prop)
    (g h gi gInv : X → X) (hleft : ∀ x, P x → P (h x))
    (hinv : ∀ x, P x → P (gi x))
    (heq : ∀ x, gi (h (g x)) = x) (hg : ∀ x, g (gInv x) = x) :
    ∀ x, P x → P (gInv x) := by
  intro x hx
  have hh := hinv _ (hleft _ hx)
  have he := heq (gInv x)
  rw [hg] at he
  rwa [he] at hh

#print axioms binary_inverse
#print axioms affine_product
#print axioms affine_shift
#print axioms scaled_mobius
#print axioms generatesField
#print axioms factor_inverse_preserves
end ReversibleWord73
