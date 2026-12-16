/-
Arithmetic core for the Agent 22 strictness argument in
im-results/one-fraction-directed-matrix-agent7.md, Section 6.

This file kernel-checks the divisibility dichotomy and the positive-product
coefficient contradiction. It does NOT formalize the Galois-conjugate
factorization or the polynomial-support count.
-/
import Std

theorem both_divisors_force_equal (r q d : Nat)
    (hd : d = r + q) (hrd : r ∣ d) (hqd : q ∣ d) : d = 2 * r := by
  have hrq : r ∣ q := by
    rw [hd] at hrd
    exact (Nat.dvd_add_iff_right (Nat.dvd_refl r)).mpr hrd
  have hqr : q ∣ r := by
    rw [hd] at hqd
    exact (Nat.dvd_add_iff_left (Nat.dvd_refl q)).mpr hqd
  have heq : r = q := Nat.dvd_antisymm hrq hqr
  omega

theorem positive_product_exceeds_one (a b : Rat)
    (ha : 0 < a) (hb : 0 < b) : 1 < 1 + a * b := by
  have hp : 0 < a * b := Rat.mul_pos ha hb
  simpa [Rat.add_zero] using
    (Rat.add_lt_add_left (a := 0) (b := a * b) (c := 1)).2 hp

theorem binary_coefficient_conflict (a b c : Rat)
    (ha : 0 < a) (hb : 0 < b) (hc : c ≤ 1)
    (h : 1 + a * b ≤ c) : False := by
  have hp : 1 < 1 + a * b := positive_product_exceeds_one a b ha hb
  have hle : 1 + a * b ≤ 1 := Rat.le_trans h hc
  exact (Rat.not_lt.mpr hle) hp

theorem conjugate_count_exceeds_one (D : Nat) (hD : 3 ≤ D) : 1 < D - 1 := by
  omega
