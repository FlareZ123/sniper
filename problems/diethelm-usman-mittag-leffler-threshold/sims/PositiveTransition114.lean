import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
attribute [local instance] Lean.Grind.Semiring.natCast
namespace Agent114PositiveTransition

-- Cleared numerator of the n-th summand of the digamma comparison.
theorem digamma_summand_numerator {K : Type} [Field K] (k x h : K) :
    (k-1)*(x+h)*(x+k*h) + x*(x+h) - k*x*(x+k*h)
      = k*(k-1)*h*h := by grind

-- Algebra behind the lower bound (k-7)/3+8/(k+1)>0 for k>=3.
theorem final_bound_numerator {K : Type} [Field K] (k : K) :
    (k-7)*(k+1)+24 = (k-3)*(k-3)+8 := by grind

theorem final_bound_positive (k : Int) :
    0 < (k-7)*(k+1)+24 := by
  have h : 0 ≤ (k-3)*(k-3) := by
    by_cases hn : k ≥ 3
    · exact Int.mul_nonneg (by omega) (by omega)
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have e : (k-7)*(k+1)+24 = (k-3)*(k-3)+8 := by
    grind
  omega

-- Cleared denominator of the retained n=0 estimate:
-- (k-2)/(2s) - (k-3)/((k+1)s).
theorem retained_bound_numerator {K : Type} [Field K] (k : K) :
    (k-2)*(k+1)-2*(k-3) = k*k-3*k+4 := by grind

theorem retained_bound_positive (k : Int) (hk : k ≥ 3) :
    0 < k*k-3*k+4 := by
  have h : 0 ≤ k*(k-3) := Int.mul_nonneg (by omega) (by omega)
  have e : k*k-3*k+4 = k*(k-3)+4 := by grind
  omega

-- Polynomial factor in the scaled endpoint minimization. A recursive
-- proof avoids any finite sum library or division by x-y.
variable {K : Type} [Field K]
def geom (x y : K) : Nat → K
  | 0 => 0
  | n+1 => x * geom x y n + y^n

theorem geom_factor (x y : K) (n : Nat) :
    (x-y)*geom x y n = x^n-y^n := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    rw [geom]
    calc
      (x-y)*(x*geom x y n+y^n)
          = x*((x-y)*geom x y n)+(x-y)*y^n := by grind
      _ = x*(x^n-y^n)+(x-y)*y^n := by rw [ih]
      _ = x^(n+1)-y^(n+1) := by
        simp only [Lean.Grind.Semiring.pow_succ]
        grind

def curvature (x y : K) : Nat → K
  | 0 => 0
  | n+1 => x * curvature x y n + (n : K)*y^(n-1)

-- For every positive integer d, the tangent remainder at y factors
-- as (x-y)^2 times an explicitly nonnegative polynomial.
theorem tangent_factor (x y : K) (n : Nat) :
    (x-y)*curvature x y (n+1) = geom x y (n+1) - ((n+1 : Nat) : K)*y^n := by
  induction n with
  | zero => simp [curvature, geom]; grind
  | succ n ih =>
    rw [curvature, geom]
    have hn : n+1-1 = n := by omega
    rw [hn]
    simp only [Lean.Grind.Semiring.pow_succ]
    calc
      (x-y)*(x*curvature x y (n+1) + ((n+1 : Nat) : K)*y^n)
          = x*((x-y)*curvature x y (n+1))+(x-y)*((n+1 : Nat) : K)*y^n := by grind
      _ = x*(geom x y (n+1)-((n+1 : Nat) : K)*y^n)+(x-y)*((n+1 : Nat) : K)*y^n := by rw [ih]
      _ = x*geom x y (n+1) + y^n*y - ((n+1+1 : Nat) : K)*(y^n*y) := by grind

theorem polynomial_tangent_remainder (x y : K) (n : Nat) :
    (x-y)*(x-y)*curvature x y (n+1) =
      x^(n+1)-y^(n+1)-((n+1 : Nat) : K)*y^n*(x-y) := by
  calc
    (x-y)*(x-y)*curvature x y (n+1) =
        (x-y)*((x-y)*curvature x y (n+1)) := by grind
    _ = (x-y)*(geom x y (n+1)-((n+1 : Nat) : K)*y^n) := by rw [tangent_factor]
    _ = (x-y)*geom x y (n+1)-((n+1 : Nat) : K)*y^n*(x-y) := by grind
    _ = x^(n+1)-y^(n+1)-((n+1 : Nat) : K)*y^n*(x-y) := by rw [geom_factor]

section Ordered
variable [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

theorem power_nonnegative (x : K) (hx : 0 ≤ x) (n : Nat) :
    0 ≤ x^n := by
  induction n with
  | zero =>
    rw [Lean.Grind.Semiring.pow_zero]
    exact OrderedRing.zero_le_one
  | succ n ih =>
    rw [Lean.Grind.Semiring.pow_succ]
    exact OrderedRing.mul_nonneg ih hx

theorem curvature_nonnegative (x y : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (n : Nat) :
    0 ≤ curvature x y n := by
  induction n with
  | zero => simp [curvature]
  | succ n ih =>
    rw [curvature]
    have a : 0 ≤ x * curvature x y n := OrderedRing.mul_nonneg hx ih
    have b : 0 ≤ (n : K)*y^(n-1) :=
      OrderedRing.mul_nonneg OrderedRing.natCast_nonneg (power_nonnegative y hy _)
    grind

theorem tangent_nonnegative (x y : K) (hx : 0 ≤ x) (hy : 0 ≤ y) (n : Nat) :
    0 ≤ x^(n+1)-y^(n+1)-((n+1 : Nat) : K)*y^n*(x-y) := by
  rw [← polynomial_tangent_remainder]
  have h : 0 ≤ (x-y)*(x-y) := by
    by_cases hn : 0 ≤ x-y
    · exact OrderedRing.mul_nonneg hn hn
    · have hneg : 0 ≤ -(x-y) := by grind
      have hh := OrderedRing.mul_nonneg hneg hneg
      have e : (-(x-y))*(-(x-y)) = (x-y)*(x-y) := by grind
      rw [e] at hh
      exact hh
  exact OrderedRing.mul_nonneg h (curvature_nonnegative x y hx hy _)
end Ordered

#print axioms power_nonnegative
#print axioms curvature_nonnegative
#print axioms tangent_nonnegative

#print axioms digamma_summand_numerator
#print axioms final_bound_numerator
#print axioms final_bound_positive
#print axioms retained_bound_numerator
#print axioms retained_bound_positive
#print axioms geom_factor
#print axioms tangent_factor
#print axioms polynomial_tangent_remainder
end Agent114PositiveTransition
