/-!
Kernel-checked divisibility core for the binary-form-plus-linear reduction.
This formalizes only the elementary gcd/divisibility step, not Evertse's theorem.
-/

theorem cancel_common_factor {d s n : Nat} (hd : 0 < d)
    (h : d * s ∣ d * n) : s ∣ n := by
  rcases h with ⟨k, hk⟩
  refine ⟨k, ?_⟩
  apply Nat.mul_left_cancel hd
  calc
    d * n = (d * s) * k := hk
    _ = d * (s * k) := by simp [Nat.mul_assoc]

theorem thue_mahler_divisibility_core
    {A d s c v : Nat}
    (hd : 0 < d) (hs : 0 < s)
    (hcop : Nat.Coprime s c)
    (hGdiv : d * s ∣ d * c * v)
    (hvdiv : v ∣ A * (d * s)) :
    ∃ t : Nat, v = s * t ∧ t ∣ A * d := by
  have hsc : s ∣ c * v := cancel_common_factor hd (by
    simpa [Nat.mul_assoc] using hGdiv)
  have hsv : s ∣ v := hcop.dvd_of_dvd_mul_left hsc
  rcases hsv with ⟨t, ht⟩
  refine ⟨t, ht, ?_⟩
  rcases hvdiv with ⟨k, hk⟩
  have hEq : s * (A * d) = s * (t * k) := by
    calc
      s * (A * d) = A * (d * s) := by simp [Nat.mul_comm, Nat.mul_left_comm]
      _ = v * k := hk
      _ = (s * t) * k := by rw [← ht]
      _ = s * (t * k) := by simp [Nat.mul_assoc]
  exact ⟨k, Nat.mul_left_cancel hs hEq⟩

#print axioms cancel_common_factor
#print axioms thue_mahler_divisibility_core
