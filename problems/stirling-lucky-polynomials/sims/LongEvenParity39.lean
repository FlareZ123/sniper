import Init

/-- The ceiling of half the internal occupied capacity
    p = 2*t + r0 + r1 - e. -/
def halfCap (t r0 r1 e : Nat) : Nat := (2*t + r0 + r1 - e + 1) / 2

/-- Natural-number factorial, kept local to avoid external dependencies. -/
def fact : Nat → Nat
| 0 => 1
| n+1 => (n+1) * fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp [fact]
    omega

theorem fact_mono_step (n : Nat) : fact n ≤ fact (n+1) := by
  rw [fact]
  have h : 1 ≤ n+1 := by omega
  have hm := Nat.mul_le_mul_right (fact n) h
  simpa using hm

theorem fact_mono (a b : Nat) (hab : a ≤ b) : fact a ≤ fact b := by
  induction b with
  | zero => simp at hab; simp [hab]
  | succ b ih =>
    by_cases h : a ≤ b
    · exact Nat.le_trans (ih h) (fact_mono_step b)
    · have : a = b+1 := by omega
      simp [this]

/-- For e <= 1, the half-capacity dominates t + min(r0,r1). -/
theorem halfCap_ge_min (t r0 r1 e : Nat) (he : e ≤ 1) :
    t + min r0 r1 ≤ halfCap t r0 r1 e := by
  unfold halfCap
  omega

/-- For every terminal carry, at most floor(e/2) factorial positions are lost. -/
theorem halfCap_ge_min_floor (t r0 r1 e : Nat) :
    t + min r0 r1 ≤ halfCap t r0 r1 e + e / 2 := by
  unfold halfCap
  omega

/-- For e <= 3, the half-capacity is at worst one below t + min(r0,r1). -/
theorem halfCap_ge_min_sub_one (t r0 r1 e : Nat) (he : e ≤ 3) :
    t + min r0 r1 ≤ halfCap t r0 r1 e + 1 := by
  unfold halfCap
  omega

/-- If h is at most one below t+m and m! pays t+m, then
    (t+m)! <= m! * h!. -/
theorem factorial_mixed_ratio (t m h : Nat)
    (hh : t + m ≤ h + 1) (hm : t + m ≤ fact m) :
    fact (t + m) ≤ fact m * fact h := by
  by_cases hlarge : t + m ≤ h
  · have hmono := fact_mono (t + m) h hlarge
    have hp := fact_pos m
    have hone : 1 ≤ fact m := by omega
    have hmul := Nat.mul_le_mul_right (fact h) hone
    exact Nat.le_trans hmono (by simpa using hmul)
  · have heq : h = t + m - 1 := by omega
    have htm : t + m ≠ 0 := by
      intro hzero
      apply hlarge
      rw [hzero]
      exact Nat.zero_le h
    have hfac : fact (t + m) = (t + m) * fact (t + m - 1) := by
      cases hN : t + m with
      | zero => exact (htm hN).elim
      | succ n => simp [fact]
    have hmul := Nat.mul_le_mul_right (fact (t + m - 1)) hm
    calc
      fact (t + m) = (t + m) * fact (t + m - 1) := hfac
      _ ≤ fact m * fact (t + m - 1) := hmul
      _ = fact m * fact h := by rw [heq]

/-- Arithmetic corollary for terminal carry <= 1. -/
theorem long_even_low_terminal_carry (t r0 r1 e : Nat) (he : e ≤ 1) :
    fact (t + min r0 r1) ≤ fact (halfCap t r0 r1 e) := by
  apply fact_mono
  exact halfCap_ge_min t r0 r1 e he

/-- Arithmetic corollary for terminal carry <= 3 and the one-factor reserve. -/
theorem long_even_terminal_carry_three (t r0 r1 e : Nat) (he : e ≤ 3)
    (hm : t + min r0 r1 ≤ fact (min r0 r1)) :
    fact (t + min r0 r1) ≤ fact (min r0 r1) * fact (halfCap t r0 r1 e) := by
  apply factorial_mixed_ratio t (min r0 r1) (halfCap t r0 r1 e)
  · exact halfCap_ge_min_sub_one t r0 r1 e he
  · exact hm

#print axioms long_even_low_terminal_carry
#print axioms long_even_terminal_carry_three
