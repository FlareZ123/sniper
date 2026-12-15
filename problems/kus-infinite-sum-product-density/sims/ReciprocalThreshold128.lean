import Std

namespace ReciprocalThreshold128

/-- Integer-scaled form of PP' + S + S' <= 2 whenever one joint
    sum S+P or S'+P' is at most 1.  No spectral or density assumptions here. -/
theorem full_bound (n s p t q : Nat)
    (hs : s ≤ n) (hp : p ≤ n) (ht : t ≤ n) (hq : q ≤ n)
    (h : s + p ≤ n ∨ t + q ≤ n) :
    p*q + n*(s+t) ≤ 2*n*n := by
  rcases h with h | h
  · have h1 : p*q ≤ n*p := by
      rw [Nat.mul_comm n p]
      exact Nat.mul_le_mul_left p hq
    have h2 := Nat.mul_le_mul_left n h
    have h3 := Nat.mul_le_mul_left n ht
    rw [Nat.mul_add] at h2 ⊢
    rw [Nat.mul_assoc, Nat.two_mul]
    omega
  · have h1 : p*q ≤ n*q := Nat.mul_le_mul_right q hp
    have h2 := Nat.mul_le_mul_left n h
    have h3 := Nat.mul_le_mul_left n hs
    rw [Nat.mul_add] at h2 ⊢
    rw [Nat.mul_assoc, Nat.two_mul]
    omega

/-- Equality on a mutual diagonal hole forces both product kernels zero. -/
theorem diagonal_equality (n s p t q : Nat) (hn : 0 < n)
    (hp : p ≤ n) (hq : q ≤ n)
    (h₁ : s+p ≤ n) (h₂ : t+q ≤ n)
    (he : p*q + n*(s+t) = 2*n*n) : p = 0 ∧ q = 0 := by
  have ha := Nat.mul_le_mul_left n h₁
  have hb := Nat.mul_le_mul_left n h₂
  have hc : p*q ≤ n*p := by
    rw [Nat.mul_comm n p]
    exact Nat.mul_le_mul_left p hq
  have hd : p*q ≤ n*q := Nat.mul_le_mul_right q hp
  rw [Nat.mul_add] at ha hb he
  have he' : p*q + (n*s + n*t) = n*n+n*n := by
    simpa only [Nat.mul_assoc, Nat.two_mul, Nat.add_mul] using he
  have hp0 : n*p = 0 := by omega
  have hq0 : n*q = 0 := by omega
  constructor
  · rcases Nat.eq_zero_or_pos p with h | h
    · exact h
    · have hh := Nat.mul_pos hn h
      omega
  · rcases Nat.eq_zero_or_pos q with h | h
    · exact h
    · have hh := Nat.mul_pos hn h
      omega

/-- Integer-scaled lower bound for two bounded variables. -/
theorem frechet_lower (n s q : Nat) (hs : s ≤ n) (hq : q ≤ n) :
    n*(s+q) ≤ n*n+s*q := by
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hs
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le hq
  have ha' : n = s+a := ha
  have hb' : n = q+b := hb
  have h1 : n*n = (s+a)*(q+b) := by rw [← ha', ← hb']
  have h2 : n*s = s*(q+b) := by rw [← hb', Nat.mul_comm]
  have h3 : n*q = (s+a)*q := by rw [← ha']
  simp only [Nat.mul_add, Nat.add_mul] at h1 h2 h3 ⊢
  omega

/-- No triangular mutual accumulation: if the reverse product is positive,
    the forward sum-plus-product cannot exceed one. -/
theorem triangular_bound (n s p q : Nat) (h : q = 0 ∨ s+p ≤ n) :
    s*q+p*q ≤ n*q := by
  rcases h with h | h
  · simp [h]
  · rw [← Nat.add_mul]
    exact Nat.mul_le_mul_right q h

/-- A scaled rational check of the rearrangement of the integrated full bound. -/
theorem full_exclusion (n d e v : Nat) (hv : e*e ≤ v)
    (hi : v+2*n*d ≤ 2*n*n) : e*e+2*n*d ≤ 2*n*n := by omega

#print axioms full_bound
#print axioms diagonal_equality
#print axioms frechet_lower
#print axioms triangular_bound
#print axioms full_exclusion
end ReciprocalThreshold128
