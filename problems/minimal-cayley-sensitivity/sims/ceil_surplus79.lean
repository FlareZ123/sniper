import Init

theorem ceil_gain (a c n d : Nat) (hac : a ≤ c) (hc : 0 < c) :
    (n + c - 1) / c ≤ d + (n - a * d + c - 1) / c := by
  apply (Nat.div_le_iff_le_mul hc).2
  have hc1 : 1 ≤ c := Nat.one_le_iff_ne_zero.mpr (Nat.ne_of_gt hc)
  have hcancel : n + c - 1 ≤
      (d + (n - a * d + c - 1) / c) * c + c - 1 ↔
      n ≤ (d + (n - a * d + c - 1) / c) * c := by
    rw [Nat.add_sub_assoc hc1 n,
      Nat.add_sub_assoc hc1 ((d + (n - a * d + c - 1) / c) * c)]
    exact Nat.add_le_add_iff_right
  apply hcancel.mpr
  by_cases h : a * d ≤ n
  · let m := n - a * d
    let q := (m + c - 1) / c
    have hq : m + c - 1 ≤ q * c + c - 1 :=
      (Nat.div_le_iff_le_mul hc).1 (Nat.le_refl q)
    have hm : m ≤ q * c := by
      rw [Nat.add_sub_assoc hc1 m, Nat.add_sub_assoc hc1 (q * c)] at hq
      exact Nat.add_le_add_iff_right.1 hq
    have hmul : a * d ≤ c * d := Nat.mul_le_mul_right d hac
    have hn : n ≤ (d + q) * c := by
      calc
        n = m + a * d := by
          dsimp [m]
          exact (Nat.sub_add_cancel h).symm
        _ ≤ q * c + c * d := Nat.add_le_add hm hmul
        _ = (d + q) * c := by
          simp [Nat.add_mul, Nat.add_comm, Nat.mul_comm c d]
    simpa [m, q] using hn
  · have hlt : n < a * d := Nat.lt_of_not_ge h
    have hmul : a * d ≤ c * d := Nat.mul_le_mul_right d hac
    have hn : n ≤ (d + (n - a * d + c - 1) / c) * c := by
      calc
        n ≤ c * d := Nat.le_trans (Nat.le_of_lt hlt) hmul
        _ = d * c := Nat.mul_comm c d
        _ ≤ (d + (n - a * d + c - 1) / c) * c :=
          Nat.mul_le_mul_right c (Nat.le_add_right d ((n - a * d + c - 1) / c))
    exact hn

theorem regular_product_gain (d n t D : Nat) (hd : 1 ≤ d) :
    (n * t + (d * d + 1) - 1) / (d * d + 1) ≤
      D + (n * t - (d + 1) * D + (d * d + 1) - 1) / (d * d + 1) := by
  have ha : d + 1 ≤ d * d + 1 :=
    Nat.add_le_add_right (Nat.le_mul_of_pos_left d hd) 1
  exact ceil_gain (d + 1) (d * d + 1) (n * t) D ha (Nat.zero_lt_succ (d * d))
