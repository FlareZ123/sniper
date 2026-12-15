import Std

/-! Ordered-field arithmetic for the arbitrary-dimensional rank-two, threshold-one
rate-ratio theorem. The probabilistic count-merging and tie-splitting arguments
are in the associated manuscript. All polynomial identities are kernel checked. -/
namespace NearUniformRankTwo41
open Lean.Grind
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 10000

private theorem sq_nonneg (u : F) : 0 ≤ u^2 := by
  by_cases hu : 0 ≤ u
  · have h := OrderedRing.mul_nonneg hu hu
    grind
  · have hn : 0 ≤ -u := by grind
    have h := OrderedRing.mul_nonneg hn hn
    grind

-- Clearing the boundary denominator gives a cubic with a positive quadratic.
theorem sparse_cubic (x : F) (hx : 0 ≤ x) :
    0 < 1965*x^3-167341*x^2+5000636*x+20406356 := by
  have h := sq_nonneg (3930*x-167341)
  have hq : 0 < 1965*x^2-167341*x+5000636 := by grind
  have hm := OrderedRing.mul_nonneg hx (a := x) (b := 1965*x^2-167341*x+5000636) (by grind)
  grind

-- x=t-7, n0=N/D; the sparse regime n>=n0 has positive empty mass.
theorem sparse_denominator (x n : F) (hx : 0 ≤ x)
    (hn : (x+5)*(x+6)*(131*x+54262) ≤ 21338*(x+2)*n) :
    0 < 21338*(x+2)*(30*n-47*(x+3)) := by
  have hx2 := OrderedRing.mul_nonneg hx hx
  have hx3 := OrderedRing.mul_nonneg hx2 hx
  have hpoly : 0 < 1965*x^3+334102*x^2+6504965*x+21409242 := by grind
  grind

-- E is 204300 times the cross-multiplied sparse-regime hazard inequality.
theorem sparse_gate (x n : F) (hx : 0 ≤ x)
    (hn : (x+5)*(x+6)*(131*x+54262) ≤ 21338*(x+2)*n) :
    0 ≤ 21338*(x+2)*(n*(324000*x^3+4829114*x^2+31659342*x+66034228)
      -1009043*x^4-17679802*x^3-114317395*x^2-325697216*x-349874580) := by
  have hx2 := OrderedRing.mul_nonneg hx hx
  have hx3 := OrderedRing.mul_nonneg hx2 hx
  have hs : 0 ≤ 324000*x^3+4829114*x^2+31659342*x+66034228 := by grind
  have h1 := OrderedRing.mul_nonneg hs (a := 324000*x^3+4829114*x^2+31659342*x+66034228)
      (b := 21338*(x+2)*n-(x+5)*(x+6)*(131*x+54262)) (by grind)
  have h2 := OrderedRing.mul_nonneg (a := x+5) (b := x+6) (by grind) (by grind)
  have h3 := OrderedRing.mul_nonneg h2 (b := x+7) (by grind)
  have h4 := OrderedRing.mul_nonneg h3 (b := 1965*x^3-167341*x^2+5000636*x+20406356)
      (by have h := sparse_cubic x hx; grind)
  grind

-- M=3 rectangular exit versus the global reverse-deletion loss bound.
-- n=x+7, R=47/30; the numerator multiplied by 900.
theorem tail_gate (x : F) (hx : 0 ≤ x) :
    0 < (30*(x+7)-47)^2*(5*(x+7)-4)
      -30*(x+7)*(x+5)*(137*(x+7)-188) := by
  have hx2 := OrderedRing.mul_nonneg hx hx
  have hx3 := OrderedRing.mul_nonneg hx2 hx
  grind

-- At t=n the marked denominator uses n-1 labels (M=3).
theorem marked_boundary (x : F) (hx : 0 ≤ x) :
    0 < (30*(x+6)-47)^2*(5*(x+7)-13)
      -30*(x+6)*(x+2)*(137*(x+6)-188) := by
  have hx2 := OrderedRing.mul_nonneg hx hx
  have hx3 := OrderedRing.mul_nonneg hx2 hx
  grind

-- (x+1)(x+2)>=6x for positive integers x.
theorem singleton_odds (x : Nat) (hx : 1 ≤ x) : 6*x ≤ (x+1)*(x+2) := by
  cases x with
  | zero => omega
  | succ x =>
    cases x with
    | zero => decide
    | succ x =>
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega

#print axioms sparse_cubic
#print axioms sparse_denominator
#print axioms sparse_gate
#print axioms tail_gate
#print axioms marked_boundary
#print axioms singleton_odds
end NearUniformRankTwo41
