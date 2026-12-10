import Std
set_option warningAsError true

namespace ZeroField113
open Lean.Grind
variable {F : Type} [Field F]

def A (a x : F) : F := -a*a/(x-a)
def B (a x : F) : F := a-a*a/x

-- Sphere exceptional points are handled separately in the manuscript.
-- These identities concern only finite values away from their poles.
theorem inverse_product (a x : F) (hx : x ≠ 0) (hxa : x ≠ a) :
    A a x * B a x = -(a*a*a)/x := by
  simp only [A, B]
  grind

theorem affine_product (a x : F) (hx : x ≠ 0) :
    x * B a x = a*x-a*a := by
  simp only [B]
  grind

theorem inverse_formula (a x : F) (_ha : a ≠ 0) (_hx : x ≠ 0) :
    A a (x+a) = -a*a/x := by
  simp only [A]
  grind

theorem cancel_product (b a : F) (hb : b ≠ 0) (ha : a ≠ 0) :
    -b/(b*a) = -(1/a) := by grind

-- Algebraic generation of the field: no topological limit needed to
-- obtain either -1 or a^{-1}. a^2 != 1 is automatic for nonreal a.
theorem generatesField
    (P : F → Prop) (a : F) (ha : a ≠ 0) (ha2 : a*a ≠ 1)
    (_h0 : P 0) (_h1 : P 1) (hA : P a)
    (hm : ∀ x y, P x → P y → P (x*y))
    (hf : ∀ x, P x → x ≠ a → P (A a x))
    (hi : ∀ x, P x → x ≠ 0 → P (B a x)) :
    P (-1) ∧ P (1/a) ∧
      (∀ x, P x → P (-x)) ∧
      (∀ x, P x → x ≠ 0 → P (1/x)) ∧
      (∀ x y, P x → P y → P (x+y)) := by
  have ha3 : P (a*a*a) := hm _ _ (hm a a hA hA) hA
  have hn3 : a*a*a ≠ 0 := by grind
  have hd3 : a*a*a ≠ a := by grind
  have hminus : P (-1) := by
    have h := hm _ _ (hf _ ha3 hd3) (hi _ ha3 hn3)
    rw [inverse_product a (a*a*a) hn3 hd3] at h
    have he : -(a*a*a)/(a*a*a) = -1 := by grind
    rw [he] at h
    exact h
  have hneg : ∀ x, P x → P (-x) := by
    intro x hx
    have h := hm _ _ hminus hx
    have he : (-1 : F)*x = -x := by grind
    simpa only [he] using h
  have hinva : P (1/a) := by
    by_cases h3 : a*a*a = 1
    · have h := hm a a hA hA
      have he : a*a = 1/a := by grind
      simpa only [he] using h
    · have ha4 : P (a*a*a*a) := hm _ _ ha3 hA
      have hn4 : a*a*a*a ≠ 0 := by grind
      have hd4 : a*a*a*a ≠ a := by grind
      have h := hm _ _ (hf _ ha4 hd4) (hi _ ha4 hn4)
      rw [inverse_product a (a*a*a*a) hn4 hd4] at h
      have he : -(a*a*a)/(a*a*a*a) = -(1/a) := cancel_product _ _ hn3 ha
      rw [he] at h
      have h' := hneg _ h
      have he' : -(-(1/a)) = 1/a := by grind
      simpa only [he'] using h'
  have hsuba : ∀ x, P x → P (x-a) := by
    intro x hx
    by_cases hz : x = 0
    · subst x
      have he : 0-a = -a := by grind
      simpa only [he] using hneg a hA
    · have h := hm _ _ (hm _ _ hx (hi _ hx hz)) hinva
      rw [affine_product a x hz] at h
      have he : (a*x-a*a)*(1/a) = x-a := by grind
      simpa only [he] using h
  have hsubone : ∀ x, P x → P (x-1) := by
    intro x hx
    have h := hm _ _ (hsuba (a*x) (hm a x hA hx)) hinva
    have he : (a*x-a)*(1/a) = x-1 := by grind
    simpa only [he] using h
  have haddone : ∀ x, P x → P (x+1) := by
    intro x hx
    have h := hneg _ (hsubone _ (hneg x hx))
    have he : -(-x-1) = x+1 := by grind
    simpa only [he] using h
  have hadda : ∀ x, P x → P (x+a) := by
    intro x hx
    have h := hneg _ (hsuba _ (hneg x hx))
    have he : -(-x-a) = x+a := by grind
    simpa only [he] using h
  have hinv : ∀ x, P x → x ≠ 0 → P (1/x) := by
    intro x hx hn
    have hxa : x+a ≠ a := by grind
    have h := hf (x+a) (hadda x hx) hxa
    rw [inverse_formula a x ha hn] at h
    have hcoeff := hneg _ (hm _ _ hinva hinva)
    have h' := hm _ _ h hcoeff
    have he : (-a*a/x)*(-(1/a*(1/a))) = 1/x := by grind
    simpa only [he] using h'
  have hadd : ∀ x y, P x → P y → P (x+y) := by
    intro x y hx hy
    by_cases hz : y = 0
    · subst y
      have he : x+0 = x := by grind
      simpa only [he] using hx
    · have h := hm _ _ (haddone _ (hm _ _ hx (hinv _ hy hz))) hy
      have he : (x*(1/y)+1)*y = x+y := by grind
      simpa only [he] using h
  exact ⟨hminus, hinva, hneg, hinv, hadd⟩

#print axioms inverse_product
#print axioms affine_product
#print axioms inverse_formula
#print axioms cancel_product
#print axioms generatesField
end ZeroField113
