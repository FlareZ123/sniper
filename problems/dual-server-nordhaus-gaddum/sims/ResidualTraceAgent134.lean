import Std

namespace ResidualTraceAgent134

/-- Binomial coefficients, using Pascal recursion. -/
def choose : Nat → Nat → Nat
  | 0, k => if k = 0 then 1 else 0
  | _n + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- Number of balanced bipartitions (red part of size floor(d/2))
    in which a fixed s-set is monochromatic. -/
def monoCount (d s : Nat) : Nat :=
  choose (d - s) (d / 2 - s) + choose (d - s) ((d + 1) / 2 - s)

def balancedCount (d : Nat) : Nat := choose d (d / 2)

theorem d8_l3_count : monoCount 8 3 = 10 ∧ balancedCount 8 = 70 := by decide
theorem d8_l4_count : monoCount 8 4 = 2 ∧ balancedCount 8 = 70 := by decide
theorem d9_l4_count : monoCount 9 4 = 6 ∧ balancedCount 9 = 126 := by decide
theorem d10_l4_count : monoCount 10 4 = 12 ∧ balancedCount 10 = 252 := by decide
theorem d11_l4_count : monoCount 11 4 = 28 ∧ balancedCount 11 = 462 := by decide
theorem d10_l5_count : monoCount 10 5 = 2 ∧ balancedCount 10 = 252 := by decide
theorem d11_l5_count : monoCount 11 5 = 7 ∧ balancedCount 11 = 462 := by decide

theorem d8_l3_average_le_two : 14 * monoCount 8 3 ≤ 2 * balancedCount 8 := by decide
theorem d8_l4_average_lt_one : 14 * monoCount 8 4 < balancedCount 8 := by decide
theorem d9_l4_average_lt_one : 13 * monoCount 9 4 < balancedCount 9 := by decide
theorem d10_l4_average_lt_one : 12 * monoCount 10 4 < balancedCount 10 := by decide
theorem d11_l4_average_lt_one : 11 * monoCount 11 4 < balancedCount 11 := by decide
theorem d10_l5_average_lt_one : 12 * monoCount 10 5 < balancedCount 10 := by decide
theorem d11_l5_average_lt_one : 11 * monoCount 11 5 < balancedCount 11 := by decide

#print axioms d8_l3_average_le_two
#print axioms d8_l4_average_lt_one
#print axioms d9_l4_average_lt_one
#print axioms d10_l4_average_lt_one
#print axioms d11_l4_average_lt_one
#print axioms d10_l5_average_lt_one
#print axioms d11_l5_average_lt_one

end ResidualTraceAgent134
