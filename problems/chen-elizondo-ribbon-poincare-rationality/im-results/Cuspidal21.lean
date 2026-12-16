import Std

namespace Cuspidal21

-- The integer coordinate change from marked divisors, and the cubic jump equation.
def AJ (a : Int) : Int × Int := (a, 2 * a ^ 3)

def axis1 : Int × Int := (8 * (AJ 1).1 - (AJ 2).1, 8 * (AJ 1).2 - (AJ 2).2)
def axis2 : Int × Int := ((AJ 2).1 - 2 * (AJ 1).1, (AJ 2).2 - 2 * (AJ 1).2)

theorem axes_exact : axis1 = (6, 0) ∧ axis2 = (0, 12) := by decide

theorem cubic_jump (m n : Int) :
    n * axis2.2 + m * axis1.2 = 2 * (m * axis1.1 + n * axis2.1)^3 ↔ n = 36 * m^3 := by
  have h : (m * 6)^3 = 216 * m^3 := by
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
    calc
      m * 6 * (m * 6) * (m * 6) = (6 * 6 * 6) * (m * m * m) := by ac_rfl
      _ = 216 * (m * m * m) := by rfl
  simp only [show axis1 = (6,0) from axes_exact.1, show axis2 = (0,12) from axes_exact.2,
    Int.mul_zero, Int.add_zero, h]
  rw [← Int.mul_assoc]
  omega

-- One-variable specialization s=t of the bivariate jump series.
def expo (m : Nat) : Nat := m + 36 * m^3

theorem pow3_mono {a b : Nat} (h : a ≤ b) : a^3 ≤ b^3 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  exact Nat.mul_le_mul (Nat.mul_le_mul h h) h

theorem expo_strict {a b : Nat} (h : a < b) : expo a < expo b := by
  have h3 := pow3_mono (Nat.le_of_lt h)
  have h36 := Nat.mul_le_mul_left 36 h3
  unfold expo
  omega

theorem expo_gap (m : Nat) : expo m + 36 * (m+1)^2 < expo (m+1) := by
  have h : m^3 ≤ m * (m+1)^2 := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    have hm : m ≤ m+1 := by omega
    have hh := Nat.mul_le_mul_left m (Nat.mul_le_mul hm hm)
    simpa only [Nat.mul_assoc] using hh
  have h2 : (m+1)^3 = m*(m+1)^2 + (m+1)^2 := by
    calc
      (m+1)^3 = (m+1) * (m+1)^2 := by simp [Nat.pow_succ, Nat.mul_comm]
      _ = _ := by simp [Nat.add_mul]
  rw [expo, expo, h2, Nat.mul_add]
  omega

-- The support as an explicit proposition; no analytic/formal-series library is assumed.
def jump (n : Nat) : Prop := ∃ m : Nat, n = expo m

theorem jump_at (m : Nat) : jump (expo m) := ⟨m, rfl⟩

theorem no_jump_between {m n : Nat} (h1 : expo m < n) (h2 : n < expo (m+1)) : ¬ jump n := by
  rintro ⟨j, rfl⟩
  have hj : m < j := by
    by_cases hn : m < j
    · exact hn
    · have hl : j ≤ m := by omega
      rcases Nat.eq_or_lt_of_le hl with he | ht
      · subst j; omega
      · have h := expo_strict ht; omega
  have hj2 : m+1 ≤ j := by omega
  rcases Nat.eq_or_lt_of_le hj2 with he | ht
  · rw [← he] at h2; omega
  · have h := expo_strict ht; omega

-- Literal eventual finite-width recurrence support condition:
-- if the leading recurrence coefficient at k is nonzero and all predecessor
-- coefficients vanish, then the coefficient at k vanishes. Any eventual
-- polynomial-coefficient homogeneous linear recurrence with a nonzero leading
-- polynomial must have this property. The theorem below excludes it directly.
theorem no_eventual_zero_propagation (width threshold : Nat)
    (propagate : ∀ k ≥ threshold, (∀ j, k-width ≤ j → j < k → ¬ jump j) → ¬ jump k) : False := by
  let m := width + threshold
  have hlarge : threshold ≤ expo (m+1) := by
    unfold expo m; omega
  have hsq : m+1 ≤ (m+1)^2 := by
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    calc
      m+1 = (m+1)*1 := by simp
      _ ≤ (m+1)*(m+1) := Nat.mul_le_mul_left _ (by omega)
  have hgap := expo_gap m
  have h36 : (m+1)^2 ≤ 36*(m+1)^2 := by
    calc
      (m+1)^2 = 1*(m+1)^2 := by simp
      _ ≤ 36*(m+1)^2 := Nat.mul_le_mul_right _ (by decide)
  have hwidth : width ≤ m+1 := by unfold m; omega
  apply propagate (expo (m+1)) hlarge _ (jump_at (m+1))
  intro j hj hj2
  apply no_jump_between (m := m) (n := j) _ hj2
  omega

#print axioms axes_exact
#print axioms cubic_jump
#print axioms expo_strict
#print axioms expo_gap
#print axioms no_jump_between
#print axioms no_eventual_zero_propagation

end Cuspidal21
