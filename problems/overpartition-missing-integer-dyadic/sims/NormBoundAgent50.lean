import Std

/--
If the coefficient m in x^2 + m*y^2 = 4*2^d is larger than the
right-hand side, then y must vanish. This is the norm bound used in
the exact-order checks for the discriminants in the Agent 50 dossier.
-/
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
