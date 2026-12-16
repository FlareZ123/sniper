import Std

/- Arithmetic core of the complementary-minor degree estimate.
   The matrix identities and finite-field sums are proved on paper. -/
theorem rectangular_rank_degree_bound (d r h k : Nat)
    (hd : h ≤ d) (hr : h ≤ r) (hh : 0 < h)
    (hk : k + 2 ≤ d + r) :
    h * (k + 1) < d * r + h * h := by
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hd
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le hr
  have t := Nat.mul_le_mul_left h hk
  rw [ha, hb] at t ⊢
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one] at t ⊢
  rw [Nat.mul_comm a h]
  omega

theorem rectangular_rank_scaled_degree_bound (d r h k c s : Nat)
    (hd : h ≤ d) (hr : h ≤ r) (hh : 0 < h)
    (hk : k + 2 ≤ d + r) (hc : 0 < c)
    (hs : d * r * c ≤ s) (hs' : s ≤ h * k * c) :
    h * k * c - s + h * c < h * h * c := by
  have t := Nat.mul_lt_mul_of_pos_right (rectangular_rank_degree_bound d r h k hd hr hh hk) hc
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one] at t
  omega

#print axioms rectangular_rank_degree_bound
#print axioms rectangular_rank_scaled_degree_bound
