import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-!
Independent finite certificate for the ramified rank-two counterexample
reported in im-results/agent109-rank-lift-audit.md.

The squarefree d = 111 = 3 * 37 has minimal positive norm exponent h_d = 8,
with U_d(8) = 5 and V_d(8) = 3. In particular gcd(d,V_d(8)) = 3, not 1.
-/

def tau (n : Nat) : Nat :=
  ((List.range (n + 1)).filter (fun d => decide (0 < d ∧ n % d = 0))).length

def pairAtBounded (t : Nat) : Bool :=
  (List.range 32).any (fun U =>
    (List.range 4).any (fun V =>
      decide (0 < U ∧ 0 < V ∧ U % 2 = 1 ∧ V % 2 = 1 ∧
        U^2 + 111 * V^2 = 2^(t + 2))))

theorem d111_mod8 : 111 % 8 = 7 := by decide
theorem d111_factorization : 111 = 3 * 37 := by decide
theorem d111_remainder_factorization : 111 * 3^2 = 3^3 * 37 := by decide
theorem no_proper_divisor_3 :
    (List.range 3).any (fun d => decide (1 < d ∧ 3 % d = 0)) = false := by decide
theorem no_proper_divisor_37 :
    (List.range 37).any (fun d => decide (1 < d ∧ 37 % d = 0)) = false := by decide

theorem primitive_pair_d111 : 5^2 + 111 * 3^2 = 2^10 := by decide
theorem gcd_d111_V : Nat.gcd 111 3 = 3 := by decide

theorem tau_999 : tau 999 = 8 := by decide
theorem tau_9 : tau 9 = 3 := by decide
theorem tau_factorization_identity_fails :
    tau 999 ≠ 2^2 * tau 9 := by decide
theorem tau_div4_counterexample :
    tau 999 / 4 = 2 ∧ tau 9 = 3 := by decide

theorem no_bounded_pair_t1 : pairAtBounded 1 = false := by decide
theorem no_bounded_pair_t2 : pairAtBounded 2 = false := by decide
theorem no_bounded_pair_t3 : pairAtBounded 3 = false := by decide
theorem no_bounded_pair_t4 : pairAtBounded 4 = false := by decide
theorem no_bounded_pair_t5 : pairAtBounded 5 = false := by decide
theorem no_bounded_pair_t6 : pairAtBounded 6 = false := by decide
theorem no_bounded_pair_t7 : pairAtBounded 7 = false := by decide
theorem pair_t8 : pairAtBounded 8 = true := by decide

theorem bounds_of_pair {t U V : Nat} (ht : t ≤ 8) (hU : 0 < U) (hV : 0 < V)
    (h : U^2 + 111 * V^2 = 2^(t + 2)) : U < 32 ∧ V < 4 := by
  have hp : 2^(t + 2) ≤ 2^10 := by
    apply Nat.pow_le_pow_right (by decide : 2 > 0)
    omega
  have hEq : U * U + 111 * (V * V) = 2^(t + 2) := by
    simpa [Nat.pow_two] using h
  have hU1 : 1 ≤ U := by omega
  have hV1 : 1 ≤ V := by omega
  constructor
  · by_cases hlt : U < 32
    · exact hlt
    · have h32 : 32 ≤ U := by omega
      have hU2 : 32 * 32 ≤ U * U := Nat.mul_le_mul h32 h32
      have hV2 : 1 ≤ V * V := Nat.mul_le_mul hV1 hV1
      have hVterm : 111 ≤ 111 * (V * V) := Nat.mul_le_mul_left 111 hV2
      omega
  · by_cases hlt : V < 4
    · exact hlt
    · have h4 : 4 ≤ V := by omega
      have hV2 : 4 * 4 ≤ V * V := Nat.mul_le_mul h4 h4
      have hVterm : 111 * 16 ≤ 111 * (V * V) := Nat.mul_le_mul_left 111 hV2
      have hU2 : 1 ≤ U * U := Nat.mul_le_mul hU1 hU1
      omega

theorem h111_is_minimal_order :
    (∀ t, 1 ≤ t → t < 8 →
      ¬ ∃ U V, 0 < U ∧ 0 < V ∧ U % 2 = 1 ∧ V % 2 = 1 ∧
        U^2 + 111 * V^2 = 2^(t + 2)) := by
  intro t ht1 ht8 h
  rcases h with ⟨U, V, hU, hV, hUodd, hVodd, hEq⟩
  have hb := bounds_of_pair (by omega) hU hV hEq
  have hpair : pairAtBounded t = true := by
    unfold pairAtBounded
    apply List.any_eq_true.mpr
    refine ⟨U, List.mem_range.mpr hb.1, ?_⟩
    apply List.any_eq_true.mpr
    refine ⟨V, List.mem_range.mpr hb.2, ?_⟩
    simp only [decide_eq_true_eq]
    exact ⟨hU, hV, hUodd, hVodd, hEq⟩
  have htCases : t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 := by omega
  rcases htCases with ht | ht | ht | ht | ht | ht | ht
  · subst t; rw [no_bounded_pair_t1] at hpair; cases hpair
  · subst t; rw [no_bounded_pair_t2] at hpair; cases hpair
  · subst t; rw [no_bounded_pair_t3] at hpair; cases hpair
  · subst t; rw [no_bounded_pair_t4] at hpair; cases hpair
  · subst t; rw [no_bounded_pair_t5] at hpair; cases hpair
  · subst t; rw [no_bounded_pair_t6] at hpair; cases hpair
  · subst t; rw [no_bounded_pair_t7] at hpair; cases hpair

theorem corrected_rank2_weight_d111 : (2 * 1 * 3^0) % 4 = 2 := by decide
theorem naive_sign_weight_d111 : 3^1 % 4 = 3 := by decide
