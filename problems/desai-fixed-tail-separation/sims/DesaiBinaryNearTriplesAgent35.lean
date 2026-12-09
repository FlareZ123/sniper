import Std

namespace Agent35Binary

open Nat

-- A complete high block of one-bits, with any lower block b.
theorem block_disjoint (a j b n : Nat) (hj : j < a)
    (hb : b < 2^j) (hn : n < 2^(j+1)) :
    ((2^a - 2^j + b) &&& n = 0) ↔ n < 2^j ∧ b &&& n = 0 := by
  have ppos : 0 < 2^j := Nat.two_pow_pos j
  have hpow : 2^a = 2^j * 2^(a-j) := by
    rw [← Nat.pow_add]
    congr 1
    omega
  have hbig : 0 < 2^(a-j) := Nat.two_pow_pos _
  have heq : 2^a - 2^j + b = 2^j * (2^(a-j)-1) + b := by
    rw [hpow, Nat.mul_sub_left_distrib]
    simp
  have hd : (2^a - 2^j + b) / 2^j = 2^(a-j)-1 := by
    rw [heq, Nat.mul_add_div ppos, Nat.div_eq_of_lt hb]
    simp
  have hm : (2^a - 2^j + b) % 2^j = b := by
    rw [heq, Nat.mul_add_mod, Nat.mod_eq_of_lt hb]
  have hdivlt : n / 2^j < 2^(a-j) := by
    have ht : n / 2^j < 2 := by
      apply (Nat.div_lt_iff_lt_mul ppos).2
      simpa [Nat.pow_succ, Nat.mul_comm] using hn
    have ht2 : 2 ≤ 2^(a-j) := by
      have hh : 1 ≤ a-j := by omega
      exact Nat.pow_le_pow_right (by decide : 0 < 2) hh
    omega
  have hhigh : ((2^a - 2^j + b) &&& n) / 2^j = n / 2^j := by
    rw [Nat.and_div_two_pow, hd, Nat.and_comm]
    exact Nat.and_two_pow_sub_one_of_lt_two_pow hdivlt
  constructor
  · intro h
    have hzero : n / 2^j = 0 := by rw [←hhigh,h]; simp
    have hlow : n < 2^j := by
      rcases Nat.div_eq_zero_iff.1 hzero with hbad | hlt
      · omega
      · exact hlt
    have hmod := congrArg (· % 2^j) h
    rw [Nat.and_mod_two_pow, hm, Nat.mod_eq_of_lt hlow, Nat.zero_mod] at hmod
    exact ⟨hlow,hmod⟩
  · rintro ⟨hlow, h⟩
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and, Nat.zero_testBit]
    by_cases hi : i < j
    · have hbit := Nat.testBit_mod_two_pow (2^a-2^j+b) j i
      rw [hm] at hbit
      simp [hi] at hbit
      rw [←hbit, ←Nat.testBit_and, h, Nat.zero_testBit]
    · have hnbit : n.testBit i = false := by
        apply Nat.testBit_lt_two_pow
        exact Nat.lt_of_lt_of_le hlow (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega))
      simp [hnbit]

-- The two low-bit cases needed for the near-triple coefficient calculation.
theorem and_one_zero (n : Nat) : (1 &&& n = 0) ↔ n % 2 = 0 := by
  rw [Nat.and_comm]
  have h : 2^1-1=1 := by decide
  rw [← h, Nat.and_two_pow_sub_one_eq_mod]

theorem and_two_zero_even (n : Nat) (hn : n % 2 = 0) :
    (2 &&& n = 0) ↔ n % 4 = 0 := by
  constructor
  · intro h
    have hb := congrArg (fun x : Nat => x.testBit 1) h
    rw [Nat.testBit_and] at hb
    simp [Nat.testBit_eq_decide_div_mod_eq] at hb
    omega
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and, Nat.zero_testBit]
    have hb : (2:Nat).testBit i = decide (1=i) := Nat.testBit_two_pow (n:=1)
    rw [hb]
    by_cases hi : i=1
    · subst i
      simp [Nat.testBit_eq_decide_div_mod_eq]
      omega
    · simp [show 1 ≠ i by omega]

-- A generic high-block coefficient test, independent of concrete sizes.
theorem high_block_parity (a j E : Nat) (ha : 2 ≤ j) (hj : j < a)
    (hE : E % 2 = 0) (hsmall : E + 6 < 2^a) :
    let P := 2^a
    let k := P - 2^j + 2
    (2*k ≤ P+E ∧ k &&& (P+E-2*k) = 0) ↔
    E % 4 = 0 ∧ P+4-2^(j+1) ≤ E ∧ E < P+4-2^j := by
  dsimp
  have hjpow : 4 ≤ 2^j := Nat.pow_le_pow_right (by decide : 0 < 2) ha
  have hppow : 2^j ≤ 2^a := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
  have hpmod : 2^a % 4 = 0 := by
    have h : 2^a = 4*2^(a-2) := by
      rw [show (4:Nat)=2^2 by decide, ←Nat.pow_add]
      congr 1
      omega
    rw [h, Nat.mul_mod_right]
  have hjmod : 2^j % 4 = 0 := by
    have h : 2^j = 4*2^(j-2) := by
      rw [show (4:Nat)=2^2 by decide, ←Nat.pow_add]
      congr 1
      omega
    rw [h, Nat.mul_mod_right]
  rw [Nat.pow_succ]
  let n := 2^a+E-2*(2^a-2^j+2)
  have hn : n < 2^(j+1) := by
    dsimp [n]; rw [Nat.pow_succ]; omega
  have hblk := block_disjoint a j 2 n hj (by omega) hn
  change (2*(2^a-2^j+2) ≤ 2^a+E ∧ (2^a-2^j+2) &&& n = 0) ↔ _
  rw [hblk]
  constructor
  · rintro ⟨hfit,hlt,hand⟩
    have hnmod : n % 2 = 0 := by dsimp [n]; omega
    have hn4 := (and_two_zero_even n hnmod).1 hand
    dsimp [n] at hlt hn4
    omega
  · rintro ⟨h4,hlo,hhi⟩
    have hfit : 2*(2^a-2^j+2) ≤ 2^a+E := by omega
    have hnmod : n % 2 = 0 := by dsimp [n]; omega
    have hn4 : n % 4 = 0 := by dsimp [n]; omega
    exact ⟨hfit, by dsimp [n]; omega, (and_two_zero_even n hnmod).2 hn4⟩

-- The envelope constant used to make the arbitrary-tail gate automatic.
theorem envelope_constant : 4 * (12312 : Nat) < 78125-12312 := by decide

theorem envelope_mass_bound (P E C : Nat)
    (h : 65813*(C+2*E+6) < 49248*(P-1)) : C+E ≤ P-3 := by
  omega

#print axioms block_disjoint
#print axioms and_one_zero
#print axioms and_two_zero_even
#print axioms high_block_parity
#print axioms envelope_constant
#print axioms envelope_mass_bound

end Agent35Binary
