import Lean
namespace AsymmetricDepthEquality

/-- Arithmetic core: k = mu + a and mu (n-1) = k^2 force a square divisor pair. -/
theorem equality_factorization
    (s mu a k n : Nat)
    (hmu : 0 < mu)
    (ha : a = s * (s - 1))
    (hk : k = mu + a)
    (hn : mu * (n - 1) = k * k) :
    ∃ q, mu * q = a * a ∧ n - 1 = mu + 2 * a + q := by
  have hbaseProd : mu * (mu + 2 * a) ≤ (mu + a) * (mu + a) := by
    have hleft : mu * (mu + 2 * a) = mu * mu + mu * a + mu * a := by
      simp [Nat.mul_add, Nat.mul_two, Nat.add_assoc, Nat.mul_comm]
    have hright : (mu + a) * (mu + a) = mu * mu + mu * a + (mu * a + a * a) := by
      simp [Nat.mul_add, Nat.mul_comm]
    rw [hleft, hright]
    omega
  have hbaseMul : mu * (mu + 2 * a) ≤ mu * (n - 1) := by
    rw [hn, hk]
    exact hbaseProd
  have hbase : mu + 2 * a ≤ n - 1 :=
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
  exact ⟨q, hq, hsplit⟩

/-- Product-sum upper endpoint for positive factors. -/
theorem product_sum_bound (mu q a : Nat) (hmu : 0 < mu) (hq : 0 < q)
    (hprod : mu * q = a * a) : mu + q ≤ a * a + 1 := by
  let x := mu - 1
  let y := q - 1
  have hx : mu = x + 1 := by dsimp [x]; omega
  have hy : q = y + 1 := by dsimp [y]; omega
  have hxy : (x + 1) * (y + 1) = a * a := by
    rw [← hx, ← hy]
    exact hprod
  have hexp : (x + 1) * (y + 1) = x * y + x + y + 1 := by
    simp [Nat.add_mul, Nat.mul_add, Nat.mul_comm]
    omega
  omega

theorem divisor_of_integral_srg_parameters
    (s mu a k n : Nat)
    (hmu : 0 < mu)
    (ha : a = s * (s - 1))
    (hk : k = mu + a)
    (hn : mu * (n - 1) = k * k) :
    mu ∣ a * a := by
  obtain ⟨q, hq, _⟩ := equality_factorization s mu a k n hmu ha hk hn
  exact ⟨q, hq.symm⟩

/-- For fixed integral least restricted eigenvalue -s, n <= (a+1)^2+1. -/
theorem equality_parameter_order_bound
    (s mu a k n : Nat)
    (hs : 2 ≤ s) (hmu : 0 < mu)
    (ha : a = s * (s - 1))
    (hk : k = mu + a)
    (hn : mu * (n - 1) = k * k) :
    n ≤ a * a + 2 * a + 2 := by
  obtain ⟨q, hprod, hsplit⟩ := equality_factorization s mu a k n hmu ha hk hn
  have hsm1 : 0 < s - 1 := by omega
  have haLower : 2 ≤ a := by
    rw [ha]
    exact Nat.le_trans hs (Nat.le_mul_of_pos_right s hsm1)
  have hqpos : 0 < q := by
    rcases Nat.eq_zero_or_pos q with hzero | hpos
    · have haSqPos : 0 < a * a := Nat.mul_pos (by omega) (by omega)
      simp [hzero] at hprod
      omega
    · exact hpos
  have hsum := product_sum_bound mu q a hmu hqpos hprod
  have hnEq : n = mu + 2 * a + q + 1 := by omega
  rw [hnEq]
  omega

theorem complement_divisor_duality
    (mu q a : Nat) (hprod : mu * q = a * a) : q * mu = a * a := by
  simpa [Nat.mul_comm] using hprod

end AsymmetricDepthEquality
