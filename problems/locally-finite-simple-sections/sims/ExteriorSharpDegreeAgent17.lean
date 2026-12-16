import Std
open Lean.Grind

namespace ExteriorSharpDegreeAgent17

-- The two nilpotent layers: an approximate localized input is in S
-- off-target; S*S lands in the tag layer T; T*T is zero.
theorem fourfold_zero {A : Type} (mul : A → A → A) (sgn : A → A)
    (zero : A) (S T : A → Prop) (f p : A)
    (hp : S p) (hS : ∀ a b, S b → S (mul a b))
    (hSS : ∀ a b, S a → S b → T (mul a b))
    (hT : ∀ a b, T b → T (mul a b))
    (hsgn : ∀ a, T a → T (sgn a))
    (hTT : ∀ a b, T a → T b → mul a b = zero) :
    let h := mul f p
    let r := sgn (mul h p)
    let t := mul f r
    mul t r = zero := by
  dsimp only
  have hh : S (mul f p) := hS f p hp
  have hr : T (sgn (mul (mul f p) p)) := hsgn _ (hSS _ _ hh hp)
  exact hTT _ _ (hT _ _ hr) hr

variable {R : Type} [CommRing R]

-- At the target, on the pure-linear/scalar/dual three-vector test
-- subalgebra, the chosen f has e(f)=0 and C_z f=1.
-- Coordinate values are (linear coefficient, scalar, dual coefficient).
def prod (s : R) (x y : R × R × R) : R × R × R :=
  (0, x.1*y.2.2+s*x.2.2*y.1, y.2.1*x.2.2+s*x.2.1*y.2.2)
def scale (s : R) (x : R × R × R) : R × R × R :=
  (s*x.1,s*x.2.1,s*x.2.2)

theorem target_survives (s : R) (hs : s*s=1) :
    let f : R × R × R := (1,0,0)
    let p : R × R × R := (0,0,1)
    let h := prod s f p
    let r := scale s (prod s h p)
    let t := prod s f r
    let l := scale s (prod s t r)
    prod s f l = (0,1,0) := by
  simp only [prod,scale]
  apply Prod.ext
  · rfl
  · apply Prod.ext <;> grind

-- The scalar-action equation on the dual projection forces e(x)=0
-- provided one of the marked dual coordinates is nonzero.
theorem scalar_zero (s a b z t : R) (ht : t=1)
    (h : b*t+s*a*z=s*a*z) : b=0 := by grind

-- A scalar-one element with arbitrary exterior and dual noise produces
-- a pure chosen dual after the two stated mixed products.
theorem strip_noise (s a z u : R) (hs : s*s=1) :
    let p : R × R × R := (u,1,z)
    let v : R × R × R := (0,0,1)
    let h : R × R × R := (0,1,0)
    prod s (scale s (prod s p v)) h = v := by
  simp only [prod,scale]
  apply Prod.ext
  · rfl
  · apply Prod.ext <;> grind

#print axioms fourfold_zero
#print axioms target_survives
#print axioms scalar_zero
#print axioms strip_noise
end ExteriorSharpDegreeAgent17
