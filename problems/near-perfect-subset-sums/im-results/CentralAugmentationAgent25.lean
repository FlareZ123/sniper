import Std

namespace CentralAugmentationAgent25

/-- Number of binary one-digits. -/
def ones (n : Nat) : Nat :=
  if h : n = 0 then 0 else ones (n / 2) + n % 2
termination_by n
decreasing_by exact Nat.div_lt_self (Nat.pos_of_ne_zero h) (by decide)

@[simp] theorem ones_zero : ones 0 = 0 := by rw [ones]; simp

theorem ones_step {n : Nat} (h : n ≠ 0) : ones n = ones (n / 2) + n % 2 := by
  rw [ones]; simp [h]

theorem pow_ones_le_succ (n : Nat) : 2 ^ ones n ≤ n + 1 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n = 0
    · subst n; simp
    · have hlt : n / 2 < n := Nat.div_lt_self (Nat.pos_of_ne_zero h) (by decide)
      have hn := ih (n / 2) hlt
      rw [ones_step h, Nat.pow_add]
      rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
      · rw [h0]; simp only [Nat.pow_zero, Nat.mul_one]; omega
      · rw [h1]; simp only [Nat.pow_one]; omega

theorem ones_add_pow {L s : Nat} (hs : s < 2 ^ L) :
    ones (2 ^ L + s) = 1 + ones s := by
  induction L generalizing s with
  | zero =>
    have : s = 0 := by simpa using hs
    subst s
    simp only [Nat.pow_zero, Nat.add_zero, ones_zero]
    rw [ones_step (by decide : (1 : Nat) ≠ 0)]
    simp
  | succ L ih =>
    have hp : 2 ^ L > 0 := Nat.two_pow_pos L
    rw [Nat.pow_succ] at hs ⊢
    have hdiv : s / 2 < 2 ^ L := by omega
    have hne : 2 ^ L * 2 + s ≠ 0 := by omega
    rw [ones_step hne]
    have hq : (2 ^ L * 2 + s) / 2 = 2 ^ L + s / 2 := by omega
    have hr : (2 ^ L * 2 + s) % 2 = s % 2 := by omega
    rw [hq, hr, ih hdiv]
    by_cases hz : s = 0
    · subst s; simp
    · rw [ones_step hz]; omega

/-- Arithmetic conclusion from the group-ring and carry bounds at central size.
    The group-ring premise and Lucas/Kummer correspondence are proved on paper. -/
theorem central_shape_from_bound {L s : Nat} (hs : s < 2 ^ L)
    (h : 2 * s + 1 ≤ 2 ^ ones (2 ^ L + s) - 1) :
    ∃ j : Nat, j ≤ L ∧ 2 ^ L + s = 2 ^ L + 2 ^ j - 1 := by
  have hpop := pow_ones_le_succ s
  rw [ones_add_pow hs, Nat.add_comm 1 (ones s), Nat.pow_succ] at h
  have heq : s + 1 = 2 ^ ones s := by omega
  refine ⟨ones s, ?_, ?_⟩
  · apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    omega
  · omega

/-- The largest nonnegative integer at most `2^L+s` with no shared one-bit. -/
theorem central_disjoint_max {L s : Nat} (hs : s < 2 ^ L) :
    let r := 2 ^ L + s
    let c := 2 ^ L - (s + 1)
    c ≤ r ∧ c &&& r = 0 ∧ ∀ u, u ≤ r → u &&& r = 0 → u ≤ c := by
  dsimp
  have hrhi : 2 ^ L + s < 2 ^ (L + 1) := by rw [Nat.pow_succ]; omega
  refine ⟨by omega, ?_, ?_⟩
  · apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and, Nat.testBit_two_pow_sub_succ hs]
    by_cases hi : i < L
    · rw [Nat.testBit_two_pow_add_gt hi]
      simp [hi]
    · simp [hi]
  · intro u hu hdisj
    have hulow : u < 2 ^ L := by
      by_cases hn : u < 2 ^ L
      · exact hn
      · exfalso
        have hur := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt (by omega : 2 ^ L ≤ u) (by omega : u < 2 ^ (L + 1))
        have hrr := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt (Nat.le_add_right (2 ^ L) s) hrhi
        have hb := congrArg (fun z : Nat => z.testBit L) hdisj
        simp [Nat.testBit_and, hur, hrr] at hb
    apply Nat.le_of_testBit
    intro i hui
    have hi : i < L := by
      by_cases hn : i < L
      · exact hn
      · exfalso
        have hp : 2 ^ L ≤ 2 ^ i := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
        have hf := Nat.testBit_lt_two_pow (by omega : u < 2 ^ i)
        simp [hf] at hui
    have hb := congrArg (fun z : Nat => z.testBit i) hdisj
    simp [Nat.testBit_and, hui, Nat.testBit_two_pow_add_gt hi] at hb
    simp [Nat.testBit_two_pow_sub_succ hs, hi, hb]

/-- The binary conclusion, given the carry-free and augmentation hypotheses. -/
theorem central_shape_from_carry_test {r u : Nat} (hr : r ≠ 0)
    (hu : u ≤ r) (hdisj : u &&& r = 0) (hbound : r - u ≤ 2 ^ ones r - 1) :
    ∃ L j : Nat, j ≤ L ∧ r = 2 ^ L + 2 ^ j - 1 := by
  let L := r.log2
  let s := r - 2 ^ L
  have hL : 2 ^ L ≤ r := Nat.log2_self_le hr
  have hhi : r < 2 ^ (L + 1) := Nat.lt_log2_self
  have heq : r = 2 ^ L + s := by dsimp [s]; omega
  have hs : s < 2 ^ L := by rw [Nat.pow_succ] at hhi; omega
  have hmax := (central_disjoint_max hs).2.2 u (heq ▸ hu) (heq ▸ hdisj)
  have hb : 2 * s + 1 ≤ 2 ^ ones (2 ^ L + s) - 1 := by
    rw [← heq]
    omega
  obtain ⟨j, hj, hjr⟩ := central_shape_from_bound hs hb
  exact ⟨L, j, hj, heq.trans hjr⟩

#print axioms central_disjoint_max
#print axioms central_shape_from_carry_test
#print axioms pow_ones_le_succ
#print axioms ones_add_pow
#print axioms central_shape_from_bound

end CentralAugmentationAgent25
