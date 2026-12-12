import Lean
namespace JacobiCuspFinite118
open Lean.Grind

section Order
variable {T : Type} [LE T]
variable (refl : ∀ a : T, a ≤ a)
variable (trans : ∀ {a b c : T}, a ≤ b → b ≤ c → a ≤ c)
variable (total : ∀ a b : T, a ≤ b ∨ b ≤ a)

include refl trans total in
theorem max_prefix (f : Nat → T) (N : Nat) :
    ∃ i, i ≤ N ∧ ∀ j, j ≤ N → f j ≤ f i := by
  induction N with
  | zero =>
    exact ⟨0, Nat.le_refl _, fun j hj => by
      have h : j = 0 := by omega
      rw [h]; exact refl _⟩
  | succ n ih =>
    obtain ⟨i, hi, hm⟩ := ih
    rcases total (f i) (f (n+1)) with h | h
    · refine ⟨n+1, Nat.le_refl _, ?_⟩
      intro j hj
      by_cases hjn : j ≤ n
      · exact trans (hm j hjn) h
      · have he : j = n+1 := by omega
        rw [he]; exact refl _
    · refine ⟨i, by omega, ?_⟩
      intro j hj
      by_cases hjn : j ≤ n
      · exact hm j hjn
      · have he : j = n+1 := by omega
        rw [he]; exact h

include refl trans total in
theorem max_rectangle (f : Nat → Nat → T) (N M : Nat) :
    ∃ i j, i ≤ N ∧ j ≤ M ∧ ∀ p q, p ≤ N → q ≤ M → f p q ≤ f i j := by
  induction N with
  | zero =>
    obtain ⟨j,hj,hmax⟩ := max_prefix refl trans total (f 0) M
    refine ⟨0,j,Nat.le_refl _,hj,?_⟩
    intro p q hp hq
    have he : p = 0 := by omega
    rw [he]; exact hmax q hq
  | succ n ih =>
    obtain ⟨i,j,hi,hj,hm⟩ := ih
    obtain ⟨k,hk,hrow⟩ := max_prefix refl trans total (f (n+1)) M
    rcases total (f i j) (f (n+1) k) with h | h
    · refine ⟨n+1,k,Nat.le_refl _,hk,?_⟩
      intro p q hp hq
      by_cases hpn : p ≤ n
      · exact trans (hm p q hpn hq) h
      · have he : p = n+1 := by omega
        rw [he]; exact hrow q hq
    · refine ⟨i,j,by omega,hj,?_⟩
      intro p q hp hq
      by_cases hpn : p ≤ n
      · exact hm p q hpn hq
      · have he : p = n+1 := by omega
        rw [he]; exact trans (hrow q hq) h

-- A uniform two-index tail below a fixed entry implies global attainment.
-- The result applies to any linearly ordered value type via its axioms.
include refl trans total in
theorem finite_attainment (f : Nat → Nat → T) (N : Nat)
    (tail : ∀ i j, N < max i j → f i j ≤ f 0 0) :
    ∃ i j, i ≤ N ∧ j ≤ N ∧ ∀ p q, f p q ≤ f i j := by
  obtain ⟨i,j,hi,hj,hm⟩ := max_rectangle refl trans total f N N
  refine ⟨i,j,hi,hj,?_⟩
  intro p q
  by_cases hp : p ≤ N
  · by_cases hq : q ≤ N
    · exact hm p q hp hq
    · exact trans (tail p q (by omega)) (hm 0 0 (by omega) (by omega))
  · exact trans (tail p q (by omega)) (hm 0 0 (by omega) (by omega))

end Order

section Field
variable {K : Type} [Field K]

theorem cusp_parameter (a b : K) (h2 : (2:K) ≠ 0) (h4 : (4:K) ≠ 0) :
    (a*a+b*b)/2 = ((a+b)*(a+b)+(a-b)*(a-b))/4 := by grind

theorem expansion_division (A B s d R : K) (hA : A ≠ 0) :
    (s*A-(s*s+d*d)*B/4+R)/A =
    s-(s*s+d*d)/4*(B/A)+R/A := by grind

-- Scalar identity for the logarithmic radial Laplacian coefficients.
theorem log_laplacian_coefficient (n : Nat) :
    2*(n+2)-(n+3)=n+1 := by omega

theorem coefficient_dominance (n : Nat) :
    (n+1)*(n+1) ≤ (n+2)*(n+3) := by
  have h1 := Nat.mul_le_mul_right (n+1) (show n+1 ≤ n+2 by omega)
  exact Nat.le_trans h1 (Nat.mul_le_mul_left (n+2) (by omega))

end Field

-- Explicit far-tail constant: 1 + 1/10 + 3/20 + 1/8 < 3/2.
theorem far_ratio_budget : (1:Rat) + 1/10 + 3/20 + 1/8 < 3/2 := by grind

-- Integral of 1-x² denominator: constants for the Green lower bound.
theorem green_budget : 18+9+6 ≤ 40 := by grind

-- The two large-index cases use a monotone decreasing log/sqrt envelope.
-- Here the endpoint numerical bounds are rational (log 2 < 7/10).
theorem comparable_error_budget :
    (2:Rat)/4096 + 2/64 + 2/4096 + 80*(2+14*(7/10))/4096 < 1/2 := by grind

theorem comparable_ratio_budget :
    2*((1:Rat)/4096+1/64)*(11+4*12*(7/10)) < 3/2 := by grind

theorem diagonal_error_budget :
    (5:Rat)/2 + (8+6*12*(7/10)+(12*(7/10))^2)/4096
      +(8+6*13*(7/10))/8192 < 13/5 := by grind

-- Lower bounds in the near-diagonal case using log 2 > 69/100.
theorem small_gap_budget :
    ((9:Rat)*(69/100)-2)/2 - 7/20 - 1/4096
      -(2+14*(7/10))/4096 > (13/5)/(3/2) := by grind

theorem mid_gap_budget :
    (7:Rat)*(69/100)/2 - 1/8 - 1/4096
      -(2+14*(7/10))/4096 > (13/5)/(3/2) := by grind

theorem tiny_gap_budget :
    (13:Rat)*(69/100)/2 - 1/8 - 7/20 - 1/4096
      -(2+14*(7/10))/4096 > (13/5)/(3/2) := by grind

#print axioms max_prefix
#print axioms max_rectangle
#print axioms finite_attainment
#print axioms cusp_parameter
#print axioms expansion_division
#print axioms log_laplacian_coefficient
#print axioms coefficient_dominance
#print axioms far_ratio_budget
#print axioms green_budget
#print axioms comparable_error_budget
#print axioms comparable_ratio_budget
#print axioms diagonal_error_budget
#print axioms small_gap_budget
#print axioms mid_gap_budget
#print axioms tiny_gap_budget
end JacobiCuspFinite118
