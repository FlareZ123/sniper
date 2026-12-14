import Std

namespace ResidualTraceAgent134

/-- Binomial coefficients, using Pascal recursion. -/
def choose : Nat → Nat → Nat
  | 0, k => if k = 0 then 1 else 0
  | _n + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

/-- For s ≤ floor(d/2), number of balanced bipartitions (red part of
    size floor(d/2)) in which a fixed s-set is monochromatic. All uses
    of this formula below satisfy that range restriction. -/
def monoCount (d s : Nat) : Nat :=
  choose (d - s) (d / 2 - s) + choose (d - s) ((d + 1) / 2 - s)

def balancedCount (d : Nat) : Nat := choose d (d / 2)

/-- The number of balanced cuts making a fixed trace monochromatic
    is nonincreasing as the trace grows. -/
theorem choose_left_mono (n k : Nat) (hk : 0 < k) :
    choose n (k - 1) ≤ choose (n + 1) k := by
  cases k with
  | zero => omega
  | succ k => simp [choose]

theorem monoCount_antitone (d s : Nat) (hs : s + 1 ≤ d / 2) :
    monoCount d (s + 1) ≤ monoCount d s := by
  unfold monoCount
  have h1 : choose (d - (s + 1)) (d / 2 - (s + 1)) ≤
      choose (d - s) (d / 2 - s) := by
    have hk : 0 < d / 2 - s := by omega
    have h := choose_left_mono (d - (s + 1)) (d / 2 - s) hk
    have hn : d - s = (d - (s + 1)) + 1 := by omega
    have harg : d / 2 - (s + 1) = (d / 2 - s) - 1 := by omega
    rw [harg, hn]
    exact h
  have h2 : choose (d - (s + 1)) ((d + 1) / 2 - (s + 1)) ≤
      choose (d - s) ((d + 1) / 2 - s) := by
    have hk : 0 < (d + 1) / 2 - s := by omega
    have h := choose_left_mono (d - (s + 1)) ((d + 1) / 2 - s) hk
    have hn : d - s = (d - (s + 1)) + 1 := by omega
    have harg : (d + 1) / 2 - (s + 1) = ((d + 1) / 2 - s) - 1 := by omega
    rw [harg, hn]
    exact h
  omega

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
#print axioms ResidualTraceAgent134.choose_left_mono
#print axioms ResidualTraceAgent134.monoCount_antitone

end ResidualTraceAgent134
