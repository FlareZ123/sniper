import Std

/-!
Exact algebraic core for the binary rank-r, excess-two character polynomial.
The analytic positivity argument and finite-field kernel argument are in the
companion manuscript; this file checks the exchange factorization and the
three balanced weight profiles without a large algebra library.
-/
namespace BinaryRankPlusTwo83

theorem int_pow_antitone (x : Int) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    ∀ p q : Nat, p ≤ q → x^q ≤ x^p := by
  intro p q hpq
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hpq
  have hmain : ∀ k : Nat, x^(p+k) ≤ x^p := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have hpow : 0 ≤ x^(p+k) := Int.pow_nonneg hx0
      have hmul : x^(p+k) * x ≤ x^(p+k) * 1 :=
        Int.mul_le_mul_of_nonneg_left hx1 hpow
      calc
        x^(p + (k+1)) = x^(p+k) * x := by rw [Nat.add_succ, Int.pow_succ]
        _ ≤ x^(p+k) * 1 := hmul
        _ = x^(p+k) := by simp
        _ ≤ x^p := ih
  exact hmain k

theorem exchange_factorization (x : Int) (p q : Nat) (hq : 1 ≤ q) :
    x^p + x^q - x^(p+1) - x^(q-1) =
      (1-x) * (x^p-x^(q-1)) := by
  have hq' : q = Nat.succ (q-1) := by omega
  rw [hq', Int.pow_succ, Nat.add_one, Int.pow_succ]
  have hs : Nat.succ (q-1) - 1 = q-1 := by omega
  rw [hs]
  rw [Int.sub_mul, Int.mul_sub]
  simp only [Int.one_mul, Int.mul_sub]
  rw [Int.mul_comm (x ^ p) x, Int.mul_comm (x ^ (q-1)) x]
  omega

theorem exchange_nonnegative (x : Int) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (p q : Nat) (h : p+1 ≤ q-1) :
    x^p + x^q ≥ x^(p+1) + x^(q-1) := by
  have hpow : x^(q-1) ≤ x^p :=
    int_pow_antitone x hx0 hx1 p (q-1) (by omega)
  have hfactor : 0 ≤ (1-x)*(x^p-x^(q-1)) :=
    Int.mul_nonneg (Int.sub_nonneg.mpr hx1) (Int.sub_nonneg.mpr hpow)
  have hq : 1 ≤ q := by omega
  have hid := exchange_factorization x p q hq
  rw [← hid] at hfactor
  omega

theorem signed_coset_weight_identity (positiveHits negativeMass negativeHits : Nat)
    (h : negativeHits ≤ negativeMass) :
    (Int.ofNat positiveHits + Int.ofNat (negativeMass-negativeHits)) =
      (Int.ofNat positiveHits - Int.ofNat negativeHits) + Int.ofNat negativeMass := by
  have hsub : Int.ofNat (negativeMass-negativeHits) =
      Int.ofNat negativeMass - Int.ofNat negativeHits := Int.ofNat_sub h
  rw [hsub]
  omega

theorem balanced_weights_mod_zero (m : Nat) :
    (m+m)+(m+m)+(m+m) = 6*m := by omega

theorem balanced_weights_mod_one (m : Nat) :
    (m+m+1)+(m+m+1)+(m+m) = 6*m+2 := by omega

theorem balanced_weights_mod_two (m : Nat) :
    (m+m+2)+(m+m+1)+(m+m+1) = 6*m+4 := by omega

theorem balanced_minimum_weight_mod_zero (m : Nat) (hm : 2 ≤ m) :
    3 ≤ 2*m := by omega

theorem balanced_minimum_weight_mod_one (m : Nat) (hm : 2 ≤ m) :
    3 ≤ 2*m := by omega

theorem balanced_minimum_weight_mod_two (m : Nat) (hm : 1 ≤ m) :
    3 ≤ 2*m+1 := by omega

end BinaryRankPlusTwo83

#print axioms BinaryRankPlusTwo83.int_pow_antitone
#print axioms BinaryRankPlusTwo83.exchange_factorization
#print axioms BinaryRankPlusTwo83.exchange_nonnegative
#print axioms BinaryRankPlusTwo83.signed_coset_weight_identity
#print axioms BinaryRankPlusTwo83.balanced_weights_mod_zero
#print axioms BinaryRankPlusTwo83.balanced_weights_mod_one
#print axioms BinaryRankPlusTwo83.balanced_weights_mod_two
#print axioms BinaryRankPlusTwo83.balanced_minimum_weight_mod_zero
#print axioms BinaryRankPlusTwo83.balanced_minimum_weight_mod_one
#print axioms BinaryRankPlusTwo83.balanced_minimum_weight_mod_two
