import Std

/-!
# Arithmetic endpoint for the degree-free integral-SOS obstruction

These are integer arithmetic theorems. In the analytic application, monic
division and reduction in F₂[X] supply an even multiplier N, a squared-norm
sum S >= 2, and Z >= 0 with N = 2(m-1)S+Z. If Z=0, a second quotient
calculation supplies the two integer coefficient equations used below.

This file does not itself formalize polynomial division, the F₂[X] parity
argument, positivity on the real line, or the full SOS-to-arithmetic bridge.
It closes the endpoint with no degree or list-length premise.
-/

namespace IntegralSosLift25

/-- Below 4m-2, the arithmetic data have exactly one possible endpoint. -/
theorem subthreshold_endpoint (m N S Z t : Int)
    (hm : 2 ≤ m) (hS : 2 ≤ S) (hZ : 0 ≤ Z)
    (hidentity : N = 2 * (m - 1) * S + Z)
    (heven : N = 2 * t) (hbelow : N < 4 * m - 2) :
    N = 4 * m - 4 ∧ S = 2 ∧ Z = 0 := by
  have hcoef : 0 ≤ 2 * (m - 1) := by omega
  have hprod := Int.mul_le_mul_of_nonneg_left hS hcoef
  have hN : N = 4 * m - 4 := by omega
  have hzero : Z = 0 := by omega
  have htwo : S = 2 := by
    by_cases h : S = 2
    · exact h
    · have hthree : 3 ≤ S := by omega
      have hprod3 := Int.mul_le_mul_of_nonneg_left hthree hcoef
      omega
  exact ⟨hN, htwo, hzero⟩

/-- The two quotient coefficients force divisibility by 4(m-1).

The conclusion is an explicit integral multiple, avoiding any convention
about a zero or signed divisor outside the intended application m>=2.
-/
theorem quotient_zero_norm_divisibility (m S a b : Int)
    (hlinear : 2 * (a + (m - 1) * b) = 0)
    (hconstant : S + 2 * ((m - 1) * a + (m * m - 1) * b) = 0) :
    ∃ c : Int, S = 4 * (m - 1) * c := by
  have ha : a = -((m - 1) * b) := by omega
  rw [ha] at hconstant
  refine ⟨-b, ?_⟩
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul,
    Int.mul_neg, Int.neg_mul, Int.mul_one, Int.one_mul, Int.mul_assoc]
    at hconstant ⊢
  omega

/-- In particular, squared norm S=2 cannot have the two zero-norm coefficients. -/
theorem quotient_two_impossible (m a b : Int)
    (hlinear : 2 * (a + (m - 1) * b) = 0)
    (hconstant : 2 + 2 * ((m - 1) * a + (m * m - 1) * b) = 0) :
    False := by
  obtain ⟨c, hc⟩ := quotient_zero_norm_divisibility m 2 a b hlinear hconstant
  rw [Int.mul_assoc] at hc
  omega

/-- Complete scalar conclusion of the arbitrary-degree quotient argument. -/
theorem sharp_lift_lower_bound (m N S Z t : Int)
    (hm : 2 ≤ m) (hS : 2 ≤ S) (hZ : 0 ≤ Z)
    (hidentity : N = 2 * (m - 1) * S + Z)
    (heven : N = 2 * t)
    (hzero : Z = 0 → ∃ a b : Int,
      2 * (a + (m - 1) * b) = 0 ∧
      S + 2 * ((m - 1) * a + (m * m - 1) * b) = 0) :
    4 * m - 2 ≤ N := by
  by_cases hbound : 4 * m - 2 ≤ N
  · exact hbound
  · have hbelow : N < 4 * m - 2 := by omega
    obtain ⟨_, htwo, hz⟩ :=
      subthreshold_endpoint m N S Z t hm hS hZ hidentity heven hbelow
    obtain ⟨a, b, hl, hc⟩ := hzero hz
    have hc2 : 2 + 2 * ((m - 1) * a + (m * m - 1) * b) = 0 := by
      simpa only [htwo] using hc
    exact False.elim (quotient_two_impossible m a b hl hc2)

/-- The choice m=N+2 used for a degree-only counterexample is admissible. -/
theorem counterexample_parameter (N : Int) (hN : 0 < N) :
    2 ≤ N + 2 ∧ N < 4 * (N + 2) - 2 := by
  omega

#print axioms subthreshold_endpoint
#print axioms quotient_zero_norm_divisibility
#print axioms quotient_two_impossible
#print axioms sharp_lift_lower_bound
#print axioms counterexample_parameter

end IntegralSosLift25
