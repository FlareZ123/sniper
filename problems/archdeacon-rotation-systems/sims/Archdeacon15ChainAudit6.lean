import Lean

/-!
Independent proof audit of the final two steps in the conditional
Archdeacon order-15 deletion chain. These lemmas isolate the logical
implications from the numerical cut table: a hypothetical p_14 >= 678
has two p_13 deletions >= 484, and a hypothetical p_15 >= 925 has
two p_14 deletions >= 678, provided the preceding global caps hold.
-/

theorem order14_largest_parent_ge485
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 : Nat)
    (hsum : 6780 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12+a13)
    (hcap : a0 <= 490)
    (hmax : a1 <= a0 ∧ a2 <= a0 ∧ a3 <= a0 ∧ a4 <= a0 ∧
      a5 <= a0 ∧ a6 <= a0 ∧ a7 <= a0 ∧ a8 <= a0 ∧
      a9 <= a0 ∧ a10 <= a0 ∧ a11 <= a0 ∧ a12 <= a0 ∧ a13 <= a0)
    : 485 <= a0 := by
  omega

theorem order14_second_parent_ge484
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 : Nat)
    (hsum : 6780 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12+a13)
    (hcap : a0 <= 490)
    (hrest : a2 <= a1 ∧ a3 <= a1 ∧ a4 <= a1 ∧ a5 <= a1 ∧
      a6 <= a1 ∧ a7 <= a1 ∧ a8 <= a1 ∧ a9 <= a1 ∧
      a10 <= a1 ∧ a11 <= a1 ∧ a12 <= a1 ∧ a13 <= a1)
    : 484 <= a1 := by
  omega

theorem order15_largest_parent_ge679
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 : Nat)
    (hsum : 10175 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12+a13+a14)
    (hcap : a0 <= 686)
    (hmax : a1 <= a0 ∧ a2 <= a0 ∧ a3 <= a0 ∧ a4 <= a0 ∧
      a5 <= a0 ∧ a6 <= a0 ∧ a7 <= a0 ∧ a8 <= a0 ∧
      a9 <= a0 ∧ a10 <= a0 ∧ a11 <= a0 ∧ a12 <= a0 ∧
      a13 <= a0 ∧ a14 <= a0)
    : 679 <= a0 := by
  omega

theorem order15_second_parent_ge678
    (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 : Nat)
    (hsum : 10175 <= a0+a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11+a12+a13+a14)
    (hcap : a0 <= 686)
    (hrest : a2 <= a1 ∧ a3 <= a1 ∧ a4 <= a1 ∧ a5 <= a1 ∧
      a6 <= a1 ∧ a7 <= a1 ∧ a8 <= a1 ∧ a9 <= a1 ∧
      a10 <= a1 ∧ a11 <= a1 ∧ a12 <= a1 ∧
      a13 <= a1 ∧ a14 <= a1)
    : 678 <= a1 := by
  omega

theorem order14_second_parent_strict_cut : 490 + 13 * 483 < 10 * 678 := by decide
theorem order15_second_parent_strict_cut : 686 + 14 * 677 < 11 * 925 := by decide
theorem order14_average_parent_ceiling : 14 * 485 >= 10 * 678 ∧ 14 * 484 < 10 * 678 := by decide
theorem order15_average_parent_ceiling : 15 * 679 >= 11 * 925 ∧ 15 * 678 < 11 * 925 := by decide
