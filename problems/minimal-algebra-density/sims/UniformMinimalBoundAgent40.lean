import Std

/-! Exact arithmetic for the field-uniform finite-dimensional lower bound
in Agent40's independent P10 review. The factorial-moment estimates are
proved mathematically in the accompanying manuscript. -/
namespace UniformMinimalBoundAgent40
open Lean.Grind

/-- The fifth (odd) Bonferroni truncation is uniformly positive for
any Poisson parameter in [1,2]. Substitute x = 2 - lambda. -/
def trunc5 (l : Rat) : Rat := 1-l+l^2/2-l^3/6+l^4/24-l^5/120

theorem trunc5_bound (l : Rat) (h1 : 1 ≤ l) (h2 : l ≤ 2) :
    (1/15 : Rat) ≤ trunc5 l := by
  let x : Rat := 2-l
  have hx0 : 0 ≤ x := by dsimp [x]; grind
  have hx1 : x ≤ 1 := by dsimp [x]; grind
  have hnon : 0 ≤ (1-x) := by grind
  have ha : 0 ≤ x * (2-x) := Rat.mul_nonneg hx0 (by grind)
  have hb : 0 ≤ x^3 * (4-x) := Rat.mul_nonneg (Rat.pow_nonneg hx0) (by grind)
  have hc : 0 ≤ x^5 := Rat.pow_nonneg hx0
  have he : trunc5 l = 1/15 + x*(2-x)/6 + x^3*(4-x)/24 + x^5/120 := by
    dsimp [trunc5, x]
    grind
  rw [he]
  grind

/-- For dimensions m>=24 the error q^(5-m) is at most 2^-19;
we prove the monotone integer denominator bound used in the review. -/
theorem uniform_error_denominator (q m : Nat) (hq : 2 ≤ q) (hm : 24 ≤ m) :
    2^19 ≤ q^(m-5) := by
  have h : 19 ≤ m-5 := by omega
  exact Nat.le_trans (Nat.pow_le_pow_right (by decide : 0 < 2) h)
    (Nat.pow_le_pow_left hq (m-5))

/-- m/2^(m-2) decreases for m>=24. This denominator inequality
also covers the symmetric-product higher-space estimate. -/
theorem higher_error_denominator (m : Nat) (hm : 24 ≤ m) :
    m * 2^22 ≤ 24 * 2^(m-2) := by
  obtain ⟨t, ht⟩ : ∃ t, m = 24+t := ⟨m-24, by omega⟩
  subst m
  induction t with
  | zero => decide
  | succ t ih =>
    have he : 24+(t+1)-2 = (24+t-2)+1 := by omega
    rw [he, Nat.pow_succ]
    have h1 : 24+(t+1) ≤ 2*(24+t) := by omega
    have h2 := Nat.mul_le_mul_right (2^22) h1
    have h3 := Nat.mul_le_mul_left 2 (ih (by omega))
    omega

/-- The conservative moment-error and higher-subspace constants leave
strictly more than 1/20 after the odd Bonferroni lower bound. -/
theorem numeric_margin :
    (1/20 : Rat) < 1/15 - 5440/2^19 - (4*24)/2^22 := by grind

end UniformMinimalBoundAgent40

#print axioms UniformMinimalBoundAgent40.trunc5_bound
#print axioms UniformMinimalBoundAgent40.uniform_error_denominator
#print axioms UniformMinimalBoundAgent40.higher_error_denominator
#print axioms UniformMinimalBoundAgent40.numeric_margin
