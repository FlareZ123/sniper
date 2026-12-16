import Std
import Init.Data.List.Nat.Range

/-!
Source-statement endpoint and scalar support for additive_onset_window61.md.

Bad n abstracts the ORIGINAL STRICT inequality L_n(a) > R_n(a).  The
analytic remainder, coefficient functions, integrals, and real powers are
not formalized here.  The lower-cut hypothesis expresses the integer-floor
characterization of n <= X-h.  Write J=floor X, with J>=h; epsilon is 0
when X is an integer and 1 otherwise, so ceil(X+1)=J+1+epsilon.

The three logical theorems prove existence and minimality of the first
strict failure, its exact inclusive integer window, and the complete
duplicate-free candidate list with the h+1 / h+2 equality-endpoint counts.
A decidability parameter makes the finite least-index argument constructive.
The eleven arithmetic groups cover all 40 named exact scalar checks.

No native_decide, external computation axiom, or custom axiom is used.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace AdditiveWindow61

def FirstStrictFailure (Bad : Nat → Prop) (N : Nat) : Prop :=
  2 ≤ N ∧ Bad N ∧ ∀ n : Nat, 2 ≤ n → n < N → ¬ Bad n

private theorem bounded_alternative (Bad : Nat → Prop) [DecidablePred Bad] :
    ∀ U : Nat,
      (∀ n : Nat, 2 ≤ n → n ≤ U → ¬ Bad n) ∨
      ∃ N : Nat, FirstStrictFailure Bad N ∧ N ≤ U := by
  intro U
  induction U with
  | zero =>
    left
    intro n hn hnU
    omega
  | succ U ih =>
    rcases ih with hnone | ⟨N, hfirst, hNU⟩
    · by_cases htwo : 2 ≤ U + 1
      · by_cases hbad : Bad (U + 1)
        · right
          refine ⟨U + 1, ⟨htwo, hbad, ?_⟩, by omega⟩
          intro n hn hnU
          exact hnone n hn (by omega)
        · left
          intro n hn hnU hbadn
          by_cases hold : n ≤ U
          · exact hnone n hn hold hbadn
          · have heq : n = U + 1 := by omega
            subst n
            exact hbad hbadn
      · left
        intro n hn hnU
        omega
    · right
      exact ⟨N, hfirst, by omega⟩

/-- Negative prefix plus a strict witness yields the least strict failure. -/
theorem first_exists_window (Bad : Nat → Prop) [DecidablePred Bad]
    (L U : Nat) (hU : 2 ≤ U)
    (hprefix : ∀ n : Nat, 2 ≤ n → n < L → ¬ Bad n)
    (hwitness : Bad U) :
    ∃ N : Nat, FirstStrictFailure Bad N ∧ L ≤ N ∧ N ≤ U := by
  rcases bounded_alternative Bad U with hnone | ⟨N, hfirst, hNU⟩
  · exact False.elim (hnone U hU (by omega) hwitness)
  · refine ⟨N, hfirst, ?_, hNU⟩
    have hn : 2 ≤ N := hfirst.1
    have hbad : Bad N := hfirst.2.1
    by_cases hlow : L ≤ N
    · exact hlow
    · exact False.elim (hprefix N hn (by omega) hbad)

/-- Exact inclusive interval, no duplicates, and the integer/noninteger counts. -/
theorem candidate_indices (J h epsilon : Nat) (hh : h ≤ J) (he : epsilon ≤ 1) :
    (∀ n : Nat,
      n ∈ List.range' (J - h + 1) (h + 1 + epsilon) ↔
      J - h + 1 ≤ n ∧ n ≤ J + 1 + epsilon) ∧
    (List.range' (J - h + 1) (h + 1 + epsilon)).Nodup ∧
    (List.range' (J - h + 1) (h + 1 + epsilon)).length = h + 1 + epsilon ∧
    (List.range' (J - h + 1) (h + 1 + epsilon)).length ≤ h + 2 ∧
    (epsilon = 0 →
      (List.range' (J - h + 1) (h + 1 + epsilon)).length = h + 1) ∧
    (epsilon = 1 →
      (List.range' (J - h + 1) (h + 1 + epsilon)).length = h + 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n
    rw [List.mem_range'_1]
    omega
  · exact List.nodup_range'
  · simp
  · simp only [List.length_range']
    omega
  · intro hz
    simp [hz]
  · intro ho
    simp [ho, Nat.add_assoc]

/-- Abstract floor/ceiling characterization connects analytic signs to the list. -/
theorem floor_cut_first_window
    (Bad : Nat → Prop) [DecidablePred Bad] (Below : Nat → Prop)
    (J h epsilon : Nat) (hh : h ≤ J) (he : epsilon ≤ 1)
    (hU : 2 ≤ J + 1 + epsilon)
    (hfloor : ∀ n : Nat, 2 ≤ n → (Below n ↔ n ≤ J - h))
    (hnegative : ∀ n : Nat, 2 ≤ n → Below n → ¬ Bad n)
    (hpositive : Bad (J + 1 + epsilon)) :
    ∃ N : Nat,
      FirstStrictFailure Bad N ∧
      J - h + 1 ≤ N ∧ N ≤ J + 1 + epsilon ∧
      N ∈ List.range' (J - h + 1) (h + 1 + epsilon) ∧
      (List.range' (J - h + 1) (h + 1 + epsilon)).length ≤ h + 2 := by
  have hprefix : ∀ n : Nat, 2 ≤ n → n < J - h + 1 → ¬ Bad n := by
    intro n hn hlow
    exact hnegative n hn ((hfloor n hn).mpr (by omega))
  obtain ⟨N, hfirst, hlow, hhigh⟩ :=
    first_exists_window Bad (J - h + 1) (J + 1 + epsilon) hU hprefix hpositive
  have hc := candidate_indices J h epsilon hh he
  exact ⟨N, hfirst, hlow, hhigh, (hc.1 N).mpr ⟨hlow, hhigh⟩,
    hc.2.2.2.1⟩

/-- Scalar checks 1--4: broad-range coefficient bounds. -/
theorem broad_coefficients :
    ((43 : Rat) / 450) / (1 - (2 : Rat) / 100) = (43 : Rat) / 441 ∧
    ((63 : Rat) / 20) / (1 - (23 : Rat) / 400) = (1260 : Rat) / 377 ∧
    (1260 : Rat) / 377 < (7 : Rat) / 2 ∧
    (32 : Rat) / 25 < (4 : Rat) / 3 - ((51 : Rat) / 100) * ((43 : Rat) / 441) ∧
    (5 : Rat) / 4 < (32 : Rat) / 25 ∧
    (4 : Rat) * ((1260 : Rat) / 377) = (5040 : Rat) / 377 ∧
    (5040 : Rat) / 377 < 14 := by
  decide +kernel

/-- Scalar checks 5--8: broad slope, smooth-root size, and square-root bound. -/
theorem broad_slope_and_root :
    ((5 : Rat) / 4) * ((49 : Rat) / 100) = (49 : Rat) / 80 ∧
    (11 : Rat) / 18 < (49 : Rat) / 80 ∧
    (49 : Rat) / 80 - (11 : Rat) / 18 = (1 : Rat) / 720 ∧
    ((5 : Rat) / (56 * ((1 : Rat) / 100))) ^ 2 = (15625 : Rat) / 196 ∧
    (79 : Rat) < (15625 : Rat) / 196 ∧
    (20 : Rat) < ((9 : Rat) / 2) ^ 2 := by
  decide +kernel

/-- Scalar checks 9--12: analytic exclusion of every index through 20. -/
theorem early_sign :
    ((9 : Rat) / 2) * ((151 : Rat) / 100) * ((7 : Rat) / 2) < 24 ∧
    (43 : Rat) / 441 + (9167 : Rat) / 14700 = (31801 : Rat) / 44100 ∧
    (31801 : Rat) / 44100 < (3 : Rat) / 4 ∧
    ((51 : Rat) / 100) ^ 2 * ((151 : Rat) / 100) = (392751 : Rat) / 1000000 ∧
    (392751 : Rat) / 1000000 < (2 : Rat) / 5 ∧
    (24 : Rat) / 50 + ((2 : Rat) / 5) * ((3 : Rat) / 4) = (39 : Rat) / 50 ∧
    (39 : Rat) / 50 < 1 := by
  decide +kernel

/-- Scalar checks 13--16: both broad convex-interval endpoint margins. -/
theorem broad_endpoints :
    (20 : Rat) * (((14 : Rat) / 100) * ((9 : Rat) / 2) - (5 : Rat) / 4)
      = -((62 : Rat) / 5) ∧
    -((62 : Rat) / 5) < -((14 : Rat) / 3) ∧
    ((32 : Rat) / 25) * ((49 : Rat) / 100) = (392 : Rat) / 625 ∧
    (14 : Rat) / 3 < ((392 : Rat) / 625) * 9 * (1 - (9 : Rat) / 79) ∧
    ((392 : Rat) / 625) * 9 * (1 - (9 : Rat) / 79) - (14 : Rat) / 3
      = (9926 : Rat) / 29625 := by
  decide +kernel

/-- Scalar checks 17--21: smaller-range coefficients, slope, and smooth-root size. -/
theorem small_coefficients :
    ((43 : Rat) / 450) / (1 - (2 : Rat) / 1000) = (430 : Rat) / 4491 ∧
    (4 : Rat) * ((63 : Rat) / 20) / (1 - (23 : Rat) / 4000) = (50400 : Rat) / 3977 ∧
    (50400 : Rat) / 3977 < 13 ∧
    (257 : Rat) / 200 < (4 : Rat) / 3 - ((501 : Rat) / 1000) * ((430 : Rat) / 4491) ∧
    ((257 : Rat) / 200) * ((499 : Rat) / 1000) = (128243 : Rat) / 200000 ∧
    (16 : Rat) / 25 < (128243 : Rat) / 200000 ∧
    (11 : Rat) / 18 < (16 : Rat) / 25 ∧
    (9000 : Rat) < ((5 : Rat) / (52 * ((1 : Rat) / 1000))) ^ 2 := by
  decide +kernel

/-- Scalar checks 22--25: the Gamma and Sigma moments in both ranges. -/
theorem moments :
    (2 * ((51 : Rat) / 100) + 1 + (51 : Rat) / 151) / 6 < (2 : Rat) / 5 ∧
    (10000 : Rat) / (49 * 149) + (1 : Rat) / 2 < (15 : Rat) / 8 ∧
    (2 * ((501 : Rat) / 1000) + 1 + (501 : Rat) / 1501) / 6 < (39 : Rat) / 100 ∧
    (1000000 : Rat) / (499 * 1499) + (1 : Rat) / 2 < (147 : Rat) / 80 := by
  decide +kernel

/-- Scalar checks 26--29: broad-range left-kernel power majorant. -/
theorem left_kernel :
    (2 : Rat) < ((17 : Rat) / 12) ^ 2 ∧
    (2 : Rat) < 1 + (3 : Rat) / 4 + ((3 : Rat) / 4) ^ 2 / 2 ∧
    (4 : Rat) * ((17 : Rat) / 12) / (1 - (3 : Rat) / 400) = (6800 : Rat) / 1191 ∧
    (6800 : Rat) / 1191 < (23 : Rat) / 4 ∧
    ((151 : Rat) / 100) * ((23 : Rat) / 4) < (35 : Rat) / 4 := by
  decide +kernel

/-- Scalar checks 30--32: broad-range right-kernel power majorant. -/
theorem right_kernel :
    (21 : Rat) / 10 < ((29 : Rat) / 20) ^ 2 ∧
    (21 : Rat) / 10 < (8 : Rat) / 3 ∧
    ((441 : Rat) / 100) * ((29 : Rat) / 20) / (1 - (1 : Rat) / 100)
      = (12789 : Rat) / 1980 ∧
    (12789 : Rat) / 1980 < (13 : Rat) / 2 := by
  decide +kernel

/-- Scalar checks 33--34: sharper broad upper remainder. -/
theorem broad_remainder :
    ((35 : Rat) / 4) * ((2 : Rat) / 5)
      + ((13 : Rat) / 2) * ((51 : Rat) / 100) * ((15 : Rat) / 8)
      = (15545 : Rat) / 1600 ∧
    ((51 : Rat) / 100) * ((15545 : Rat) / 1600) - (100 : Rat) / 251
      < (14 : Rat) / 3 := by
  decide +kernel

/-- Scalar checks 35--38: sharper small-range upper remainder. -/
theorem small_remainder :
    ((35 : Rat) / 4) * ((39 : Rat) / 100) = (273 : Rat) / 80 ∧
    ((13 : Rat) / 2) * ((501 : Rat) / 1000) * ((147 : Rat) / 80)
      = (957411 : Rat) / 160000 ∧
    (957411 : Rat) / 160000 < 6 ∧
    (273 : Rat) / 80 + 6 = (753 : Rat) / 80 ∧
    ((501 : Rat) / 1000) * ((753 : Rat) / 80) - (1000 : Rat) / 2501
      < (13 : Rat) / 3 := by
  decide +kernel

/-- Scalar checks 39--40: both small-range convex-interval endpoint margins. -/
theorem small_endpoints :
    (20 : Rat) * (((13 : Rat) / 1000) * 5 - (5 : Rat) / 4)
      = -((237 : Rat) / 10) ∧
    -((237 : Rat) / 10) < -((13 : Rat) / 3) ∧
    (13 : Rat) / 3 < ((16 : Rat) / 25) * 7 * (1 - (7 : Rat) / 9000) := by
  decide +kernel

end AdditiveWindow61
