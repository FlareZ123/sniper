import Std

/-- If the coefficient m in x^2 + m*y^2 = 4*2^d is larger than the
right-hand side, then y must vanish. This is the norm bound used in
the exact-order checks for the discriminants in the Agent 50 dossier. -/
theorem norm_y_zero {m d x y : Nat}
    (hm : 4 * 2^d < m)
    (h : x^2 + m*y^2 = 4 * 2^d) : y = 0 := by
  by_contra hy
  have hypos : 1 <= y := Nat.one_le_iff_ne_zero.mpr hy
  have h1 : m <= m*y := by
    have := Nat.mul_le_mul_left m hypos
    simpa using this
  have h2 : m*y <= m*y*y := by
    have := Nat.mul_le_mul_left (m*y) hypos
    simpa [Nat.mul_assoc] using this
  have h3 : m <= m*y*y := le_trans h1 h2
  have h4 : m*y*y <= x^2 + m*y*y := Nat.le_add_left _ _
  have h5 : m <= 4 * 2^d := by
    calc
      m <= m*y*y := h3
      _ <= x^2 + m*y*y := h4
      _ = 4 * 2^d := h
  omega

/-- A square cannot be a power of two with odd exponent. -/
theorem no_sq_pow_two_odd : ∀ n x : Nat, n % 2 = 1 → x*x = 2^n → False := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro x hn h
    cases n with
    | zero => omega
    | succ k =>
      have hdivPow : 2 ∣ 2^(k+1) := by
        refine ⟨2^k, ?_⟩
        simp [pow_succ, Nat.mul_comm]
      have hdivx : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow 2 (by rw [h]; exact hdivPow)
      rcases hdivx with ⟨y, rfl⟩
      cases k with
      | zero =>
        simp [pow_succ, Nat.mul_assoc] at h
        omega
      | succ j =>
        have hmul : 4 * (y*y) = (2*y)*(2*y) := by
          simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
        have hpow : 2^(j+2) = 4 * 2^j := by
          calc
            2^(j+2) = 2^j * 2^2 := by rw [Nat.pow_add]
            _ = 4 * 2^j := by norm_num [Nat.mul_comm]
        have hEq : 4 * (y*y) = 4 * 2^j := by
          calc
            4 * (y*y) = (2*y)*(2*y) := hmul
            _ = 2^(j+2) := h
            _ = 4 * 2^j := hpow
        have hy : y*y = 2^j := Nat.mul_left_cancel hEq
        have hj : j % 2 = 1 := by omega
        exact ih j (by omega) y hj hy


/-- The norm equation has no solution when m dominates and d+2 is odd. -/
theorem no_norm_solution_odd_exponent {m d x y : Nat}
    (hm : 4 * 2^d < m)
    (hd : (d+2) % 2 = 1)
    (h : x^2 + m*y^2 = 4 * 2^d) : False := by
  have hy0 : y = 0 := norm_y_zero hm h
  subst y
  have hx : x*x = 2^(d+2) := by
    calc
      x*x = 4 * 2^d := by simpa using h
      _ = 2^(d+2) := by
        rw [Nat.pow_add]
        norm_num [Nat.mul_comm]
  exact no_sq_pow_two_odd (d+2) x hd hx
