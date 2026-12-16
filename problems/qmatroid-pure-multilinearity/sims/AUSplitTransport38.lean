import Std
open Lean.Grind

namespace AUSplitTransport38

-- All commutative-ring identities below apply in every finite field.
theorem quadratic_residual {K : Type} [CommRing K]
    (a c d y0 y1 y2 : K) :
    y2 + (c+d)*y1 + c*d*y0 =
      (a+c)*(a+d)*y0 + (2*a+c+d)*(y1-a*y0) + (y2-2*a*y1+a*a*y0) := by
  grind

theorem partial_fraction {K : Type} [Field K] (a c d : K)
    (hc : a+c ≠ 0) (hd : a+d ≠ 0) :
    (2*a+c+d)/((a+c)*(a+d)) = 1/(a+c) + 1/(a+d) := by
  grind

-- This is the recurrence after dividing the j-th entry by a^j.
attribute [local instance] Semiring.natCast

theorem arithmetic_progression {K : Type} [CommRing K] (g : Nat → K)
    (h : ∀ k, g (k+2) = 2*g (k+1)-g k) :
    ∀ k, g k = g 0 + (k : K)*(g 1-g 0) := by
  have hd : ∀ k, g (k+1)-g k = g 1-g 0 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => have hh := h k; grind
  intro k
  induction k with
  | zero => rw [Semiring.natCast_zero]; grind
  | succ k ih =>
    have hh := hd k
    rw [Semiring.natCast_succ]
    grind

-- Periodic projective transport returns g_l = lambda*g_0, with l nonzero
-- in the base field. The first increment has the same scalar multiplier
-- for every row, including when a nontrivial scalar return occurs.
theorem projective_return {K : Type} [Field K]
    (u v l lam : K) (hl : l ≠ 0)
    (h : u+l*(v-u)=lam*u) : v = (1+(lam-1)/l)*u := by
  grind

-- Exact GF(4) frame normalization. The four frame points are e1,e2,e3,
-- (1,1,1); the additional projective point is represented with first coord 1.
-- The condition below uses the six frame-line equations x=0,y=0,z=0,
-- x=y,x=z,y=z. In particular it checks both possible fifth points.
def frameFifths : List (Nat × Nat × Nat) :=
  ([0,1,2,3].flatMap fun y => [0,1,2,3].map fun z => (1,y,z)).filter fun p =>
    let (x,y,z) := p
    x != 0 && y != 0 && z != 0 && x != y && y != z && x != z

theorem fifths : frameFifths = [(1,2,3),(1,3,2)] := by decide

def mul4 (x y : Nat) : Nat :=
  let a := if y % 2 = 1 then x else 0
  let xx := (2*x) ^^^ (if x >= 2 then 7 else 0)
  a ^^^ (if y / 2 = 1 then xx else 0)

theorem square_swap : mul4 2 2 = 3 ∧ mul4 3 3 = 2 := by decide

#print axioms quadratic_residual
#print axioms partial_fraction
#print axioms arithmetic_progression
#print axioms projective_return
#print axioms fifths
#print axioms square_swap
end AUSplitTransport38
