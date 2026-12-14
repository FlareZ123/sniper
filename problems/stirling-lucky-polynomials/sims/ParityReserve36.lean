import Init

namespace ParityReserve36

/-- Internal capacity after removing the terminal carry, halved upward. -/
def halfCap (t r0 r1 e : Nat) : Nat := (2*t + r0 + r1 - e + 1) / 2

/-- Difference between the two inherited-singleton parity classes. -/
def gap (r0 r1 : Nat) : Nat := max r0 r1 - min r0 r1

def fact : Nat -> Nat
| 0 => 1
| n+1 => (n+1) * fact n

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => simp [fact]; omega

theorem fact_mono_step (n : Nat) : fact n <= fact (n+1) := by
  rw [fact]
  have h : 1 <= n+1 := by omega
  have hm := Nat.mul_le_mul_right (fact n) h
  simpa using hm

theorem fact_mono (a b : Nat) (hab : a <= b) : fact a <= fact b := by
  induction b with
  | zero => simp at hab; simp [hab]
  | succ b ih =>
    by_cases h : a <= b
    · exact Nat.le_trans (ih h) (fact_mono_step b)
    · have : a = b+1 := by omega
      simp [this]

/-- If a <= h+k, at most k factors are missing from a!/h!; each is <= max(1,a). -/
theorem fact_le_pow_mul_fact (a h k : Nat) (hh : a <= h+k) :
    fact a <= (max 1 a)^k * fact h := by
  by_cases ha : a = 0
  · subst a
    have hp := fact_pos h
    have hp1 : 1 <= fact h := by omega
    simpa [fact] using hp1
  · have ha1 : 1 <= a := by omega
    induction k generalizing h with
    | zero =>
      have hle : a <= h := by omega
      have hm := fact_mono a h hle
      simpa using hm
    | succ k ih =>
      by_cases hle : a <= h
      · have hm := fact_mono a h hle
        have hone : 1 <= (max 1 a)^(k+1) := Nat.one_le_pow _ _ (by omega)
        have hmul := Nat.mul_le_mul_right (fact h) hone
        exact Nat.le_trans hm (by simpa using hmul)
      · have hlt : h < a := by omega
        have hih := ih (h+1) (by omega)
        have hfact : fact (h+1) = (h+1)*fact h := by simp [fact]
        have hbase : h+1 <= max 1 a := by omega
        have hmul := Nat.mul_le_mul_left ((max 1 a)^k) (Nat.mul_le_mul_right (fact h) hbase)
        rw [hfact] at hih
        have hpow : (max 1 a)^k * (max 1 a * fact h) = (max 1 a)^(k+1)*fact h := by
          rw [Nat.pow_succ]
          ac_rfl
        exact Nat.le_trans hih (Nat.le_trans hmul (Nat.le_of_eq hpow))

/-- The capacity pays the parity gap, leaving only floor((e-gap)/2) factors. -/
theorem halfCap_ge_min_gap (t r0 r1 e : Nat) :
    t + min r0 r1 <= halfCap t r0 r1 e + (e - gap r0 r1) / 2 := by
  by_cases h : r0 <= r1
  · simp [halfCap, gap, Nat.min_eq_left h, Nat.max_eq_right h]
    omega
  · have h' : r1 <= r0 := by omega
    simp [halfCap, gap, Nat.min_eq_right h', Nat.max_eq_left h']
    omega

/-- A17's automatic terminal-carry condition in parity-gap form. -/
theorem imbalance_automatic (t r0 r1 e : Nat)
    (he : e <= gap r0 r1 + 1) :
    t + min r0 r1 <= halfCap t r0 r1 e := by
  have h := halfCap_ge_min_gap t r0 r1 e
  have hk : (e - gap r0 r1) / 2 = 0 := by omega
  omega

theorem imbalance_condition_equiv (r0 r1 e : Nat) :
    (r0 + e <= r1 + 1 \/ r1 + e <= r0 + 1) <-> e <= gap r0 r1 + 1 := by
  by_cases h : r0 <= r1
  · simp [gap, Nat.min_eq_left h, Nat.max_eq_right h]
    omega
  · have h' : r1 <= r0 := by omega
    simp [gap, Nat.min_eq_right h', Nat.max_eq_left h']
    omega

/-- The imbalance-aware sufficient factorial reserve. -/
theorem imbalance_factorial_reserve (t r0 r1 e : Nat)
    (hm : fact (min r0 r1) >= (max 1 (t + min r0 r1)) ^ ((e - gap r0 r1) / 2)) :
    fact (t + min r0 r1) <= fact (min r0 r1) * fact (halfCap t r0 r1 e) := by
  have hbudget := halfCap_ge_min_gap t r0 r1 e
  have hpow := fact_le_pow_mul_fact (t + min r0 r1) (halfCap t r0 r1 e) ((e - gap r0 r1) / 2) hbudget
  have hmul := Nat.mul_le_mul_right (fact (halfCap t r0 r1 e)) hm
  exact Nat.le_trans hpow (by simpa [Nat.mul_comm] using hmul)

#print axioms imbalance_automatic
#print axioms imbalance_condition_equiv
#print axioms imbalance_factorial_reserve

end ParityReserve36
