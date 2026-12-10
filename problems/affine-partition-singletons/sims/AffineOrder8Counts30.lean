import Std
set_option maxHeartbeats 0

theorem order8_fixed_counts (n r b a0 a1 a8 a9 : Nat)
    (hn : n + 17*r + b = 289) (hb : b ≤ 14) (hmod : n % 8 = 0)
    (hs : a0+a1+a8+a9=17) (hc : n+a1+8*a8+9*a9=275)
    (h1 : r < 1 → a1=0) (h8 : r < 8 → a8=0) (h9 : r < 9 → a9=0) :
    (n=272 ∧ r=1 ∧ b=0 ∧ a0=14 ∧ a1=3 ∧ a8=0 ∧ a9=0) ∨
    (n=264 ∧ r=1 ∧ b=8 ∧ a0=6 ∧ a1=11 ∧ a8=0 ∧ a9=0) ∨
    (n=128 ∧ r=9 ∧ b=8 ∧ a0=0 ∧ a1=0 ∧ a8=6 ∧ a9=11) ∨
    (n=136 ∧ r=9 ∧ b=0 ∧ a0=0 ∧ a1=0 ∧ a8=14 ∧ a9=3) ∨
    (n=136 ∧ r=9 ∧ b=0 ∧ a0=1 ∧ a1=0 ∧ a8=5 ∧ a9=11) ∨
    (n=136 ∧ r=9 ∧ b=0 ∧ a0=0 ∧ a1=1 ∧ a8=6 ∧ a9=10) := by
  have hr : r ≤ 9 := by omega
  have hcases : r=0 ∨ r=1 ∨ (2≤r ∧ r≤7) ∨ r=8 ∨ r=9 := by omega
  rcases hcases with h|h|h|h|h
  · have hh1 := h1 (by omega); have hh8 := h8 (by omega); have hh9 := h9 (by omega)
    omega
  · have hh8 := h8 (by omega); have hh9 := h9 (by omega)
    have hns : n=272 ∨ n=264 := by omega
    rcases hns with hh|hh
    · left; omega
    · right; left; omega
  · have hh8 := h8 (by omega); have hh9 := h9 (by omega)
    omega
  · have hh9 := h9 (by omega)
    have hns : n=144 ∨ n=152 := by omega
    rcases hns with hh|hh <;> omega
  · have hns : n=128 ∨ n=136 := by omega
    rcases hns with hh|hh
    · have hlow : a0+a1=0 := by omega
      right; right; left; omega
    · have hlow : a0+a1≤1 := by omega
      have hcases : (a0=0 ∧ a1=0) ∨ a0=1 ∨ a1=1 := by omega
      rcases hcases with hh|hh|hh
      · right; right; right; left; omega
      · right; right; right; right; left; omega
      · right; right; right; right; right; omega

#print axioms order8_fixed_counts
