import Std
open Lean.Grind

/- Coordinate core of the low-rank square formula, with the precise exterior
   contraction linearity and anticommutator assumptions. -/
namespace ExteriorLengthAgent17
variable {R : Type} [CommRing R]
variable {U V : Type}
abbrev E (R U V : Type) := (U → R) × (V → R)

def mul (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (x y : E R U V) : E R U V :=
  (fun i => C y.2 x.1 i + s * C x.2 y.1 i,
   fun j => y.1 e * x.2 j + s * x.1 e * y.2 j)

def square (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (y x : E R U V) := mul s C e y (mul s C e y x)

def factor (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (y : E R U V) (t : V → R) (a b : R) : E R U V :=
  (fun i => a * C y.2 y.1 i + s * y.1 e * C t y.1 i - s * C t (C y.2 y.1) i,
   fun j => (C t y.1 e + s * b + s * y.1 e * a) * y.2 j + y.1 e * y.1 e * t j)

theorem square_factor (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (x y : E R U V) (hs : s * s = 1)
    (hV : ∀ a b z t u i, C (fun j => a * z j + b * t j) u i = a * C z u i + b * C t u i)
    (hU : ∀ a b z u w i, C z (fun j => a * u j + b * w j) i = a * C z u i + b * C z w i)
    (hsq : ∀ z u i, C z (C z u) i = 0)
    (hanti : ∀ z t u i, C z (C t u) i = - C t (C z u) i) :
    square s C e y x = factor s C e y x.2 (x.1 e) (C y.2 x.1 e) := by
  apply Prod.ext
  · funext i
    simp only [square, mul, factor]
    rw [hV]
    have heq : (fun i => C x.2 y.1 i + s * C y.2 x.1 i) =
        (fun i => 1 * C x.2 y.1 i + s * C y.2 x.1 i) := by
      funext j
      grind
    rw [heq, hU, hsq, hanti y.2 x.2]
    grind
  · funext j
    simp only [square, mul, factor]
    grind

-- The t=z input and the two scalar inputs of the factorization lie in
-- span{(C_z u,0),(0,z)}. These are pointwise coordinate identities.
theorem factor_along_dual (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (y : E R U V) (a b : R)
    (hsq : ∀ z u i, C z (C z u) i = 0) :
    (factor s C e y y.2 a b).1 =
      (fun i => (a + s * y.1 e) * C y.2 y.1 i) ∧
    (factor s C e y y.2 a b).2 =
      (fun j => (C y.2 y.1 e + s * b + s * y.1 e * a + y.1 e * y.1 e) * y.2 j) := by
  constructor
  · funext i
    simp only [factor, hsq]
    grind
  · funext j
    simp only [factor]
    grind

-- Product factors on a low-rank image: preservation and one annihilator
-- suffice, without commutativity of the ambient operators.
def applyWords {A : Type} (fs : List (A → A)) (x : A) : A :=
  fs.foldr (fun f a => f a) x

theorem applyWords_preserve {A : Type} (P : A → Prop)
    (fs : List (A → A)) (x : A) (hx : P x)
    (h : ∀ f ∈ fs, ∀ a, P a → P (f a)) : P (applyWords fs x) := by
  induction fs with
  | nil => exact hx
  | cons f fs ih =>
    simp only [applyWords, List.foldr_cons]
    exact h f (by simp) _ (ih (fun g hg => h g (by simp [hg])))

theorem applyWords_zero {A : Type} (P : A → Prop) (zero : A)
    (fs : List (A → A)) (x : A) (hx : P x)
    (hpres : ∀ f ∈ fs, ∀ a, P a → P (f a))
    (hzero : ∀ f ∈ fs, f zero = zero)
    (hkill : ∃ f ∈ fs, ∀ a, P a → f a = zero) :
    applyWords fs x = zero := by
  induction fs with
  | nil => simp at hkill
  | cons f fs ih =>
    simp only [applyWords, List.foldr_cons]
    obtain ⟨g, hg, hk⟩ := hkill
    simp only [List.mem_cons] at hg
    rcases hg with h | h
    · subst g
      apply hk
      exact applyWords_preserve P fs x hx (fun z hz => hpres z (by simp [hz]))
    · have htail : applyWords fs x = zero := ih
          (fun z hz => hpres z (by simp [hz]))
          (fun z hz => hzero z (by simp [hz])) ⟨g,h,hk⟩
      change f (applyWords fs x) = zero
      rw [htail, hzero f (by simp)]

-- A short span transfers through a square-zero complement. This identity
-- is used over each local factor, and survives arbitrary quotients.
theorem comb_expand (mul : R → R → R) (x y a b : R)
    (hadd : ∀ x y z, mul (x + y) z = mul x z + mul y z)
    (hadd' : ∀ x y z, mul x (y + z) = mul x y + mul x z)
    (hzero : mul (x - a) (y - b) = 0) :
    mul x y = mul a y + mul x b - mul a b := by
  have hx : x = a + (x-a) := by grind
  have hy : y = b + (y-b) := by grind
  calc
    mul x y = mul (a+(x-a)) (b+(y-b)) := by rw [← hx, ← hy]
    _ = mul a b + mul a (y-b) + (mul (x-a) b + mul (x-a) (y-b)) := by
      rw [hadd, hadd', hadd']
    _ = mul a y + mul x b - mul a b := by
      have h1 : mul a y = mul a b + mul a (y-b) := by
        calc
          mul a y = mul a (b+(y-b)) := congrArg (mul a) hy
          _ = _ := hadd' a b (y-b)
      have h2 : mul x b = mul a b + mul (x-a) b := by
        calc
          mul x b = mul (a+(x-a)) b := congrArg (fun z => mul z b) hx
          _ = _ := hadd a (x-a) b
      grind

#print axioms square_factor
#print axioms factor_along_dual
#print axioms applyWords_preserve
#print axioms applyWords_zero
#print axioms comb_expand
end ExteriorLengthAgent17
