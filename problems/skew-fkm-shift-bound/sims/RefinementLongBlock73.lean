import Std

theorem two_mul_uv_ge_u_add_v_one {u v : Nat}
    (hu : 1 <= u) (hv : 1 <= v) (hs : 3 <= u + v) :
    u + v + 1 <= 2 * (u * v) := by
  by_cases hu1 : u = 1
  · subst u
    have hv2 : 2 <= v := by omega
    omega
  · have hu2 : 2 <= u := by omega
    by_cases hv1 : v = 1
    · subst v
      omega
    · have hv2 : 2 <= v := by omega
      have hv_mul : v <= u * v := by
        calc
          v = 1 * v := by omega
          _ <= u * v := Nat.mul_le_mul_right v hu
      have hmul : u * 2 <= u * v := Nat.mul_le_mul_left u hv2
      have hu_plus : u + 1 <= u * v := by
        have hmul' : u + u <= u * v := by simpa [Nat.mul_two] using hmul
        omega
      have hsum : u + v + 1 <= u * v + u * v := by omega
      calc
        u + v + 1 <= u * v + u * v := hsum
        _ = 2 * (u * v) := (Nat.two_mul (u * v)).symm

theorem long_block_vandermonde_ratio_bound {u v : Nat}
    (hu : 1 <= u) (hv : 1 <= v) (hk : 3 <= u + v) :
    3 * (u * v) >= (u + 1) * (v + 1) := by
  have h := two_mul_uv_ge_u_add_v_one hu hv hk
  have hexpand : (u + 1) * (v + 1) = u * v + u + v + 1 := by
    simp [Nat.add_mul, Nat.mul_add]
    omega
  rw [hexpand]
  have hadd := Nat.add_le_add_left h (u * v)
  have hadd' : u * v + u + v + 1 <= u * v + 2 * (u * v) := by
    simpa [Nat.add_assoc] using hadd
  calc
    u * v + u + v + 1 <= u * v + 2 * (u * v) := hadd'
    _ = 3 * (u * v) := by
      calc
        u * v + 2 * (u * v) = 2 * (u * v) + u * v := by omega
        _ = 3 * (u * v) := by
          symm
          exact Nat.succ_mul 2 (u * v)

theorem three_block_long_for_m_ge7 {a b c : Nat}
    (h : 7 <= a + b + c) :
    3 <= a ∨ 3 <= b ∨ 3 <= c := by
  omega

theorem five_row_short_partition : 2 + 2 + 1 = 5 := by omega

theorem three_block_partition_six {a b c : Nat}
    (h : a + b + c = 6) :
    (3 <= a ∨ 3 <= b ∨ 3 <= c) ∨ (a = 2 ∧ b = 2 ∧ c = 2) := by
  omega

theorem three_blocks_sum_le_three_times_upper_bound {a b c K : Nat}
    (ha : a <= K) (hb : b <= K) (hc : c <= K) :
    a + b + c <= 3 * K := by
  omega


theorem pair_surplus_crossmult {s t : Nat}
    (hs : 1 <= s) (ht : 1 <= t) (hsum : 3 <= s + t) :
    4 * (s + 1) * (t + 1) <= 3 * (t * (t + 1) + s * (s + 1)) := by
  by_cases hs1 : s = 1
  · subst s
    have ht2 : 2 <= t := by omega
    by_cases htEq : t = 2
    · subst t
      norm_num
    · have ht3 : 3 <= t := by omega
      have hmul : 3 * t <= t * t := Nat.mul_le_mul_right t ht3
      have hmul' : 9 * t <= 3 * (t * t) := Nat.mul_le_mul_left 3 hmul
      have hlin : 5 * t + 2 <= 9 * t := by omega
      have hcore : 5 * t + 2 <= 3 * (t * t) := by omega
      calc
        4 * (1 + 1) * (t + 1) = 8 * t + 8 := by omega
        _ <= 3 * (t * t) + 3 * t + 6 := by omega
        _ = 3 * (t * (t + 1) + 1 * (1 + 1)) := by
          simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
  · have hs2 : 2 <= s := by omega
    by_cases ht1 : t = 1
    · subst t
      by_cases h : s = 2
      · subst s
        norm_num
      · have hs3 : 3 <= s := by omega
        have hmul : 3 * s <= s * s := Nat.mul_le_mul_right s hs3
        have hmul' : 9 * s <= 3 * (s * s) := Nat.mul_le_mul_left 3 hmul
        have hlin : 5 * s + 2 <= 9 * s := by omega
        have hcore : 5 * s + 2 <= 3 * (s * s) := by omega
        calc
          4 * (s + 1) * (1 + 1) = 8 * s + 8 := by omega
          _ <= 3 * (s * s) + 3 * s + 6 := by omega
          _ = 3 * (1 * (1 + 1) + s * (s + 1)) := by
            simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    · have ht2 : 2 <= t := by omega
      have hst : 2 * (s * t) <= s * s + t * t := by
        by_cases h : s <= t
        · have h1 : s * s <= s * t := Nat.mul_le_mul_left s h
          have h2 : s * t <= t * t := Nat.mul_le_mul_right t h
          omega
        · have h : t <= s := by omega
          have h1 : t * t <= t * s := Nat.mul_le_mul_left t h
          have h2 : t * s <= s * s := Nat.mul_le_mul_right s h
          omega
      have hmul1 : 2 * s <= s * t := Nat.mul_le_mul_left s ht2
      have hmul2 : 2 * t <= s * t := Nat.mul_le_mul_left t hs2
      have hsum2 : s + t + 4 <= 2 * (s * t) := by omega
      have hmid : 4 * (s * t) + s + t + 4 <= 6 * (s * t) := by omega
      have hst3 : 6 * (s * t) <= 3 * (s * s) + 3 * (t * t) := by
        have h := Nat.mul_le_mul_left 3 hst
        simpa [Nat.mul_add, Nat.mul_assoc] using h
      have hfinal : 4 * (s * t) + s + t + 4 <= 3 * (s * s) + 3 * (t * t) := by omega
      calc
        4 * (s + 1) * (t + 1) = 4 * (s * t) + 4 * s + 4 * t + 4 := by
          simp [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
          omega
        _ <= 3 * (s * s) + 3 * (t * t) + 3 * s + 3 * t := by omega
        _ = 3 * (t * (t + 1) + s * (s + 1)) := by
          simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
