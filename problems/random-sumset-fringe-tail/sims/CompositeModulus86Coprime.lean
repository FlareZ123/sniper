import Std

/- A small factorial recurrence, kept explicit because this file uses Std
   rather than Mathlib's arithmetic API. -/
def factorial86 : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial86 n

theorem dvd_factorial86 {n j : Nat} (hj : 0 < j) (hjn : j ≤ n) : j ∣ factorial86 n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : j = n+1
    · subst j
      exact ⟨factorial86 n, by simp [factorial86]⟩
    · have hjn' : j ≤ n := by omega
      obtain ⟨k, hk⟩ := ih hjn'
      refine ⟨(n+1)*k, ?_⟩
      simp [factorial86, hk, Nat.mul_assoc, Nat.mul_comm]

theorem coprime_construction (C F : Nat) : Nat.Coprime (1 + C*F) (C*F) := by
  rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_add_self_left]
  simp

theorem coprime_of_dvd {a b d : Nat} (h : Nat.Coprime a b) (hd : d ∣ b) : Nat.Coprime a d := by
  rw [Nat.coprime_iff_gcd_eq_one] at h ⊢
  rw [Nat.gcd_eq_one_iff] at h ⊢
  intro c hca hcd
  rcases hcd with ⟨l, hl⟩
  rcases hd with ⟨k, hk⟩
  apply h c hca
  refine ⟨l*k, ?_⟩
  calc
    b = d*k := hk
    _ = (c*l)*k := by rw [hl]
    _ = c*(l*k) := by ac_rfl

theorem safe_base_coprime_C (C M : Nat) :
    Nat.Coprime (1 + C*factorial86 (M+2)) C := by
  apply coprime_of_dvd (coprime_construction C (factorial86 (M+2)))
  exact ⟨factorial86 (M+2), by simp⟩

theorem safe_base_coprime_small (C M j : Nat) (hj : 0 < j) (hjm : j ≤ M+2) :
    Nat.Coprime (1 + C*factorial86 (M+2)) j := by
  have hbase := coprime_construction C (factorial86 (M+2))
  have hdiv : j ∣ C*factorial86 (M+2) :=
    Nat.dvd_trans (dvd_factorial86 hj hjm) (Nat.dvd_mul_left (factorial86 (M+2)) C)
  exact coprime_of_dvd hbase hdiv

theorem safe_modulus_coprime_small (C M r j : Nat) (hj : 0 < j) (hjm : j ≤ M+2) :
    Nat.Coprime ((1 + C*factorial86 (M+2))^r) j := by
  exact Nat.Coprime.pow_left r (safe_base_coprime_small C M j hj hjm)

theorem safe_modulus_coprime_C (C M r : Nat) :
    Nat.Coprime ((1 + C*factorial86 (M+2))^r) C := by
  exact Nat.Coprime.pow_left r (safe_base_coprime_C C M)

#print axioms safe_base_coprime_C
#print axioms safe_base_coprime_small
#print axioms safe_modulus_coprime_small
#print axioms safe_modulus_coprime_C
