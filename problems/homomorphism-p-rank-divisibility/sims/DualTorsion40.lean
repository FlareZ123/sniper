import Std

/-! Core checks for the dual-tensor, coloured spectrum construction.
The ambient finite-module duality, finite counting, and group correspondence
are proved in prose, not claimed as formalized here. -/
namespace DualTorsion40

open Classical

/-- The descended two-variable form is well-defined when both fibers are respected. -/
theorem descend₂ {X Y Z : Type} (q : X → Y)
    (surj : ∀ y, ∃ x, q x = y) (b : X → X → Z)
    (h₁ : ∀ x x' y, q x = q x' → b x y = b x' y)
    (h₂ : ∀ x y y', q y = q y' → b x y = b x y') :
    ∃ c : Y → Y → Z, ∀ x y, c (q x) (q y) = b x y := by
  let s : Y → X := fun y => Classical.choose (surj y)
  have hs : ∀ y, q (s y) = y := fun y => Classical.choose_spec (surj y)
  refine ⟨fun u v => b (s u) (s v), ?_⟩
  intro x y
  exact (h₁ (s (q x)) x (s (q y)) (hs (q x))).trans
    (h₂ x (s (q y)) y (hs (q y)))

/-- Surjective pullback is injective on forms. -/
theorem pullback_injective {X Y Z : Type} (q : X → Y)
    (surj : ∀ y, ∃ x, q x = y) (b c : Y → Y → Z)
    (h : ∀ x x', b (q x) (q x') = c (q x) (q x')) : b = c := by
  funext y y'
  obtain ⟨x, hx⟩ := surj y
  obtain ⟨x', hx'⟩ := surj y'
  rw [← hx, ← hx']
  exact h x x'

/-- The image of a block diagonal contraction is the product of its images. -/
theorem block_image {X₁ X₂ Y₁ Y₂ : Type} (f : X₁ → Y₁) (g : X₂ → Y₂)
    (u : Y₁) (v : Y₂) :
    (∃ x : X₁ × X₂, (f x.1, g x.2) = (u,v)) ↔
    (∃ a, f a = u) ∧ (∃ b, g b = v) := by
  constructor
  · rintro ⟨⟨a,b⟩, h⟩
    exact ⟨⟨a, congrArg Prod.fst h⟩, ⟨b, congrArg Prod.snd h⟩⟩
  · rintro ⟨⟨a,ha⟩,⟨b,hb⟩⟩
    exact ⟨(a,b), by rw [ha,hb]⟩

/-- A common kernel of the old rows and the new annihilator rows is the intersection. -/
theorem colour_restrict {X Y : Type} (old : X → Prop) (row : Y → X → Prop)
    (inside : X → Prop) (h : ∀ x, (∀ a, row a x) ↔ inside x) (x : X) :
    (old x ∧ ∀ a, row a x) ↔ old x ∧ inside x := by
  exact and_congr_right (fun _ => h x)

/-- The exponent in the injection-extension polynomial is nonnegative. -/
theorem extension_exponent (ls rs lt rt : Nat)
    (hs : rs ≤ ls) (ht : rt ≤ lt) (hp : ls-rs ≤ lt-rt) :
    (lt-rt-(ls-rs)) + (ls-rs) = lt-rt := by omega

def fall (x p : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => fall x p n * (x-p^n)

def tail (x p r : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => tail x p r n * (x-p^(r+n))

theorem fall_split (x p r n : Nat) :
    fall x p (r+n) = fall x p r * tail x p r n := by
  induction n with
  | zero => simp [tail]
  | succ n ih =>
    rw [Nat.add_succ, fall, ih, tail, Nat.mul_assoc]

/-- Exact polynomial division is only by a p-power, with no nonunit factors. -/
theorem injection_split (x p rs n ds dt : Nat) (h : ds ≤ dt) :
    (x^ds * fall x p rs) * (x^(dt-ds) * tail x p rs n) =
    x^dt * fall x p (rs+n) := by
  rw [fall_split]
  have hh : ds + (dt-ds) = dt := by omega
  calc
    (x^ds * fall x p rs) * (x^(dt-ds) * tail x p rs n) =
        (x^ds * x^(dt-ds)) * (fall x p rs * tail x p rs n) := by ac_rfl
    _ = x^dt * (fall x p rs * tail x p rs n) := by rw [← Nat.pow_add, hh]

/-- Every solution of a linear lift equation is a unique translate of the kernel.
Abstract group operations are explicit hypotheses, not axioms. -/
theorem translate_fiber {X Y : Type} (f : X → Y) (add sub : X → X → X)
    (zero : Y) (a : X)
    (hsub : ∀ x, f x = f a → f (sub x a) = zero)
    (hadd : ∀ k, f k = zero → f (add a k) = f a)
    (hleft : ∀ k, sub (add a k) a = k)
    (hright : ∀ x, add a (sub x a) = x) :
    ∀ x, f x = f a ↔ ∃ k, f k = zero ∧ add a k = x := by
  intro x
  constructor
  · intro hx
    exact ⟨sub x a,hsub x hx,hright x⟩
  · rintro ⟨k,hk,hx⟩
    rw [← hx]
    exact hadd k hk

theorem translate_unique {X : Type} (add sub : X → X → X) (a k l : X)
    (hleft : ∀ j, sub (add a j) a = j) (h : add a k = add a l) : k = l := by
  have hh := congrArg (fun x => sub x a) h
  simpa [hleft] using hh

#print axioms descend₂
#print axioms pullback_injective
#print axioms block_image
#print axioms colour_restrict
#print axioms extension_exponent
#print axioms fall_split
#print axioms injection_split
#print axioms translate_fiber
#print axioms translate_unique

end DualTorsion40
