import Std

/-!
Arithmetic certificates for Agent 61's prime-valency companion.

The graph-theoretic atom, balance, common-neighbor and interface lemmas
are NOT assumptions manufactured by these certificates: they are explicit
external obligations in the manuscript.  The declarations here certify
their numerical consequences.  The general assembly theorem states its
two-neighbor exclusion hypothesis explicitly.  The degree-37 assembly
likewise displays the structural complement dichotomy it consumes.
-/

namespace PrimeAtom61

theorem three_neighbor_bound (d κ m a : Nat)
    (hd : 13 ≤ d) (hodd : d % 2 = 1) (hm : 3 ≤ m)
    (hk : κ = m * a) (hdegree : d + 1 ≤ (m + 1) * a) :
    3 * ((d + 4) / 4) ≤ κ := by
  by_cases hm₃ : m = 3
  · subst m
    omega
  · have hm₄ : 4 ≤ m := by omega
    have hmul := Nat.mul_le_mul_right a hm₄
    rw [← hk] at hmul
    have hdegree' : d + 1 ≤ κ + a := by
      simpa only [Nat.add_mul, Nat.one_mul, ← hk] using hdegree
    have h5 : 4 * (d + 1) ≤ 5 * κ := by omega
    omega

theorem next_multiple_of_four (t κ : Nat)
    (hsource : 4 * t + 3 ≤ κ) (hdiv : κ % 4 = 0)
    (hexclude : κ ≠ 4 * t + 4) :
    4 * t + 8 ≤ κ := by
  omega

theorem dense_complement_count_impossible (a μ e : Nat)
    (ha : 12 ≤ a) (heven : a % 2 = 0) (hμ : 1 ≤ μ)
    (hcount : μ * (a - 5) + 2 * e = 12) : False := by
  by_cases hμ₁ : μ = 1
  · subst μ
    simp only [Nat.one_mul] at hcount
    omega
  · have hμ₂ : 2 ≤ μ := by omega
    have hmul := Nat.mul_le_mul_right (a - 5) hμ₂
    omega

theorem missing_one_interface_average_impossible (a i : Nat)
    (ha : 12 ≤ a) (haverage : i * (a - 1) = 2 * (a - 3)) : False := by
  by_cases hi : 2 ≤ i
  · have hmul := Nat.mul_le_mul_right (a - 1) hi
    omega
  · have hcases : i = 0 ∨ i = 1 := by omega
    rcases hcases with h | h
    · subst i
      simp only [Nat.zero_mul] at haverage
      omega
    · subst i
      simp only [Nat.one_mul] at haverage
      omega

theorem missing_two_interface_count_impossible (a lam : Nat)
    (ha : 12 ≤ a) (hcount : lam * (a - 1) = 4) : False := by
  by_cases hLamZero : lam = 0
  · subst lam
    simp only [Nat.zero_mul] at hcount
    omega
  · have hLamPos : 1 ≤ lam := by omega
    have hmul := Nat.mul_le_mul_right (a - 1) hLamPos
    simp only [Nat.one_mul] at hmul
    omega

theorem five_divides_degree_relation (d a : Nat)
    (hrel : d + 5 = 3 * a) (hdiv : a % 5 = 0) : d % 5 = 0 := by
  omega

/-- Conditional numerical assembly.  The m=2 parity and first-value
exclusion are precisely the separate graph obligations in the manuscript. -/
theorem prime_profile_bound (t κ m a : Nat)
    (ht : 5 ≤ t) (hm : 2 ≤ m)
    (hk : κ = m * a) (hdegree : 6 * t + 2 ≤ (m + 1) * a)
    (hsource : 4 * t + 3 ≤ κ)
    (hparity : m = 2 → κ % 4 = 0)
    (hexclude : m = 2 → κ ≠ 4 * t + 4) :
    min (4 * t + 8) (3 * ((6 * t + 5) / 4)) ≤ κ := by
  by_cases hm₂ : m = 2
  · have h := next_multiple_of_four t κ hsource (hparity hm₂) (hexclude hm₂)
    exact Nat.le_trans (Nat.min_le_left _ _) h
  · have hm₃ : 3 ≤ m := by omega
    have hd : 13 ≤ 6 * t + 1 := by omega
    have hodd : (6 * t + 1) % 2 = 1 := by omega
    have hdeg : 6 * t + 1 + 1 ≤ (m + 1) * a := by omega
    have h := three_neighbor_bound (6 * t + 1) κ m a hd hodd hm₃ hk hdeg
    have h' : 3 * ((6 * t + 5) / 4) ≤ κ := by omega
    exact Nat.le_trans (Nat.min_le_right _ _) h'

theorem eventual_prime_bound (t κ : Nat)
    (ht : 12 ≤ t)
    (hbound : min (4 * t + 8) (3 * ((6 * t + 5) / 4)) ≤ κ) :
    4 * t + 8 ≤ κ := by
  have hceil : 4 * t + 8 ≤ 3 * ((6 * t + 5) / 4) := by omega
  rw [Nat.min_eq_left hceil] at hbound
  exact hbound

theorem degree37_factor_profiles (a m : Nat)
    (ha : 2 ≤ a) (hm : 2 ≤ m)
    (hproduct : m * a = 30) (hdegree : 38 ≤ a + 30) :
    (a = 10 ∧ m = 3) ∨ (a = 15 ∧ m = 2) := by
  have ha₈ : 8 ≤ a := by omega
  have hmul := Nat.mul_le_mul_left m ha₈
  have hm₃ : m ≤ 3 := by omega
  have hcases : m = 2 ∨ m = 3 := by omega
  rcases hcases with h | h
  · subst m
    right
    omega
  · subst m
    left
    omega

theorem degree37_profile_forces_10_3_7 (a m r z : Nat)
    (ha : 2 ≤ a) (hm : 2 ≤ m) (hproduct : m * a = 30)
    (hdegree : 37 ≤ r + 30) (hr : r ≤ a - 1)
    (hhandshake : (a * r) % 2 = 0)
    (hinterface : a * (37 - r) = m * z) :
    a = 10 ∧ m = 3 ∧ r = 7 := by
  have hdeg : 38 ≤ a + 30 := by omega
  have hprofiles := degree37_factor_profiles a m ha hm hproduct hdeg
  rcases hprofiles with ⟨ha₁₀, hm₃⟩ | ⟨ha₁₅, hm₂⟩
  · subst a
    subst m
    constructor
    · rfl
    constructor
    · rfl
    · omega
  · subst a
    subst m
    omega

theorem factor31_impossible (m a : Nat)
    (hm : 2 ≤ m) (ha : 2 ≤ a) (hproduct : m * a = 31) : False := by
  have hma := Nat.mul_le_mul_left m ha
  have ham := Nat.mul_le_mul_right a hm
  have hm₁₆ : m < 16 := by omega
  have ha₁₆ : a < 16 := by omega
  have hfinite : ∀ u v : Fin 16, 2 ≤ u.val → 2 ≤ v.val → u.val * v.val ≠ 31 := by
    decide +kernel
  exact hfinite ⟨m, hm₁₆⟩ ⟨a, ha₁₆⟩ hm ha hproduct

/-- The complement dichotomy is the graph-theoretic input: a connected
2-regular complement would supply the length-two count, while disconnected
uniform common-neighbor components would partition the atom into triangles. -/
theorem degree37_arithmetic_closure (κ a m r z : Nat)
    (hbase : 30 ≤ κ) (ha : 2 ≤ a) (hm : 2 ≤ m)
    (hk : κ = m * a) (hdegree : 37 ≤ r + κ) (hr : r ≤ a - 1)
    (hhandshake : (a * r) % 2 = 0)
    (hinterface : a * (37 - r) = m * z)
    (hcomplement : a = 10 → m = 3 → r = 7 →
      (∃ e μ : Nat, 1 ≤ μ ∧ 2 = 2 * e + 7 * μ) ∨
      (∃ c : Nat, 10 = 3 * c)) :
    32 ≤ κ := by
  by_cases h : 32 ≤ κ
  · exact h
  · have hcases : κ = 30 ∨ κ = 31 := by omega
    rcases hcases with hκ | hκ
    · have hprod : m * a = 30 := by omega
      have hdegree30 : 37 ≤ r + 30 := by omega
      obtain ⟨ha₁₀, hm₃, hr₇⟩ :=
        degree37_profile_forces_10_3_7 a m r z ha hm hprod hdegree30 hr hhandshake hinterface
      have hc := hcomplement ha₁₀ hm₃ hr₇
      rcases hc with ⟨e, μ, hμ, hcount⟩ | ⟨c, hcount⟩
      · omega
      · omega
    · have hprod : m * a = 31 := by omega
      exact False.elim (factor31_impossible m a hm ha hprod)

theorem small_degree_bound_values :
    min (4 * 5 + 8) (3 * ((6 * 5 + 5) / 4)) = 24 ∧
    min (4 * 6 + 8) (3 * ((6 * 6 + 5) / 4)) = 30 ∧
    min (4 * 7 + 8) (3 * ((6 * 7 + 5) / 4)) = 33 ∧
    min (4 * 11 + 8) (3 * ((6 * 11 + 5) / 4)) = 51 ∧
    min (4 * 13 + 8) (3 * ((6 * 13 + 5) / 4)) = 60 := by
  decide +kernel

theorem construction_parameter_checks :
    ((6 + 1) * 2 - 1 = 13 ∧ 6 * 2 = 12) ∧
    ((3 + 1) * 5 - 1 = 19 ∧ 3 * 5 = 15) ∧
    ((3 + 1) * 8 - 1 = 31 ∧ 3 * 8 = 24) ∧
    ((3 + 1) * 11 - 1 = 43 ∧ 3 * 11 = 33) ∧
    ((3 + 1) * 17 - 1 = 67 ∧ 3 * 17 = 51) ∧
    ((3 + 1) * 20 - 1 = 79 ∧ 3 * 20 = 60) ∧
    ((32 + 5 : Nat) = 37 ∧ 2 * 16 = 32 ∧ 4 * 16 = 64) := by
  decide +kernel

/-- Arithmetic consequence of the separate quadratic-defect theorem.
The quadratic structural bound is an explicit hypothesis, not proved here. -/
theorem quadratic_defect_consequence (a c d : Nat)
    (hc : 1 ≤ c) (hrel : d + c = 3 * a)
    (hquadratic : 2 * a ≤ c * c - c + 2) :
    2 * d + 5 * c ≤ 3 * (c * c) + 6 := by
  have hmul := Nat.mul_le_mul_right c hc
  simp only [Nat.one_mul] at hmul
  omega

#print axioms three_neighbor_bound
#print axioms next_multiple_of_four
#print axioms dense_complement_count_impossible
#print axioms missing_one_interface_average_impossible
#print axioms missing_two_interface_count_impossible
#print axioms five_divides_degree_relation
#print axioms prime_profile_bound
#print axioms eventual_prime_bound
#print axioms degree37_profile_forces_10_3_7
#print axioms factor31_impossible
#print axioms degree37_arithmetic_closure
#print axioms small_degree_bound_values
#print axioms construction_parameter_checks
#print axioms quadratic_defect_consequence

end PrimeAtom61
