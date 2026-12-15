import Std

/-! Exact scalar inequalities in the all-length multiplicity-two hook proof.
The binomial/Mobius coefficient identities, hypergeometric probability bound,
and Newton polynomial degree argument are established in the manuscript. -/
namespace HookDouble97

-- All three polynomial-geometric tail bounds decrease past h = 12.
theorem tail_ratio (h : Nat) (hh : 12 ≤ h) :
    51 * (h + 2) < 100 * (h - 1) := by omega

-- The numerical endpoint of the analytic error estimate (exact rational).
theorem tail_endpoint :
    5 * (78 * 256 * 51^12 + 12 * 13 * (12 * 51^11 * 100 + 66 * 51^10 * 100^2) +
      28 * 100^12) < (256 : Nat) * 100^12 := by decide

-- Margin for turning relative coefficient bounds into strict log-concavity.
theorem relative_margin (h : Nat) (hh : 13 ≤ h) :
    4 * (h + 1) < 5 * h := by omega

-- Rational inequalities used in uniform divisor-error estimates.
theorem divisor_constants :
    (6 : Nat) * 20^3 < 8 * 19^3 ∧
    (4 : Nat) * 20^4 < 8 * 19^4 ∧
    (30 : Nat) * 20^3 < 8 * 16 * 19^3 ∧
    (30 : Nat) * 50^3 < 4 * 99^3 := by decide

theorem denominator_bound (r : Nat) (hr : 256 ≤ r) :
    19 * r ≤ 20 * (r - 5) ∧
    99 * r ≤ 50 * (2 * r - 5) ∧
    100 * r ≤ 51 * (2 * r - 1) := by omega

-- A finite nonnegative Newton expansion with positive constant is positive.
-- Here the supplied weights are the nonnegative integer binomial values.
theorem positive_weighted_tail (a : Int) (xs : List (Int × Int))
    (ha : 0 < a) (hn : ∀ p ∈ xs, 0 ≤ p.1 ∧ 0 ≤ p.2) :
    0 < a + (xs.map (fun p => p.1 * p.2)).sum := by
  have hsum : ∀ ys : List (Int × Int),
      (∀ p ∈ ys, 0 ≤ p.1 ∧ 0 ≤ p.2) →
      0 ≤ (ys.map (fun p => p.1 * p.2)).sum := by
    intro ys
    induction ys with
    | nil => simp
    | cons hd tl ih =>
      intro hp
      have hh := hp hd (by simp)
      have ht : ∀ p ∈ tl, 0 ≤ p.1 ∧ 0 ≤ p.2 := by
        intro p h; exact hp p (by simp [h])
      have hprod := Int.mul_nonneg hh.1 hh.2
      have hrest := ih ht
      simp only [List.map_cons, List.sum_cons]
      omega
  have := hsum xs hn
  omega

theorem determinant_margin (h : Int) (hh : 13 ≤ h) :
    h * (5*h+1)^2 < (h+1) * (5*h-1)^2 := by
  have he : (h+1) * (5*h-1)^2 - h * (5*h+1)^2 = 5*h*(h-2)+1 := by grind
  have hp : 0 ≤ 5*h*(h-2) := Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  omega

#print axioms determinant_margin
#print axioms tail_ratio
#print axioms tail_endpoint
#print axioms relative_margin
#print axioms divisor_constants
#print axioms denominator_bound
#print axioms positive_weighted_tail
end HookDouble97
