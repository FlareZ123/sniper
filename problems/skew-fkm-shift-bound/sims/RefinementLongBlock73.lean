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
