import Lean
namespace AsymmetricDepthEquality

theorem equality_factorization
    (s mu a k n : Nat)
    (hmu : 0 < mu)
    (ha : a = s * (s - 1))
    (hk : k = mu + a)
    (hn : mu * (n - 1) = k * k) :
    Exists fun q => And (mu * q = a * a) (n - 1 = mu + 2 * a + q) := by
  have hbaseProd : mu * (mu + 2 * a) <= (mu + a) * (mu + a) := by
    have hleft : mu * (mu + 2 * a) = mu * mu + mu * a + mu * a := by
      simp [Nat.mul_add, Nat.mul_two, Nat.add_assoc, Nat.mul_comm]
    have hright : (mu + a) * (mu + a) = mu * mu + mu * a + (mu * a + a * a) := by
      simp [Nat.mul_add, Nat.mul_comm]
    rw [hleft, hright]
    omega
  have hbaseMul : mu * (mu + 2 * a) <= mu * (n - 1) := by
    rw [hn, hk]
    exact hbaseProd
  have hbase : mu + 2 * a <= n - 1 :=
    Nat.le_of_mul_le_mul_left hbaseMul hmu
  let q := n - 1 - mu - 2 * a
  have hsplit : n - 1 = mu + 2 * a + q := by
    dsimp [q]
    omega
  have h1 : mu * (n - 1) = mu * mu + mu * a + (mu * a + a * a) := by
    rw [hn, hk]
    simp [Nat.mul_add, Nat.mul_comm]
  have h2 : mu * (n - 1) = mu * mu + mu * a + (mu * a + mu * q) := by
    rw [hsplit]
    simp [Nat.mul_add, Nat.mul_comm, Nat.mul_two, Nat.add_assoc]
  have hcore := h1.symm.trans h2
  have hq : mu * q = a * a := by omega
  exact Exists.intro q (And.intro hq hsplit)

theorem product_sum_bound (mu q a : Nat) (hmu : 0 < mu) (hq : 0 < q)
    (hprod : mu * q = a * a) : mu + q <= a * a + 1 := by
  let x := mu - 1
  let y := q - 1
  have hx : mu = x + 1 := by dsimp [x]; omega
  have hy : q = y + 1 := by dsimp [y]; omega
  have hxy : (x + 1) * (y + 1) = a * a := by
    rw [hx.symm, hy.symm]
    exact hprod
  have hexp : (x + 1) * (y + 1) = x * y + x + y + 1 := by
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
    omega
  omega

theorem four_mul_le_square_sum (mu q : Nat) : 4 * (mu * q) <= (mu + q) * (mu + q) := by
  by_cases h : mu <= q
  · let d := q - mu
    have hq : q = mu + d := by dsimp [d]; omega
    rw [hq]
    have hl : 4 * (mu * (mu + d)) = 4 * mu * mu + 4 * mu * d := by
      simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hr : (mu + (mu + d)) * (mu + (mu + d)) =
        4 * mu * mu + 4 * mu * d + d * d := by
      simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    rw [hl, hr]
    omega
  · have hq : q <= mu := by omega
    let d := mu - q
    have hm : mu = q + d := by dsimp [d]; omega
    rw [hm]
    have hl : 4 * ((q + d) * q) = 4 * q * q + 4 * d * q := by
      simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hr : ((q + d) + q) * ((q + d) + q) =
        4 * q * q + 4 * d * q + d * d := by
      simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    rw [hl, hr]
    omega

theorem product_sum_lower_bound (mu q a : Nat) (hprod : mu * q = a * a) :
    2 * a <= mu + q := by
  by_cases h : 2 * a <= mu + q
  · exact h
  · have hlt : mu + q < 2 * a := by omega
    have hsq1 := four_mul_le_square_sum mu q
    have hsq2 := Nat.mul_self_lt_mul_self hlt
    rw [hprod] at hsq1
    have hfour : 4 * (a * a) = (2 * a) * (2 * a) := by
      simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm, Nat.mul_two]
    omega

theorem divisor_of_integral_srg_parameters
    (s mu a k n : Nat)
    (hmu : 0 < mu)
    (ha : a = s * (s - 1))
    (hk : k = mu + a)
    (hn : mu * (n - 1) = k * k) :
    Dvd.dvd mu (a * a) := by
  obtain ⟨q, hq, _⟩ := equality_factorization s mu a k n hmu ha hk hn
  exact Exists.intro q hq.symm

theorem equality_parameter_order_interval
    (s mu a k n : Nat)
    (hs : 2 <= s) (hmu : 0 < mu)
    (ha : a = s * (s - 1))
    (hk : k = mu + a)
    (hn : mu * (n - 1) = k * k) :
    4 * a + 1 <= n and n <= a * a + 2 * a + 2 := by
  obtain ⟨q, hprod, hsplit⟩ := equality_factorization s mu a k n hmu ha hk hn
  have hsm1 : 0 < s - 1 := by omega
  have haLower : 2 <= a := by
    rw [ha]
    exact Nat.le_trans hs (Nat.le_mul_of_pos_right s hsm1)
  have hqpos : 0 < q := by
    rcases Nat.eq_zero_or_pos q with hzero | hpos
    · have haSqPos : 0 < a * a := Nat.mul_pos (by omega) (by omega)
      simp [hzero] at hprod
      omega
    · exact hpos
  have hsumLower := product_sum_lower_bound mu q a hprod
  have hsumUpper := product_sum_bound mu q a hmu hqpos hprod
  have hnEq : n = mu + 2 * a + q + 1 := by omega
  rw [hnEq]
  constructor <;> omega

theorem complement_divisor_duality
    (mu q a : Nat) (hprod : mu * q = a * a) : q * mu = a * a := by
  simpa [Nat.mul_comm] using hprod

end AsymmetricDepthEquality
