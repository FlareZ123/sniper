import Std

namespace Agent15CZD
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

-- All coefficient lists use ascending order; omitted entries are zero.
def egf : List Nat := [10000, 20200, 10401, 202, 1]
def weights : List Nat := [10000, 20200, 20802, 1212, 24]
def input : List Nat := [1,8,33,96,210,336,378,288,141,40,5]
def output : List Nat := [10000,161600,686466,116352,5040]

def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

-- Convert EGF ordinary coefficients to its multiplier sequence.
def toWeights (a : List Nat) (i : Nat := 0) : List Nat :=
  match a with
  | [] => []
  | c::cs => (c*factorial i)::toWeights cs (i+1)

def diagonal (g a : List Nat) : List Nat := List.zipWith (·*·) g a

theorem exact_weights : toWeights egf = weights := by decide

theorem exact_diagonal : diagonal weights input = output := by decide

theorem degree_certificate : input.length = 11 ∧ input.getLast? = some 5 ∧
    output.length = 5 ∧ output.getLast? = some 5040 := by decide

section Ring
variable {F : Type} [CommRing F]

def eval (cs : List Nat) (x : F) : F :=
  match cs with
  | [] => 0
  | a::as => (a:F) + x * eval as x

-- These identities check the literal coefficients, not just approximate roots.
theorem egf_factor (x : F) : eval egf x = (1+x)^2*(100+x)^2 := by
  simp [egf, eval]
  grind

theorem input_factor (x : F) : eval input x = (1+x)^8*(1+5*x^2) := by
  simp [input, eval]
  grind

theorem output_sos (x : F) : eval output x =
    (100+808*x+70*x^2)^2+x^2*(19602+3232*x+140*x^2) := by
  simp [output, eval]
  grind

theorem complete_square (x : F) :
    560*(19602+3232*x+140*x^2) = (280*x+3232)^2+531296 := by grind

-- Strict log-convexity of the limiting factorially weighted input coefficients.
def b (v k : F) : F := 1+v*k*(k-1)

theorem logconvex_gap (v k : F) :
    b v (k-1)*b v (k+1)-(b v k)^2 = 2*v*(1-v*k*(k-1)) := by
  unfold b
  grind

-- Discriminant of each isolated repeated-pair scale.
theorem block_discriminant (a b c : F) :
    (2*b)^2-4*a*c = -4*(a*c-b^2) := by grind

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

-- Input's quadratic factor has no root.
theorem input_quadratic_pos (x : F) : 0 < 1+5*x^2 := by
  have h : 0 ≤ x^2 := OrderedRing.sq_nonneg
  grind

theorem input_roots (x : F) : eval input x = 0 ↔ x = -1 := by
  have h := input_quadratic_pos x
  rw [input_factor]
  grind

-- The image's quartic is strictly positive in every ordered field.
theorem bracket_pos (x : F) : 0 < 19602+3232*x+140*x^2 := by
  have h := complete_square x
  have hs : 0 ≤ (280*x+3232)^2 := OrderedRing.sq_nonneg
  grind

theorem output_pos (x : F) : 0 < eval output x := by
  rw [output_sos]
  have hb := bracket_pos x
  have hs : 0 ≤ (100+808*x+70*x^2)^2 := OrderedRing.sq_nonneg
  by_cases hx : x = 0
  · subst x
    grind
  · have hxx : 0 < x^2 := OrderedRing.sq_pos hx
    have hp := OrderedRing.mul_pos hxx hb
    grind

theorem strict_logconvex (v k : F) (hv : 0 < v) (hk : v*k*(k-1)<1) :
    (b v k)^2 < b v (k-1)*b v (k+1) := by
  have h := logconvex_gap v k
  have h1 : 0 < 2*v := by grind
  have h2 : 0 < 1-v*k*(k-1) := by grind
  have hp := OrderedRing.mul_pos h1 h2
  grind

end Ordered

#print axioms exact_weights
#print axioms exact_diagonal
#print axioms degree_certificate
#print axioms egf_factor
#print axioms input_factor
#print axioms output_sos
#print axioms complete_square
#print axioms input_quadratic_pos
#print axioms input_roots
#print axioms bracket_pos
#print axioms output_pos
#print axioms logconvex_gap
#print axioms block_discriminant
#print axioms strict_logconvex
end Agent15CZD
