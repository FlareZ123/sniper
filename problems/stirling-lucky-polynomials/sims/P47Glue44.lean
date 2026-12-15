import Std

set_option warningAsError true

namespace P47Glue44

theorem even_midpoint_index (n k : Nat) (hn : n % 2 = 0) (hk : k = n / 2) :
    2 * k = n := by
  omega

theorem odd_upper_defect_three (n k : Nat) (hn : n % 2 = 1)
    (hk : 2 * k >= n + 1) (hkn : k < n) :
    3 <= n - 2 * (n - k - 1) := by
  omega

theorem even_upper_defect_four (n k : Nat) (hn : n % 2 = 0)
    (hk : 2 * k >= n + 2) (hkn : k < n) :
    4 <= n - 2 * (n - k - 1) := by
  omega

theorem lower_window_implies_a47_plain (n k : Nat)
    (hn : 156 <= n) (hk : 13 * k <= n) :
    12 * (k + 1) <= n := by
  omega

theorem a148_shifted_index_lower (n k : Nat)
    (h : 16384 * k > 8191 * n) :
    8192 * (2 * (k + 1)) >= 8191 * n := by
  omega

theorem a148_shifted_index_upper (n k : Nat)
    (h : k < (n + 1) / 2) :
    k + 1 <= (n + 1) / 2 := by
  omega

#print axioms even_midpoint_index
#print axioms odd_upper_defect_three
#print axioms even_upper_defect_four
#print axioms lower_window_implies_a47_plain
#print axioms a148_shifted_index_lower
#print axioms a148_shifted_index_upper

end P47Glue44
