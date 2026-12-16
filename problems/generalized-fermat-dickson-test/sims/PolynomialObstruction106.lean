import Std

namespace PolynomialObstruction106

theorem pow_two_ge_succ (n : Nat) : n + 1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

theorem pow_two_ge_add_two (n : Nat) (hn : 2 ≤ n) : n + 2 ≤ 2^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 1
    · subst n; decide
    · have h2 : 2 ≤ n := by omega
      have h3 := ih h2
      rw [Nat.pow_succ]
      omega

theorem pow_two_ge_add_three (n : Nat) (hn : 3 ≤ n) : n + 3 ≤ 2^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 2
    · subst n; decide
    · have h2 : 3 ≤ n := by omega
      have h3 := ih h2
      rw [Nat.pow_succ]
      omega

theorem h_gt_base (n v : Nat) (hn : 2 ≤ n) (hv : 1 ≤ v) : n + 1 < 2^n * v := by
  have h := pow_two_ge_add_two n hn
  have hmul := Nat.mul_le_mul_left (2^n) hv
  simp at hmul
  omega

theorem monomial_universal_exact (n v s w : Nat) (hn : 2 ≤ n) (hv : 1 ≤ v)
    (hw : 2^w ∣ v) :
    2^n * v ≤ n + 1 + min s (w + 1) ↔ n = 2 ∧ v = 1 ∧ 1 ≤ s := by
  have hwv : w + 1 ≤ v := Nat.le_trans (pow_two_ge_succ w) (Nat.le_of_dvd hv hw)
  have hmin : min s (w+1) ≤ w+1 := Nat.min_le_right ..
  constructor
  · intro hh
    by_cases hv1 : v = 1
    · subst v
      have hw0 : w = 0 := by omega
      subst w
      simp at hh hmin
      by_cases hn2 : n = 2
      · subst n
        change 4 ≤ 3 + min s 1 at hh
        omega
      · have hn3 : 3 ≤ n := by omega
        have hbig := pow_two_ge_add_three n hn3
        omega
    · have hv2 : 2 ≤ v := by omega
      have hmul := Nat.mul_le_mul_right v (pow_two_ge_add_two n hn)
      have hmul2 := Nat.mul_le_mul_left (n+1) hv2
      rw [show n + 2 = (n + 1) + 1 by omega, Nat.add_mul, Nat.one_mul] at hmul
      omega
  · rintro ⟨rfl, rfl, hs⟩
    have hw0 : w = 0 := by omega
    subst w
    simp [Nat.min_eq_right hs]

theorem square_gap (x : Nat) (hx : 1 ≤ x) :
    x*x < x*x+1 ∧ x*x+1 < (x+1)*(x+1) := by
  constructor
  · omega
  · rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

theorem succ_square_not_square (x y : Nat) (hx : 1 ≤ x) : y*y ≠ x*x+1 := by
  intro h
  by_cases hy : y ≤ x
  · have h1 := Nat.mul_le_mul hy hy
    omega
  · have h1 : x+1 ≤ y := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have h3 := (square_gap x hx).2
    omega

theorem odd_valuation (m z : Int) (hm : m % 2 = 0) : (1 - m*z) % 2 = 1 := by
  rw [Int.sub_emod, Int.mul_emod, hm]
  simp

theorem odd_sum_has_odd (xs : List Nat) (h : ¬ 2 ∣ xs.sum) : ∃ x ∈ xs, ¬ 2 ∣ x := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    by_cases hx : 2 ∣ x
    · have hs : ¬ 2 ∣ xs.sum := by
        intro hh
        exact h (Nat.dvd_add hx hh)
      obtain ⟨y, hy, hy'⟩ := ih hs
      exact ⟨y, List.mem_cons_of_mem x hy, hy'⟩
    · exact ⟨x, by simp, hx⟩

theorem orbit_sum_dvd (D : Nat) (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, D ∣ x.1) : D ∣ (xs.map (fun x => x.1*x.2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hx : D ∣ x.1 := h x (by simp)
    have ht : ∀ y ∈ xs, D ∣ y.1 := fun y hy => h y (List.mem_cons_of_mem x hy)
    exact Nat.dvd_add (Nat.dvd_trans hx (Nat.dvd_mul_right ..)) (ih ht)

theorem local_length_obstruction (D : Nat) (xs : List (Nat × Nat))
    (h : ¬ D ∣ (xs.map (fun x => x.1*x.2)).sum) : ∃ x ∈ xs, ¬ D ∣ x.1 := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    by_cases hx : D ∣ x.1
    · have hs : ¬ D ∣ (xs.map (fun x => x.1*x.2)).sum := by
        intro hh
        apply h
        simp only [List.map_cons, List.sum_cons]
        exact Nat.dvd_add (Nat.dvd_trans hx (Nat.dvd_mul_right ..)) hh
      obtain ⟨y, hy, hy'⟩ := ih hs
      exact ⟨y, List.mem_cons_of_mem x hy, hy'⟩
    · exact ⟨x, by simp, hx⟩

theorem local_depth_bound (a t d : Nat) (h : 2^a ∣ d) (ht : ¬ 2^(t+1) ∣ d) : a ≤ t := by
  by_cases hn : a ≤ t
  · exact hn
  · exact False.elim (ht (Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) h))

theorem sieve_numerator_bound (a t H : Nat) (ha : a ≤ t) (_ht : t ≤ H) :
    2^H - 2^t ≤ 2^H - 2^a := by
  have h := Nat.pow_le_pow_right (n:=2) (by decide) ha
  omega

#print axioms pow_two_ge_succ
#print axioms pow_two_ge_add_two
#print axioms pow_two_ge_add_three
#print axioms h_gt_base
#print axioms monomial_universal_exact
#print axioms square_gap
#print axioms succ_square_not_square
#print axioms odd_valuation
#print axioms odd_sum_has_odd
#print axioms orbit_sum_dvd
#print axioms local_length_obstruction
#print axioms local_depth_bound
#print axioms sieve_numerator_bound
end PolynomialObstruction106
