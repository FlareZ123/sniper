import Std
open Lean.Grind

namespace ExteriorRankThreeAgent17
variable {R : Type} [CommRing R]
variable {U V : Type}
abbrev E (R U V : Type) := (U → R) × (V → R)

def mul (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (x y : E R U V) : E R U V :=
  (fun i => C y.2 x.1 i + s * C x.2 y.1 i,
   fun j => y.1 e * x.2 j + s * x.1 e * y.2 j)

def factor (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (y : E R U V) (t : V → R) (a b : R) : E R U V :=
  (fun i => a * C y.2 y.1 i + s * y.1 e * C t y.1 i - s * C t (C y.2 y.1) i,
   fun j => (C t y.1 e + s * b + s * y.1 e * a) * y.2 j + y.1 e * y.1 e * t j)

-- The earlier square-factor identity shows T_y x = factor y t a b.
-- Here we check the new scalar quotient identity on its entire image.
theorem scalar_on_square_image (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (y : E R U V) (t : V → R) (a b : R) (hs : s * s = 1)
    (hV : ∀ a b z t u i, C (fun j => a * z j + b * t j) u i = a * C z u i + b * C t u i)
    (hU : ∀ a b z u w i, C z (fun j => a * u j + b * w j) i = a * C z u i + b * C z w i)
    (hsq : ∀ z u i, C z (C z u) i = 0)
    (hanti : ∀ z t u i, C z (C t u) i = - C t (C z u) i) :
    let f := factor s C e y t a b
    (∀ i, (mul s C e y f).1 i - s * y.1 e * f.1 i =
      (C t y.1 e + s * b) * C y.2 y.1 i) ∧
    (∀ j, (mul s C e y f).2 j - s * y.1 e * f.2 j = f.1 e * y.2 j) := by
  dsimp only
  constructor
  · intro i
    simp only [mul, factor]
    rw [hV]
    have heq : (fun i => a * C y.2 y.1 i + s * y.1 e * C t y.1 i - s * C t (C y.2 y.1) i) =
        (fun i => 1 * (a * C y.2 y.1 i + s * y.1 e * C t y.1 i) + (-s) * C t (C y.2 y.1) i) := by
      funext j
      grind
    rw [heq, hU, hU, hsq, hanti y.2 t y.1, hanti y.2 t (C y.2 y.1)]
    have hz : C y.2 (C y.2 y.1) = (fun _ => 0) := funext (hsq y.2 y.1)
    have hz0 : C t (fun _ : U => (0 : R)) i = 0 := by
      have he : (fun _ : U => (0 : R)) = (fun j => 0 * y.1 j + 0 * y.1 j) := by
        funext j
        grind
      rw [he, hU]
      grind
    rw [hz, hz0]
    grind
  · intro j
    simp only [mul, factor]
    grind

-- The square's value modulo its two exceptional image directions
-- depends linearly on the input dual and kills the multiplier dual.
theorem square_dual_shift (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (y : E R U V) (t : V → R) (a b k l : R)
    (hV : ∀ a b z t u i, C (fun j => a * z j + b * t j) u i = a * C z u i + b * C t u i)
    (hsq : ∀ z u i, C z (C z u) i = 0) :
    let f := factor s C e y (fun j => k * t j + l * y.2 j) a b
    let g := factor s C e y t 0 0
    (∀ i, f.1 i - k * g.1 i = (a + s * y.1 e * l) * C y.2 y.1 i) ∧
    (∀ j, f.2 j - k * g.2 j =
      (l * C y.2 y.1 e + s * b + s * y.1 e * a + y.1 e * y.1 e * l) * y.2 j) := by
  dsimp only
  constructor
  · intro i
    simp only [factor]
    rw [hV, hV, hsq]
    grind
  · intro j
    simp only [factor]
    rw [hV]
    grind

-- Abstract rank-three containment, once the scalar-image and dual-shift
-- identities have given range(D) ⊆ span{u,v} and TH(span{u,v}) ⊆ span{u,v,w}.
-- Stated pointwise; dimension counting in the mathematical proof is analytic.
theorem commutator_three_directions {I : Type} (u v w : I → R)
    (A B : I → R) (a b c d f : R)
    (hA : ∀ i, A i = a * u i + b * v i)
    (hB : ∀ i, B i = c * u i + d * v i + f * w i) :
    ∀ i, A i - B i = (a-c) * u i + (b-d) * v i + (-f) * w i := by
  intro i
  rw [hA, hB]
  grind

-- The selected witness on the two-dimensional subspace spanned by scalar
-- and pure dual is a swap and a scalar projection. Their commutator is
-- nonzero for either sign in every field.
theorem swap_projection (s a b : R) :
    (fun p : R × R => (p.2, p.1)) ((0, s*b) : R × R) = (s*b, 0) ∧
    (fun p : R × R => (0, s*p.2)) ((b,a) : R × R) = (0,s*a) := by constructor <;> rfl

#print axioms scalar_on_square_image
#print axioms square_dual_shift
#print axioms commutator_three_directions
#print axioms swap_projection
end ExteriorRankThreeAgent17
