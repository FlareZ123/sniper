import Std

namespace ShiftedBlock92

def primeTrial (n : Nat) : Bool :=
  decide (2 ≤ n) && (List.range (n.sqrt + 1)).all (fun d => decide (d < 2 ∨ n % d ≠ 0))

def Prime (n : Nat) : Prop := 2 ≤ n ∧ ∀ d : Nat, 2 ≤ d → d < n → ¬ d ∣ n

theorem primeTrial_iff (n : Nat) : primeTrial n = true ↔ Prime n := by
  unfold primeTrial Prime
  rw [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true]
  constructor
  · rintro ⟨hn, hall⟩
    refine ⟨hn, ?_⟩
    intro d hd2 hdn hdvd
    obtain ⟨k, hk⟩ := hdvd
    have hk2 : 2 ≤ k := by
      rcases Nat.eq_zero_or_pos k with hzero | hpos
      · subst k; simp at hk; omega
      · by_cases hk1 : k = 1
        · subst k; simp at hk; omega
        · omega
    have hsmall : d ≤ n.sqrt ∨ k ≤ n.sqrt := by
      by_cases h : d ≤ n.sqrt
      · exact Or.inl h
      · right
        by_cases h' : k ≤ n.sqrt
        · exact h'
        · have hs : n.sqrt + 1 ≤ d := by omega
          have ht : n.sqrt + 1 ≤ k := by omega
          have hm := Nat.mul_le_mul hs ht
          have hroot := Nat.lt_succ_sqrt n
          change n < (n.sqrt + 1) * (n.sqrt + 1) at hroot
          omega
    rcases hsmall with hsmall | hsmall
    · have hmem : d ∈ List.range (n.sqrt+1) := List.mem_range.mpr (by omega)
      have h := (decide_eq_true_eq.mp (hall d hmem))
      have hdvd : d ∣ n := ⟨k,hk⟩
      have hmod := Nat.dvd_iff_mod_eq_zero.mp hdvd
      omega
    · have hmem : k ∈ List.range (n.sqrt+1) := List.mem_range.mpr (by omega)
      have h := (decide_eq_true_eq.mp (hall k hmem))
      have hdvd : k ∣ n := ⟨d, by rw [hk,Nat.mul_comm]⟩
      have hmod := Nat.dvd_iff_mod_eq_zero.mp hdvd
      omega
  · rintro ⟨hn,hp⟩
    refine ⟨hn, ?_⟩
    intro d hd
    apply decide_eq_true_eq.mpr
    by_cases hsmall : d < 2
    · exact Or.inl hsmall
    · right
      have hdle := List.mem_range.mp hd
      have hs := Nat.sqrt_le n
      have hdlt : d < n := by
        by_cases h : d < n
        · exact h
        · have h2 : 2 ≤ d := by omega
          have hdl : d ≤ n.sqrt := by omega
          have hd2 : d*d ≤ n := Nat.le_trans (Nat.mul_le_mul hdl hdl) hs
          have hm : d*2 ≤ d*d := Nat.mul_le_mul_left d h2
          omega
      intro hmod
      exact hp d (by omega) hdlt (Nat.dvd_iff_mod_eq_zero.mpr hmod)

-- Ordered list of every prime up to a literal inclusive bound.
def primesThrough (N : Nat) : List Nat := (List.range (N+1)).filter primeTrial

def shifted41 : List Nat := ((primesThrough 6679).drop 820).take 41

def expected41 : List Nat :=
  [6311,6317,6323,6329,6337,6343,6353,6359,6361,6367,6373,6379,
   6389,6397,6421,6427,6449,6451,6469,6473,6481,6491,6521,6529,
   6547,6551,6553,6563,6569,6571,6577,6581,6599,6607,6619,6637,
   6653,6659,6661,6673,6679]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_shifted41_list : shifted41 = expected41 := by decide +kernel

-- The literal original-source row/column definition is used, not orders.
def column (p : Nat) : List Bool := expected41.map (fun q => decide (2^(q-1) % p = 1))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 7000 in
theorem shifted41_equal_columns : column 6361 = column 6679 := by decide +kernel

theorem shifted41_distinct_columns_present : 6361 ≠ 6679 ∧ 6361 ∈ expected41 ∧ 6679 ∈ expected41 := by decide

theorem order53_certificate : 2^53 % 6361 = 1 ∧ 2^1 % 6361 ≠ 1 := by decide

theorem order159_certificate : 2^159 % 6679 = 1 ∧ 2^53 % 6679 ≠ 1 ∧ 2^3 % 6679 ≠ 1 := by decide

#print axioms primeTrial_iff
#print axioms exact_shifted41_list
#print axioms shifted41_equal_columns
#print axioms shifted41_distinct_columns_present
#print axioms order53_certificate
#print axioms order159_certificate
end ShiftedBlock92
