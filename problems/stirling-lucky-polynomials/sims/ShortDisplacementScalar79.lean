import Std
namespace ShortDisplacementScalar79

def fall : Nat → Nat → Nat
  | _, 0 => 1
  | a, k+1 => a * fall (a-1) k

theorem pow_two_succ_ge (k : Nat) : k+1 ≤ 2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

theorem fall_half (a b k : Nat) (hab : 2*a ≤ b) : 2^k * fall a k ≤ fall b k := by
  induction k generalizing a b with
  | zero => simp [fall]
  | succ k ih =>
    by_cases ha : a=0
    · subst a
      simp [fall]
    · have htail : 2*(a-1) ≤ b-1 := by omega
      have hm := Nat.mul_le_mul hab (ih (a-1) (b-1) htail)
      simpa only [fall, Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hm

theorem weak_half (a b k : Nat) (ha : 2 ≤ a) (hab : 2*a ≤ b+1) :
    3*2^k * fall a (k+1) ≤ 2*fall b (k+1) := by
  have hfirst : 3*a ≤ 2*b := by omega
  have htail : 2*(a-1) ≤ b-1 := by omega
  have hm := Nat.mul_le_mul hfirst (fall_half (a-1) (b-1) k htail)
  simpa only [fall, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hm

theorem twice_k_bound (k : Nat) (hk : 1 ≤ k) : 2*(k+2) ≤ 3*2^k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=0
    · subst k
      decide
    · have hprev := ih (by omega)
      rw [Nat.pow_succ]
      omega

theorem shifted_fall_comparison (a b k : Nat) (ha : 2 ≤ a) (hab : 2*a ≤ b+1)
    (hk : 2 ≤ k) : (k+1)*fall a k ≤ fall b k := by
  obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := ⟨k-1,by omega⟩
  have hw := weak_half a b j ha hab
  have hs := twice_k_bound j (by omega)
  have hmul := Nat.mul_le_mul_right (fall a (j+1)) hs
  have ht := Nat.le_trans hmul hw
  have hh : 2*((j+2)*fall a (j+1)) ≤ 2*fall b (j+1) := by
    simpa only [Nat.mul_assoc] using ht
  have hh2 := Nat.le_of_mul_le_mul_left hh (by decide)
  simpa only [Nat.add_assoc] using hh2

theorem four_times_le_pow (m : Nat) (hm : 4 ≤ m) : 4*m ≤ 2^m := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : m=3
    · subst m
      decide
    · have hp := ih (by omega)
      rw [Nat.pow_succ]
      omega

theorem large_balanced (f : Nat) (hf : 7 ≤ f) : 2*f ≤ 2^((f+1)/2) := by
  have hm : 4 ≤ (f+1)/2 := by omega
  have hp := four_times_le_pow ((f+1)/2) hm
  omega

theorem ratio_decreases_central (f : Nat) (hf : 3 ≤ f) :
    (f+1)^2*(f+2) ≤ (2*f+1)*2*f^2 := by
  have h1 : 3*(f+1) ≤ 4*f := by omega
  have h2 : f+2 ≤ 2*f+1 := by omega
  have h3 := Nat.mul_le_mul h1 h1
  have h4 := Nat.mul_le_mul h3 h2
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at *
  -- 9 * left <= 16 * f^2 * (2f+1) <= 18 * f^2 * (2f+1).
  have h5 : 16*(f*f*(2*f+1)) ≤ 18*(f*f*(2*f+1)) := by omega
  have h6 : 9*((f+1)*(f+1)*(f+2)) ≤ 16*(f*f*(2*f+1)) := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h4
  have h7 := Nat.le_trans h6 h5
  have h8 : 9*((2*f+1)*2*(f*f)) = 18*(f*f*(2*f+1)) := by
    calc
      _ = (9*2)*(f*f*(2*f+1)) := by ac_rfl
      _ = _ := rfl
  rw [← h8] at h7
  exact Nat.le_of_mul_le_mul_left h7 (by decide)

#print axioms pow_two_succ_ge
#print axioms fall_half
#print axioms weak_half
#print axioms shifted_fall_comparison
#print axioms large_balanced
#print axioms ratio_decreases_central
end ShortDisplacementScalar79
