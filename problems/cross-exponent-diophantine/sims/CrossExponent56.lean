import Std

/-!
Exact reduction of the cross-exponent equation on positive natural integers.
The sole external number-theoretic input is ZsigmondyLarge (the n>=3
case of Bang-Zsigmondy, with the primitive divisor's size consequence).
It is an explicit hypothesis, not a local axiom or an admitted proof.
-/

namespace CrossExponent56

-- The elementary prime-divisor property, satisfied by every prime in N.
def PrimeLike (p : Nat) : Prop :=
  1 < p ∧ ∀ x y : Nat, p ∣ x * y → p ∣ x ∨ p ∣ y

-- Follows from Bang-Zsigmondy: a primitive prime has order n mod p,
-- so n divides p-1. The n=2 exceptions are excluded by 3<=n.
def ZsigmondyLarge : Prop :=
  ∀ u v n : Nat, 0 < v → v < u → Nat.Coprime u v → 3 ≤ n →
    ¬ (u = 2 ∧ v = 1 ∧ n = 6) →
    ∃ p : Nat, PrimeLike p ∧ n < p ∧ p ∣ u ^ n - v ^ n

 theorem prime_dvd_base {p c m : Nat} (hp : PrimeLike p)
    (h : p ∣ c ^ m) : p ∣ c := by
  induction m with
  | zero =>
    have he : p = 1 := Nat.dvd_one.mp (by simpa using h)
    have hp1 := hp.1
    omega
  | succ m ih =>
    rw [Nat.pow_succ] at h
    rcases hp.2 (c ^ m) c h with h | h
    · exact ih h
    · exact h

-- Normalize an arbitrary non-coprime pair before using Zsigmondy.
 theorem large_prime_difference (z : ZsigmondyLarge)
    {A B C n m : Nat} (hB : 0 < B) (hAB : B < A)
    (hC : 0 < C) (hn : 3 ≤ n)
    (hne : ¬ (n = 6 ∧ A = 2 * B))
    (he : A ^ n - B ^ n = C ^ m) : n < C := by
  let g := Nat.gcd A B
  let u := A / g
  let v := B / g
  have hA : 0 < A := by omega
  have hg : 0 < g := Nat.gcd_pos_of_pos_left B hA
  have hu : g * u = A := Nat.mul_div_cancel' (Nat.gcd_dvd_left A B)
  have hv : g * v = B := Nat.mul_div_cancel' (Nat.gcd_dvd_right A B)
  have hvpos : 0 < v := Nat.div_gcd_pos_of_pos_right A hB
  have hvu : v < u := (Nat.mul_lt_mul_left hg).mp (by rwa [hu, hv])
  have hcop : Nat.Coprime u v := Nat.gcd_div_gcd_div_gcd_of_pos_left hA
  have hex : ¬ (u = 2 ∧ v = 1 ∧ n = 6) := by
    rintro ⟨hu2, hv1, hn6⟩
    apply hne
    refine ⟨hn6, ?_⟩
    rw [← hu, ← hv, hu2, hv1]
    omega
  obtain ⟨p, hp, hnp, hpd⟩ := z u v n hvpos hvu hcop hn hex
  have hfactor : g ^ n * (u ^ n - v ^ n) = C ^ m := by
    rw [Nat.mul_sub_left_distrib, ← Nat.mul_pow, ← Nat.mul_pow, hu, hv, he]
  have hpCpow : p ∣ C ^ m := by
    rw [← hfactor]
    exact Nat.dvd_trans hpd (Nat.dvd_mul_left _ _)
  exact Nat.lt_of_lt_of_le hnp (Nat.le_of_dvd hC (prime_dvd_base hp hpCpow))

-- Two distinct positive n-th powers cannot differ by one for n>=2.
 theorem no_consecutive_powers {X Y n : Nat} (hy : 0 < Y) (hn : 2 ≤ n)
    (he : X ^ n = Y ^ n + 1) : False := by
  have hXY : Y < X := (Nat.pow_lt_pow_iff_left (by omega : n ≠ 0)).mp (by omega)
  have hx2 : 2 ≤ X := by omega
  by_cases hy1 : Y = 1
  · subst Y
    have hl : 4 ≤ X ^ n :=
      Nat.le_trans (Nat.pow_le_pow_left hx2 2) (Nat.pow_le_pow_of_le (by omega) hn)
    simp at he
    omega
  · have hy2 : 2 ≤ Y := by omega
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have hk : 1 ≤ k := by omega
    have hpow : Y ≤ Y ^ k := Nat.le_pow (by omega)
    have hmul : Y ^ k * (Y + 1) ≤ X ^ k * X :=
      Nat.mul_le_mul (Nat.pow_le_pow_left (by omega) _) (by omega)
    simp only [Nat.pow_succ] at he
    simp only [Nat.mul_add, Nat.mul_one] at hmul
    omega

-- Exact exclusion of 1 in any of the three slots, independent of Zsigmondy.
 theorem positive_solution_gt_one {a b c : Nat} (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (he : a ^ (a*b) + b ^ (b*c) = c ^ (a*c)) :
    2 ≤ a ∧ 2 ≤ b ∧ 2 ≤ c := by
  have hpa : 0 < a ^ (a*b) := Nat.pow_pos ha
  have hpb : 0 < b ^ (b*c) := Nat.pow_pos hb
  have hc2 : 2 ≤ c := by
    by_cases h : 2 ≤ c
    · exact h
    exfalso
    have hc1 : c = 1 := by omega
    subst c
    simp only [Nat.one_pow, Nat.mul_one] at he hpb
    omega
  have ha2 : 2 ≤ a := by
    by_cases h : 2 ≤ a
    · exact h
    exfalso
    have ha1 : a = 1 := by omega
    subst a
    simp only [Nat.one_pow, Nat.one_mul, Nat.pow_mul] at he
    exact no_consecutive_powers (Nat.pow_pos hb) hc2 (by omega : c ^ c = (b ^ b) ^ c + 1)
  have hb2 : 2 ≤ b := by
    by_cases h : 2 ≤ b
    · exact h
    exfalso
    have hb1 : b = 1 := by omega
    subst b
    simp only [Nat.one_pow, Nat.mul_one] at he
    rw [Nat.pow_mul'] at he
    exact no_consecutive_powers ha ha2 he.symm
  exact ⟨ha2,hb2,hc2⟩

-- Growth alone gives b<c.
 theorem middle_lt_right {a b c : Nat} (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hc : 2 ≤ c) (he : a ^ (a*b) + b ^ (b*c) = c ^ (a*c)) : b < c := by
  have hpa : 0 < a ^ (a*b) := Nat.pow_pos (by omega)
  have hpb : 0 < b ^ (b*c) := Nat.pow_pos (by omega)
  have h1 : a ^ b < c ^ c := by
    apply (Nat.pow_lt_pow_iff_left (by omega : a ≠ 0)).mp
    rw [← Nat.pow_mul', ← Nat.pow_mul']
    omega
  have h2 : b ^ b < c ^ a := by
    apply (Nat.pow_lt_pow_iff_left (by omega : c ≠ 0)).mp
    rw [← Nat.pow_mul, ← Nat.pow_mul]
    omega
  by_cases h : b < c
  · exact h
  have hcb : c ≤ b := by omega
  by_cases hca : c ≤ a
  · have hl : c ^ c ≤ a ^ c := Nat.pow_le_pow_left hca c
    have hr : a ^ c ≤ a ^ b := Nat.pow_le_pow_of_le (by omega) hcb
    omega
  · have hl : c ^ a ≤ b ^ a := Nat.pow_le_pow_left hcb a
    have hr : b ^ a ≤ b ^ b := Nat.pow_le_pow_of_le (by omega) (by omega)
    omega

-- The normalized exceptional ratio for exponent c=6 is impossible.
 theorem no_exception_right {a b c : Nat} (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hbc : b < c) : ¬ (c = 6 ∧ c ^ a = 2 * b ^ b) := by
  rintro ⟨rfl, he⟩
  have hd : 36 ∣ 6 ^ a := by
    have h : 6 ^ 2 ∣ 6 ^ a := Nat.pow_dvd_pow 6 ha
    exact h
  have he' : 36 ∣ 2 * b ^ b := he ▸ hd
  have hh : b = 2 ∨ b = 3 ∨ b = 4 ∨ b = 5 := by omega
  rcases hh with rfl | rfl | rfl | rfl <;> exact (by decide : ¬ 36 ∣ 2 * _ ^ _) he'

-- The normalized exceptional ratio for exponent a=6 is impossible once a>c.
 theorem no_exception_left {a b c : Nat} (hb : 2 ≤ b) (hbc : b < c)
    (hca : c < a) : ¬ (a = 6 ∧ c ^ c = 2 * a ^ b) := by
  rintro ⟨rfl, he⟩
  have hd : 6 ∣ 6 ^ b := Nat.div_pow_of_pos 6 b (by omega)
  have hh : 6 ∣ 2 * 6 ^ b := Nat.dvd_trans hd (Nat.dvd_mul_left _ _)
  have hcdiv : 6 ∣ c ^ c := he.symm ▸ hh
  have hc : c = 3 ∨ c = 4 ∨ c = 5 := by omega
  rcases hc with rfl | rfl | rfl <;> exact (by decide : ¬ 6 ∣ _ ^ _) hcdiv

-- The literal original equation, no coprimality hypotheses or bounded search.
 theorem cross_exponent_no_positive_solution (z : ZsigmondyLarge)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    a ^ (a*b) + b ^ (b*c) ≠ c ^ (a*c) := by
  intro he
  obtain ⟨ha2,hb2,hc2⟩ := positive_solution_gt_one ha hb hc he
  have hbc : b < c := middle_lt_right ha2 hb2 hc2 he
  have hc3 : 3 ≤ c := by omega
  have hpa : 0 < a ^ (a*b) := Nat.pow_pos ha
  have hpb : 0 < b ^ (b*c) := Nat.pow_pos hb
  have hdiff1 : (c ^ a) ^ c - (b ^ b) ^ c = a ^ (a*b) := by
    rw [← Nat.pow_mul, ← Nat.pow_mul]
    omega
  have hdiff2 : (c ^ c) ^ a - (a ^ b) ^ a = b ^ (b*c) := by
    rw [← Nat.pow_mul', ← Nat.pow_mul']
    omega
  have hcB : b ^ b < c ^ a := by
    apply (Nat.pow_lt_pow_iff_left (by omega : c ≠ 0)).mp
    omega
  have hcA : a ^ b < c ^ c := by
    apply (Nat.pow_lt_pow_iff_left (by omega : a ≠ 0)).mp
    omega
  have hca : c < a := large_prime_difference z (Nat.pow_pos hb) hcB ha hc3
    (no_exception_right ha2 hb2 hbc) hdiff1
  have ha3 : 3 ≤ a := by omega
  have hab : a < b := large_prime_difference z (Nat.pow_pos ha) hcA hb ha3
    (no_exception_left hb2 hbc hca) hdiff2
  omega

#print axioms prime_dvd_base
#print axioms large_prime_difference
#print axioms no_consecutive_powers
#print axioms positive_solution_gt_one
#print axioms middle_lt_right
#print axioms no_exception_right
#print axioms no_exception_left
#print axioms cross_exponent_no_positive_solution

end CrossExponent56
