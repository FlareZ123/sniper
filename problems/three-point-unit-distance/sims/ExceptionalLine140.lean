import Std

/-! Algebraic and order checks for the exceptional-line rigidity argument.
The real rational functions, limits, and incidence geometry are in the prose proof. -/

theorem step_le_forward (s : Int → Int) (h : ∀ i, s (i+1) ≤ s i)
    (i : Int) (n : Nat) : s (i + n) ≤ s i := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ht := h (i + n)
    have he : i + (↑(n+1) : Int) = i + ↑n + 1 := by omega
    rw [he]
    exact Int.le_trans ht ih

theorem step_le_backward (s : Int → Int) (h : ∀ i, s (i+1) ≤ s i)
    (i : Int) (n : Nat) : s i ≤ s (i - n) := by
  have ht := step_le_forward s h (i-n) n
  have he : i - (n : Int) + n = i := by omega
  rwa [he] at ht

theorem two_sided_bracket (s : Int → Int) (h : ∀ i, s (i+1) ≤ s i)
    (i : Int) (l r : Nat) : s (i+r) ≤ s i ∧ s i ≤ s (i-l) :=
  ⟨step_le_forward s h i r, step_le_backward s h i l⟩

-- Squared horizontal determinant of the difference of two rotations.
theorem rotation_diff_det (a b c d : Int) :
    (a-c)*(a-c) - (-(b-d))*(b-d) = (a-c)^2+(b-d)^2 := by
  grind

-- The two reflection matrices differ by a determinant of opposite sign.
theorem reflection_diff_det (a b c d : Int) :
    (a-c)*(-(a-c))-(b-d)*(b-d) = -((a-c)^2+(b-d)^2) := by
  grind

-- Subtracting the distances to two distinct axis centers fixes the height.
theorem two_axis_centers (x y z w a b : Int) (hab : a ≠ b)
    (ha : x + (z-a)^2 = y + (w-a)^2)
    (hb : x + (z-b)^2 = y + (w-b)^2) : z = w := by
  have hh : 2*(b-a)*(z-w) = 0 := by grind
  have hba : b-a ≠ 0 := by omega
  have h2 : (2:Int) ≠ 0 := by decide
  have hn : 2*(b-a) ≠ 0 := Int.mul_ne_zero h2 hba
  have hz : z-w=0 := (Int.mul_eq_zero.mp hh).resolve_left hn
  omega

#print axioms step_le_forward
#print axioms step_le_backward
#print axioms two_sided_bracket
#print axioms rotation_diff_det
#print axioms reflection_diff_det
#print axioms two_axis_centers
