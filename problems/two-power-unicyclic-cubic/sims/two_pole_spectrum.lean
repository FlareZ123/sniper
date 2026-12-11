import Std

/-
A two-edge sum of two disjoint two-terminal networks has one crossing
cycle for each pair of terminal-to-terminal paths.  If those paths have
r and s vertices, the crossing cycle has r+s vertices.  The list below
records path lengths with multiplicity: repeated entries are distinct
paths and therefore distinct crossing cycles.
-/

def IsTwoPower (n : Nat) : Prop := ∃ k : Nat, 2 ≤ k ∧ n = 2 ^ k

def crossPairs (A B : List Nat) : List (Nat × Nat) :=
  A.flatMap fun a => B.map fun b => (a, b)

noncomputable def powerCrossPairs (A B : List Nat) : List (Nat × Nat) := by
  classical
  exact (crossPairs A B).filter fun p => decide (IsTwoPower (p.1 + p.2))

theorem twoPower_double {m : Nat} (hm : IsTwoPower m) : IsTwoPower (m + m) := by
  rcases hm with ⟨k, hk, rfl⟩
  refine ⟨k + 1, by omega, ?_⟩
  simp [Nat.pow_succ, Nat.mul_comm]
  omega

theorem length_ge_two_of_two_distinct_mem {α : Type} {l : List α} {x y : α}
    (hx : x ∈ l) (hy : y ∈ l) (hxy : x ≠ y) : 2 ≤ l.length := by
  induction l generalizing x y with
  | nil => simp at hx
  | cons z zs ih =>
    simp only [List.mem_cons] at hx hy
    by_cases hxz : x = z
    · subst x
      by_cases hyz : y = z
      · subst y
        exact False.elim (hxy rfl)
      · have hy' : y ∈ zs := by simpa [hyz] using hy
        have hlen : 0 < zs.length := by
          cases zs with
          | nil => simp at hy'
          | cons a as => simp
        simp only [List.length_cons]
        omega
    · have hx' : x ∈ zs := by simpa [hxz] using hx
      by_cases hyz : y = z
      · subst y
        have hlen : 0 < zs.length := by
          cases zs with
          | nil => simp at hx'
          | cons a as => simp
        simp only [List.length_cons]
        omega
      · have hy' : y ∈ zs := by simpa [hyz] using hy
        have hlen := ih hx' hy' hxy
        simp only [List.length_cons]
        omega

theorem pair_mem_crossPairs {A B : List Nat} {a b : Nat}
    (ha : a ∈ A) (hb : b ∈ B) : (a, b) ∈ crossPairs A B := by
  unfold crossPairs
  apply List.mem_flatMap.mpr
  refine ⟨a, ha, ?_⟩
  apply List.mem_map.mpr
  exact ⟨b, hb, rfl⟩

theorem pair_mem_powerCrossPairs {A B : List Nat} {a b : Nat}
    (ha : a ∈ A) (hb : b ∈ B) (hpow : IsTwoPower (a + b)) :
    (a, b) ∈ powerCrossPairs A B := by
  classical
  unfold powerCrossPairs
  apply List.mem_filter.mpr
  constructor
  · exact pair_mem_crossPairs ha hb
  · exact decide_eq_true hpow

/-- Two distinct power lengths shared by both poles already force
    two distinct power-of-two crossing cycles. -/
theorem two_common_power_lengths_force_two_cross_cycles
    {A B : List Nat} {m n : Nat}
    (hmA : m ∈ A) (hmB : m ∈ B)
    (hnA : n ∈ A) (hnB : n ∈ B)
    (hm : IsTwoPower m) (hn : IsTwoPower n)
    (hne : m ≠ n) :
    2 ≤ (powerCrossPairs A B).length := by
  apply length_ge_two_of_two_distinct_mem
  · exact pair_mem_powerCrossPairs hmA hmB (twoPower_double hm)
  · exact pair_mem_powerCrossPairs hnA hnB (twoPower_double hn)
  · intro h
    exact hne (congrArg Prod.fst h)

/-- The sum of two powers of two is a power of two exactly when
    the two summands have the same exponent. -/
theorem power_sum_iff_exponents_equal {i j : Nat} (hi : 2 ≤ i) (hj : 2 ≤ j) :
    IsTwoPower (2 ^ i + 2 ^ j) ↔ i = j := by
  constructor
  · intro hsum
    by_cases hEqIJ : i = j
    · exact hEqIJ
    · rcases Nat.lt_or_gt_of_ne hEqIJ with hij | hji
      · rcases hsum with ⟨k, hk, hEq⟩
        have hjiPow : 2 ^ i < 2 ^ j := Nat.pow_lt_pow_right (by omega) hij
        have hPos : 0 < 2 ^ i := Nat.pow_pos (by omega)
        have hLower : 2 ^ j < 2 ^ i + 2 ^ j := by omega
        have hUpper : 2 ^ i + 2 ^ j < 2 ^ j + 2 ^ j := by omega
        have hDbl : 2 ^ j + 2 ^ j = 2 ^ (j + 1) := by
          calc
            2 ^ j + 2 ^ j = 2 * 2 ^ j := (Nat.two_mul (2 ^ j)).symm
            _ = 2 ^ j * 2 := Nat.mul_comm _ _
            _ = 2 ^ (j + 1) := by simp [Nat.pow_succ]
        have hUpper' : 2 ^ i + 2 ^ j < 2 ^ (j + 1) := by omega
        have hkLower : j < k := by
          by_cases hkj : k ≤ j
          · have hmono : 2 ^ k ≤ 2 ^ j := Nat.pow_le_pow_right (by omega) hkj
            omega
          · omega
        have hkUpper : k < j + 1 := by
          by_cases hjk : j + 1 ≤ k
          · have hmono : 2 ^ (j + 1) ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) hjk
            omega
          · omega
        omega
      · rcases hsum with ⟨k, hk, hEq⟩
        have hjiPow : 2 ^ j < 2 ^ i := Nat.pow_lt_pow_right (by omega) hji
        have hPos : 0 < 2 ^ j := Nat.pow_pos (by omega)
        have hLower : 2 ^ i < 2 ^ i + 2 ^ j := by omega
        have hUpper : 2 ^ i + 2 ^ j < 2 ^ i + 2 ^ i := by omega
        have hDbl : 2 ^ i + 2 ^ i = 2 ^ (i + 1) := by
          calc
            2 ^ i + 2 ^ i = 2 * 2 ^ i := (Nat.two_mul (2 ^ i)).symm
            _ = 2 ^ i * 2 := Nat.mul_comm _ _
            _ = 2 ^ (i + 1) := by simp [Nat.pow_succ]
        have hUpper' : 2 ^ i + 2 ^ j < 2 ^ (i + 1) := by omega
        have hkLower : i < k := by
          by_cases hki : k ≤ i
          · have hmono : 2 ^ k ≤ 2 ^ i := Nat.pow_le_pow_right (by omega) hki
            omega
          · omega
        have hkUpper : k < i + 1 := by
          by_cases hik : i + 1 ≤ k
          · have hmono : 2 ^ (i + 1) ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) hik
            omega
          · omega
        omega
  · intro hEq
    subst j
    exact twoPower_double ⟨i, hi, rfl⟩

/-- Two distinct paths of the same power length in each pole give four
    distinct crossing path-pairs in the self two-edge-sum. -/
theorem two_repeated_power_paths_force_four_cross_cycles
    {m : Nat} (hm : IsTwoPower m) :
    4 ≤ (powerCrossPairs [m, m] [m, m]).length := by
  classical
  have hdouble : IsTwoPower (m + m) := twoPower_double hm
  have hdecide : decide (IsTwoPower (m + m)) = true := decide_eq_true hdouble
  simp [powerCrossPairs, crossPairs, hdecide]

#print axioms two_common_power_lengths_force_two_cross_cycles
#print axioms two_repeated_power_paths_force_four_cross_cycles
#print axioms power_sum_iff_exponents_equal

theorem notTwoPower12 : ¬ IsTwoPower 12 := by
  intro h
  rcases h with ⟨k, hk, hEq⟩
  by_cases hsmall : k ≤ 3
  · have hbound : 2 ^ k ≤ 2 ^ 3 := Nat.pow_le_pow_right (by omega) hsmall
    omega
  · have hbound : 2 ^ 4 ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) (by omega)
    omega

theorem notTwoPower20 : ¬ IsTwoPower 20 := by
  intro h
  rcases h with ⟨k, hk, hEq⟩
  by_cases hsmall : k ≤ 4
  · have hbound : 2 ^ k ≤ 2 ^ 4 := Nat.pow_le_pow_right (by omega) hsmall
    omega
  · have hbound : 2 ^ 5 ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) (by omega)
    omega

theorem notTwoPower24 : ¬ IsTwoPower 24 := by
  intro h
  rcases h with ⟨k, hk, hEq⟩
  by_cases hsmall : k ≤ 4
  · have hbound : 2 ^ k ≤ 2 ^ 4 := Nat.pow_le_pow_right (by omega) hsmall
    omega
  · have hbound : 2 ^ 5 ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) (by omega)
    omega

/-- The power-plus-power pairs for supports {4,8} and {8,16}
    contribute exactly one crossing power cycle, of length 16. -/
theorem asymmetric_support_one_power_pair :
    (powerCrossPairs [4, 8] [8, 16]).length = 1 := by
  classical
  have h16 : IsTwoPower 16 := ⟨4, by omega, rfl⟩
  have d12 : decide (IsTwoPower 12) = false := decide_eq_false notTwoPower12
  have d20 : decide (IsTwoPower 20) = false := decide_eq_false notTwoPower20
  have d16 : decide (IsTwoPower 16) = true := decide_eq_true h16
  have d24 : decide (IsTwoPower 24) = false := decide_eq_false notTwoPower24
  simp [powerCrossPairs, crossPairs, d12, d20, d16, d24]
#print axioms asymmetric_support_one_power_pair
