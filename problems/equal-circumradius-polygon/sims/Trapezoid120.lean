import Lean

/-! Algebraic checks for the sharp denominator bound and explicit trapezoid
    constructions. Planar geometry, compactness and determinant expansion are
    proved in the accompanying manuscript, not asserted as Lean axioms. -/
namespace Trapezoid120
open Lean.Grind Std

-- Each interior tent center needs two distinct positive-area limit tiles;
-- a vertical boundary edge needs one more, disjointly from those centers.
theorem center_budget (m b k : Nat) (h : 2*k+b ≤ m) : k ≤ (m-b)/2 := by
  omega

theorem denominator_budget (d m b k : Nat) (hc : 2*k+b ≤ m)
    (hd : d ≤ 2^k) : d ≤ 2^((m-b)/2) := by
  exact Nat.le_trans hd (Nat.pow_le_pow_right (by decide : 0 < 2) (center_budget m b k hc))

-- The sloped part of the rectangular grid has 1+3+...+(2d-1) tiles.
def stairCount : Nat → Nat
  | 0 => 0
  | n+1 => stairCount n + (2*n+1)

theorem stair_count (n : Nat) : stairCount n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [stairCount, ih]; grind

theorem grid_count (p d : Nat) : 2*p*d + stairCount d + p*p = (p+d)*(p+d) := by
  rw [stair_count]
  grind

theorem grid_count_difference (p d : Nat) :
    2*p*d + stairCount d = (p+d)*(p+d) - p*p := by
  have h := grid_count p d
  omega

section Algebra
variable {K : Type} [CommRing K]

-- A horizontal cap from a to x at height e and apex at (1,0) is
-- isosceles exactly when these two algebraic expressions agree.
theorem cap_criterion (a x e : K) :
    (x-a)*(x-a) - ((1-x)*(1-x)+e*e) =
    2*(1-a)*x - (1-a*a+e*e) := by
  grind

theorem cap_isosceles (a x e : K)
    (h : 2*(1-a)*x = 1-a*a+e*e) :
    (x-a)*(x-a) = (1-x)*(1-x)+e*e := by
  have h' := cap_criterion a x e
  grind

-- At zero height the recurrence is x_{i+1}=(1+x_i)/2.
theorem dyadic_complement (x : Nat → K) (h0 : x 0=0)
    (hstep : ∀ n, 2*x (n+1)=1+x n) :
    ∀ n, (2:K)^n*(1-x n)=1 := by
  intro n
  induction n with
  | zero => rw [h0, Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ]
    have hs := hstep n
    grind

end Algebra

section Field
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K]

theorem split_squared_left (b h u : K) (hb : b+u ≠ 0) (hh : h ≠ 0) :
    ((b+u)*(b+u)*(b*b+h*h)*(u*u+h*h))/(4*(b+u)*(b+u)*h*h) =
    ((b*b+h*h)*(u*u+h*h))/(4*h*h) := by
  grind

theorem split_squared_right (b h u : K) (hb : b-u ≠ 0) (hh : h ≠ 0) :
    ((b-u)*(b-u)*(b*b+h*h)*(u*u+h*h))/(4*(b-u)*(b-u)*h*h) =
    ((b*b+h*h)*(u*u+h*h))/(4*h*h) := by
  grind

-- The algebraic target u^2 for a common prescribed radius r is
-- between zero and b^2 precisely when the radius lies between the
-- midpoint minimum and the unsplit isosceles circumradius.
theorem split_parameter_range (b h r : K) (hh : 0 < h) (hb : 0 < b)
    (hl : b*b+h*h ≤ 4*r*r)
    (hu : 4*r*r*h*h < (b*b+h*h)*(b*b+h*h)) :
    let t := (4*r*r*h*h)/(b*b+h*h) - h*h
    0 ≤ t ∧ t < b*b := by
  dsimp
  have hb2 := OrderedRing.mul_pos hb hb
  have hh2 := OrderedRing.mul_pos hh hh
  have hp : 0 < b*b+h*h := by grind
  have hne : b*b+h*h ≠ 0 := by grind
  have hs : ((4*r*r*h*h)/(b*b+h*h))*(b*b+h*h) = 4*r*r*h*h := by grind
  have hlmul := OrderedRing.mul_le_mul_of_nonneg_right hl (Preorder.le_of_lt hh2)
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hp).mp
    grind
  · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right hp).mp
    grind

theorem split_target (b h r u : K) (hh : h ≠ 0) (hd : b*b+h*h ≠ 0)
    (hu : u*u = (4*r*r*h*h)/(b*b+h*h)-h*h) :
    (b*b+h*h)*(u*u+h*h)/(4*h*h) = r*r := by
  grind

end Field

#print axioms center_budget
#print axioms denominator_budget
#print axioms stair_count
#print axioms grid_count
#print axioms grid_count_difference
#print axioms cap_criterion
#print axioms cap_isosceles
#print axioms dyadic_complement
#print axioms split_squared_left
#print axioms split_squared_right
#print axioms split_parameter_range
#print axioms split_target
end Trapezoid120
