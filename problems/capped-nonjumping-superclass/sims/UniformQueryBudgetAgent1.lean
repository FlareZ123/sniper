import Std

namespace UniformQueryBudgetAgent1

/-- Dyadic weights in the log of the terminal sample mean. -/
def mass : Nat → Nat
  | 0 => 0
  | d+1 => mass d + 2^d

/-- Weighted backward distance from the final stage. -/
def delay : Nat → Nat
  | 0 => 0
  | d+1 => delay d + mass d

theorem mass_closed (d : Nat) : mass d + 1 = 2^d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    simp only [mass, Nat.pow_succ]
    omega

theorem delay_closed (d : Nat) : delay d + d + 1 = 2^d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    simp only [delay, Nat.pow_succ]
    have hm := mass_closed d
    omega

theorem delay_le_mass (d : Nat) : delay d ≤ mass d := by
  have hm := mass_closed d
  have hd := delay_closed d
  omega

/-- For log stage costs a-(d-j)b, weighted terminal log numerator.
    Weight of the final stage is 2^(d-1). -/
def weightedLogs : Nat → Int → Int → Int
  | 0, _, _ => 0
  | d+1, a, b => weightedLogs d (a-b) b + (2^(d : Nat) : Int)*a

theorem weighted_logs (d : Nat) (a b : Int) :
    weightedLogs d a b = (mass d : Int)*a - (delay d : Int)*b := by
  induction d generalizing a with
  | zero => simp [weightedLogs, mass, delay]
  | succ d ih =>
    rw [weightedLogs, ih]
    simp only [mass, delay, Int.natCast_add, Int.natCast_pow, Int.mul_sub, Int.add_mul]
    have htwo : ((2 : Nat) : Int) = 2 := rfl
    rw [htwo]
    omega

/-- Clipping log means below zero does not increase a nonclipped transition cost. -/
theorem clipped_transition (s t x : Int) (h : 2*t = s+x) (ht : 0 ≤ t) :
    2*max 0 t - max 0 s ≤ x := by
  omega

/-- A nonnegative log mean not exceeding the previous log stage-cost
    stays nondecreasing when stage costs increase. -/
theorem increasing_after_clip (s x y t : Int)
    (_hs : 0 ≤ s) (hx : s ≤ x) (hxy : x ≤ y) (ht : 2*t = s+y) :
    s ≤ t ∧ t ≤ y := by omega

theorem k_plus_one_le_two_pow (k : Nat) : k+1 ≤ 2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    simp only [Nat.pow_succ]
    omega

/-- (k+1)^(1/(2^k-1)) <= 2 after positive-power comparison. -/
theorem uniform_power_two (k : Nat) : k+1 ≤ 2^(2^k-1) := by
  have hk := k_plus_one_le_two_pow k
  have hl : k ≤ 2^k-1 := by omega
  exact Nat.le_trans hk (Nat.pow_le_pow_right (by decide) hl)

theorem k_plus_two_le_three_pow (k : Nat) (hk : 1 ≤ k) :
    k+2 ≤ 3^k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=0
    · simp [h]
    · have hp := ih (by omega)
      simp only [Nat.pow_succ]
      omega

/-- (k+2)^(1/(2^k-1)) <= 3. -/
theorem uniform_power_three (k : Nat) (hk : 1 ≤ k) :
    k+2 ≤ 3^(2^k-1) := by
  have h := k_plus_one_le_two_pow k
  have hl : k ≤ 2^k-1 := by omega
  exact Nat.le_trans (k_plus_two_le_three_pow k hk)
    (Nat.pow_le_pow_right (by decide) hl)

/-- Exact repeated-heavy slack: scale by 4k, regularity loses k,
    light mass costs at most k, and 2k remains. -/
theorem regular_slack (k : Nat) :
    4*k*(k+1) = (4*k+1)*k + k + 2*k := by
  simp only [Nat.mul_add, Nat.add_mul]
  omega

#print axioms mass_closed
#print axioms delay_closed
#print axioms delay_le_mass
#print axioms weighted_logs
#print axioms clipped_transition
#print axioms increasing_after_clip
#print axioms uniform_power_two
#print axioms uniform_power_three
#print axioms regular_slack

end UniformQueryBudgetAgent1
