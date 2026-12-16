import Lean

/-! Arithmetic and finite grade-pattern consequences of the spectral trace proof.
    The analytic matrix, positivity and asymptotic arguments are in the manuscript. -/
namespace PBWTraceCritic

theorem first_remaining_degree (r d : Nat)
    (hr : 3 <= r) (hmod : r % 4 = 2) (hgap : 2*r + 6 <= d) :
    18 <= d := by omega

theorem even_gap (r d : Nat) (hd : d % 2 = 0)
    (hlo : 2*r <= d) (hhi : d <= 2*r + 5) :
    d = 2*r ∨ d = 2*r + 2 ∨ d = 2*r + 4 := by omega

theorem high_grade_single (j m : Nat) (hj : 5 <= j)
    (hbudget : m * (j-2) <= 4) : m <= 1 := by
  by_cases h : m <= 1
  · exact h
  · have hm : 2 <= m := by omega
    have hj' : 3 <= j-2 := by omega
    have hp : 2*3 <= m*(j-2) := Nat.mul_le_mul hm hj'
    omega

theorem excess_two_patterns (a b : Nat) (h : a + 2*b = 2)
    (hb : b = 0) : a = 2 := by omega

theorem excess_four_patterns (a b : Nat) (h : a + 2*b = 4) :
    (a = 0 ∧ b = 2) ∨ (a = 2 ∧ b = 1) ∨ (a = 4 ∧ b = 0) := by omega

theorem coefficient_budget (M a b c : Rat)
    (h0 : 0 <= a ∧ a <= M)
    (h1 : 0 <= a+b+c ∧ a+b+c <= M)
    (hh : 0 <= a+b/2+c/4 ∧ a+b/2+c/4 <= M) :
    (0 <= a ∧ a <= M) ∧ (-5*M <= b ∧ b <= 5*M) ∧ (-4*M <= c ∧ c <= 4*M) := by
  grind

theorem mixed_factor_margin (r : Nat) (hr : 3 <= r) (hmod : r % 4 = 2) :
    10 < 2^r := by
  have h6 : 6 <= r := by omega
  have hh : 2^6 <= 2^r := Nat.pow_le_pow_right (by decide) h6
  omega

#print axioms first_remaining_degree
#print axioms even_gap
#print axioms high_grade_single
#print axioms excess_two_patterns
#print axioms excess_four_patterns
#print axioms coefficient_budget
#print axioms mixed_factor_margin
end PBWTraceCritic
