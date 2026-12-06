import Std
open Lean.Grind

/- Scalar-coordinate core only: the assumptions are precisely linearity of contraction
   in its exterior argument, square-zero of the first contraction, and its action on 1. -/
namespace ExteriorGateAgent30
variable {R : Type} [CommRing R]
variable {U V : Type}

abbrev E (R U V : Type) := (U → R) × (V → R)

def mul (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (x y : E R U V) : E R U V :=
  (fun i => C y.2 x.1 i + s * C x.2 y.1 i,
   fun j => y.1 e * x.2 j + s * x.1 e * y.2 j)

def gate (s : R) (C : (V → R) → (U → R) → U → R) (e : U)
    (one : U → R) (v : V → R) (y : E R U V) : E R U V :=
  mul s C e (one, v) (mul s C e (one, v) y)

theorem gate_left (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (one : U → R) (v : V → R) (y : E R U V)
    (hunit : ∀ z i, C z one i = 0)
    (hsmul : ∀ c u i, C v (fun j => c * u j) i = c * C v u i)
    (hsq : ∀ u i, C v (C v u) i = 0) :
    (gate s C e one v y).1 = (fun _ => 0) := by
  funext i
  simp only [gate, mul, hunit]
  have heq : (fun i => 0 + s * C v y.1 i) = (fun i => s * C v y.1 i) := by
    funext j
    grind
  rw [heq, hsmul, hsq]
  grind

theorem gate_right (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (one : U → R) (v : V → R) (y : E R U V)
    (hs : s * s = 1) (he : one e = 1)
    (hunit : ∀ z i, C z one i = 0) (j : V) :
    (gate s C e one v y).2 j = y.2 j + s * (C v y.1 e + y.1 e) * v j := by
  simp only [gate, mul, hunit, he]
  grind

theorem gate_adjusted (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (one : U → R) (v z : V → R) (u : U → R)
    (hs : s * s = 1) (he : one e = 1)
    (hunit : ∀ z i, C z one i = 0)
    (hsmul : ∀ c u i, C v (fun j => c * u j) i = c * C v u i)
    (hsq : ∀ u i, C v (C v u) i = 0) :
    gate s C e one v (u, fun j => z j - s * (C v u e + u e) * v j) =
      (fun _ => 0, z) := by
  apply Prod.ext
  · exact gate_left s C e one v _ hunit hsmul hsq
  · funext j
    rw [gate_right s C e one v _ hs he hunit]
    grind

theorem probe (s : R) (C : (V → R) → (U → R) → U → R)
    (e : U) (one : U → R) (v z : V → R) (t : E R U V)
    (hs : s * s = 1) (he : one e = 1)
    (hunit : ∀ z i, C z one i = 0)
    (hsmul : ∀ c u i, C v (fun j => c * u j) i = c * C v u i)
    (hsq : ∀ u i, C v (C v u) i = 0)
    (j : V) (hj : v j = 0) :
    (gate s C e one v (mul s C e t ((fun _ => 0), z))).1 = (fun _ => 0) ∧
    (gate s C e one v (mul s C e t ((fun _ => 0), z))).2 j = s * t.1 e * z j := by
  constructor
  · exact gate_left s C e one v _ hunit hsmul hsq
  · rw [gate_right s C e one v _ hs he hunit]
    simp only [mul, hj]
    grind

-- The degree accounting for a fixed scalar-plus-dual gate input and independent
-- coordinate duals: each exterior leaf contributes its degree, and an output
-- dual has total grading -1. No field characteristic enters this arithmetic.
theorem weighted_count (ext dual scalar grade L : Nat)
    (hL : L = ext + dual + scalar) (hd : dual = grade + 1) :
    1 + (ext + grade) ≤ L := by omega

#print axioms gate_left
#print axioms gate_right
#print axioms gate_adjusted
#print axioms probe
#print axioms weighted_count
end ExteriorGateAgent30
