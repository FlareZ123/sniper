import Std

namespace RareDigit71

def countHigh (B : Nat) (H : Nat → Bool) : Nat → Nat → Nat
  | 0, _ => 0
  | d+1, n => (if H (n % B) then 1 else 0) + countHigh B H d (n / B)

theorem count_le (B : Nat) (H : Nat → Bool) (d n : Nat) : countHigh B H d n ≤ d := by
  induction d generalizing n with
  | zero => simp [countHigh]
  | succ d ih =>
    simp only [countHigh]
    have hp := ih (n / B)
    split <;> omega

theorem carry (B : Nat) (H : Nat → Bool) (hb : 2 ≤ B)
    (h0 : H 0 = false) (hLast : H (B-1) = false) (d n : Nat) :
    countHigh B H d n ≤ countHigh B H d (n+1) + 1 ∧
    countHigh B H d (n+1) ≤ countHigh B H d n + 1 := by
  induction d generalizing n with
  | zero => simp [countHigh]
  | succ d ih =>
    have hB : 0 < B := by omega
    have hOne : 1 % B = 1 := Nat.mod_eq_of_lt (by omega)
    by_cases h : (n+1) % B = 0
    · have hmod : (n % B + 1) % B = 0 := by
        rw [← hOne, ← Nat.add_mod]
        exact h
      have hr : n % B = B-1 := by
        have hlt := Nat.mod_lt n hB
        by_cases he : n % B + 1 < B
        · rw [Nat.mod_eq_of_lt he] at hmod
          omega
        · omega
      have hd := Nat.succ_div_of_mod_eq_zero h
      simpa [countHigh, h, h0, hr, hLast, hd] using ih (n / B)
    · have hd := Nat.succ_div_of_mod_ne_zero h
      simp only [countHigh, hd]
      split <;> split <;> omega

theorem digit_decompose (B : Nat) (H : Nat → Bool) (p d n : Nat) :
    countHigh B H (p+d) n = countHigh B H p n + countHigh B H d (n / B^p) := by
  induction p generalizing n with
  | zero => simp [countHigh]
  | succ p ih =>
    rw [Nat.succ_add]
    simp only [countHigh]
    rw [ih (n / B), Nat.add_assoc, Nat.div_div_eq_div_mul, Nat.pow_succ, Nat.mul_comm B (B^p)]

theorem quotient_span (B p j k : Nat) (hb : 0 < B) (hjk : j ≤ k) (hspan : k-j < B^p) :
    k / B^p = j / B^p ∨ k / B^p = j / B^p + 1 := by
  have hpow : 0 < B^p := Nat.pow_pos hb
  obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le hjk
  have hz : z < B^p := by omega
  rw [Nat.add_div hpow, Nat.div_eq_of_lt hz, Nat.add_zero]
  split <;> omega

theorem bounded_span (B : Nat) (H : Nat → Bool) (hb : 2 ≤ B)
    (h0 : H 0 = false) (hLast : H (B-1) = false) (p d j k : Nat)
    (hjk : j ≤ k) (hs : k-j < B^p) :
    countHigh B H (p+d) j ≤ countHigh B H (p+d) k + (p+1) ∧
    countHigh B H (p+d) k ≤ countHigh B H (p+d) j + (p+1) := by
  have hj := count_le B H p j
  have hk := count_le B H p k
  rw [digit_decompose, digit_decompose]
  rcases quotient_span B p j k (by omega) hjk hs with he | he
  · rw [he]
    omega
  · rw [he]
    have hc := carry B H hb h0 hLast d (j / B^p)
    omega

theorem moment_identity (Q p : Rat) :
    (1-p+p*Q^2) - (1-p+p*Q)^2 = p*(1-p)*(Q-1)^2 := by grind

theorem floor_half (h x : Rat) (hx : 2 ≤ x) (hh : x-1 ≤ h) : x/2 ≤ h := by grind

theorem q_gap (Q : Rat) (hQ : 7/6 ≤ Q) : Q/7 ≤ Q-1 := by grind

theorem gap_closure (N D Q : Rat) (hN : Q/49 ≤ N) (hD : D ≤ 8*Q) : D/392 ≤ N := by grind

theorem denom_le (Q p : Rat) (hQ : 1 ≤ Q) (hp : p*(Q+1) ≤ 1) :
    1-p+p*Q^2 ≤ Q := by
  have ha : 0 ≤ Q-1 := by grind
  have hb : 0 ≤ 1-p*(Q+1) := by grind
  have hc := Rat.mul_nonneg ha hb
  grind

theorem numer_le (Q p : Rat) (hp : p*(Q+1) ≤ 1) (hp0 : 0 ≤ p) :
    1-p+p*Q ≤ 2 := by
  have h := Rat.mul_nonneg hp0 (show (0:Rat) ≤ 2 by grind)
  grind

theorem denom_ge (Q p : Rat) (hQ : 1 ≤ Q) (hp : 1 ≤ 2*p*(Q+1)) (hP : 0 ≤ p) (hP' : p ≤ 1) :
    Q/4 ≤ 1-p+p*Q^2 := by
  have h1 : Q+1 ≤ 2*Q := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 (show 0 ≤ 2*p by grind)
  have h3 : 1 ≤ 4*p*Q := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 (show 0 ≤ Q by grind)
  grind

theorem constants : (7/6 : Rat)^4 < 2 ∧ (66 : Rat)*392 ≤ 26000 ∧
    (384 : Nat)^3 ≤ 10000^2 := by grind

#print axioms count_le
#print axioms carry
#print axioms digit_decompose
#print axioms quotient_span
#print axioms bounded_span
#print axioms moment_identity
#print axioms floor_half
#print axioms q_gap
#print axioms gap_closure
#print axioms denom_le
#print axioms numer_le
#print axioms denom_ge
#print axioms constants
end RareDigit71
