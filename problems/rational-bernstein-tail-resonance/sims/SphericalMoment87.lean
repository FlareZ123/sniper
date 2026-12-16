import Std

/-! Algebraic part of the signed regular-polygon construction.
The real sphere geometry, Cayley--Bacharach lower bound, and
projective-curve duality are not formalized in this file. -/
namespace SphericalMoment87
open Lean.Grind
variable {R : Type} [CommRing R]

def geometricSum (r : R) : Nat → R
  | 0 => 0
  | n+1 => geometricSum r n + r^n

theorem geometric_telescope (r : R) (n : Nat) :
    (1-r)*geometricSum r n = 1-r^n := by
  induction n with
  | zero => simp [geometricSum, Semiring.pow_zero]; grind
  | succ n ih =>
    simp only [geometricSum, Semiring.pow_succ]
    grind

theorem sum_zero_of_nontrivial_root (r : R) (n : Nat)
    (hroot : r^n = 1) (hcancel : ∀ a : R, (1-r)*a = 0 → a = 0) :
    geometricSum r n = 0 := by
  apply hcancel
  rw [geometric_telescope, hroot]
  grind

-- A frequency m between -k and k is represented by m+k in [0,2k].
-- Multiplication by the alternating weight shifts it to [1,2k+1]
-- modulo the polygon order 2k+2, so it is never the zero frequency.
theorem alternating_frequency_nonzero (k i : Nat) (hi : i ≤ 2*k) :
    0 < i+1 ∧ i+1 < 2*k+2 := by omega

theorem sharp_grid_cardinality (k : Nat) :
    2*(2*k+2-2) = 4*k := by omega

-- A rational k=2 sharp example: the cube vertices (±1,±1,±1)
-- are cospherical, and their product xyz gives the signed weights.
def cubeMoment (a b c : Nat) : Int :=
  ((1:Int)^(a+1) + (-1:Int)^(a+1)) *
  ((1:Int)^(b+1) + (-1:Int)^(b+1)) *
  ((1:Int)^(c+1) + (-1:Int)^(c+1))

theorem cube_degree_two_cancellation (a b c : Nat) (h : a+b+c ≤ 2) :
    cubeMoment a b c = 0 := by
  have hz : a = 0 ∨ b = 0 ∨ c = 0 := by omega
  rcases hz with ha | hb | hc
  · subst a; simp [cubeMoment]
  · subst b; simp [cubeMoment]
  · subst c; simp [cubeMoment]

#print axioms geometric_telescope
#print axioms sum_zero_of_nontrivial_root
#print axioms alternating_frequency_nonzero
#print axioms sharp_grid_cardinality
#print axioms cube_degree_two_cancellation
end SphericalMoment87
