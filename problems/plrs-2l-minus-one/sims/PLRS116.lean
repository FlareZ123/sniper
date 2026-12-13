import Std

set_option linter.unusedSimpArgs false

namespace PLRS116

-- All term and coefficient indices are zero-based, so term n of the paper is H (n-1).
def lag (L : Nat) (c H : Nat → Nat) (n : Nat) : Nat :=
  (List.ofFn (n := min L n) (fun i => c i.val * H (n - 1 - i.val))).sum

def IsPLRS (L : Nat) (c H : Nat → Nat) : Prop :=
  2 ≤ L ∧ 0 < c 0 ∧ 0 < c (L-1) ∧ H 0 = 1 ∧
  ∀ n : Nat, 0 < n → H n = lag L c H n + (if n < L then 1 else 0)

def preSum (H : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => preSum H n + H n

def picked (H : Nat → Nat) (sel : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => picked H sel n + if sel n then H n else 0

def Complete (H : Nat → Nat) : Prop :=
  ∀ m : Nat, 0 < m → ∃ k : Nat, ∃ sel : Nat → Bool, picked H sel k = m

def Brown (H : Nat → Nat) (n : Nat) : Prop := H n ≤ 1 + preSum H n

def Conjecture : Prop := ∀ (L : Nat) (c H : Nat → Nat), IsPLRS L c H →
  (∀ n : Nat, n < 2*L-1 → Brown H n) → Complete H

def coeff (i : Nat) : Nat := ([1,0,2,2,1,4,1,4,2,2,3,1,2] : List Nat)[i]?.getD 0

-- Memoized finite prefixes construct a total sequence without assuming existence.
def terms : Nat → List Nat
  | 0 => [1]
  | n+1 => let xs := terms n
           xs ++ [lag 13 coeff (fun i => xs[i]?.getD 0) (n+1) + (if n+1 < 13 then 1 else 0)]

def H (n : Nat) : Nat := (terms n)[n]?.getD 0

theorem terms_length (n : Nat) : (terms n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [terms, ih]

theorem terms_stable (n i : Nat) (hi : i ≤ n) : (terms n)[i]?.getD 0 = H i := by
  induction n with
  | zero =>
    have he : i = 0 := by omega
    subst i
    rfl
  | succ n ih =>
    by_cases he : i = n+1
    · subst i; rfl
    · rw [terms]
      rw [List.getElem?_append_left (by rw [terms_length]; omega)]
      exact ih (by omega)

theorem H_zero : H 0 = 1 := rfl

theorem H_recurrence (n : Nat) (hn : 0 < n) : H n = lag 13 coeff H n + (if n < 13 then 1 else 0) := by
  cases n with
  | zero => omega
  | succ n =>
    change (terms (n+1))[n+1]?.getD 0 = _
    rw [terms, List.getElem?_append_right (by rw [terms_length]; omega)]
    rw [terms_length]
    simp only [Nat.sub_self, List.getElem?_cons_zero, Option.getD_some]
    congr 1
    unfold lag
    congr 1
    congr 1
    funext i
    exact congrArg (fun x => coeff i.val * x) (terms_stable n (n+1-1-i.val) (by omega))

theorem witness_isPLRS : IsPLRS 13 coeff H := by
  exact ⟨by decide, by decide, by decide, H_zero, H_recurrence⟩

-- Monotonicity follows from the first coefficient being 1 and all other contributions nonnegative.
theorem H_step (n : Nat) : H n ≤ H (n+1) := by
  rw [H_recurrence (n+1) (by omega)]
  unfold lag
  have hk : 0 < min 13 (n+1) := by omega
  generalize he : min 13 (n+1) = k at *
  cases k with
  | zero => omega
  | succ k =>
    rw [List.ofFn_succ, List.sum_cons]
    simp [coeff]
    omega

theorem H_mono (a b : Nat) (hab : a ≤ b) : H a ≤ H b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega)) (H_step b)

theorem H_positive (n : Nat) : 0 < H n := by
  have h := H_mono 0 n (by omega)
  rw [H_zero] at h
  omega

theorem H_strict_step (n : Nat) : H n < H (n+1) := by
  rw [H_recurrence (n+1) (by omega)]
  unfold lag
  by_cases hn : n+1 < 13
  · have hk : 0 < min 13 (n+1) := by omega
    generalize he : min 13 (n+1) = k at *
    cases k with
    | zero => omega
    | succ k =>
      rw [List.ofFn_succ, List.sum_cons]
      simp [coeff, hn]
      omega
  · have he : min 13 (n+1) = 13 := by omega
    rw [he]
    simp [List.ofFn_succ, coeff, hn]
    have hp := H_positive (n-12)
    omega

theorem h1 : H 1 = 2 := by decide
theorem h2 : H 2 = 3 := by decide
theorem h3 : H 3 = 6 := by decide
theorem h4 : H 4 = 13 := by decide
theorem h5 : H 5 = 25 := by decide
theorem h6 : H 6 = 50 := by decide
theorem h7 : H 7 = 101 := by decide
theorem h8 : H 8 = 202 := by decide
theorem h9 : H 9 = 403 := by decide
theorem h10 : H 10 = 807 := by decide
theorem h11 : H 11 = 1614 := by decide
theorem h12 : H 12 = 3228 := by decide
theorem h13 : H 13 = 6455 := by decide
theorem h14 : H 14 = 12910 := by decide
theorem h15 : H 15 = 25820 := by decide
theorem h16 : H 16 = 51641 := by decide
theorem h17 : H 17 = 103281 := by decide
theorem h18 : H 18 = 206563 := by decide
theorem h19 : H 19 = 413126 := by decide
theorem h20 : H 20 = 826252 := by decide
theorem h21 : H 21 = 1652503 := by decide
theorem h22 : H 22 = 3305007 := by decide
theorem h23 : H 23 = 6610013 := by decide
theorem h24 : H 24 = 13220027 := by decide
theorem h25 : H 25 = 26440053 := by decide
theorem h26 : H 26 = 52880106 := by decide
theorem h27 : H 27 = 105760212 := by decide
theorem h28 : H 28 = 211520426 := by decide

-- The premise holds for all first 28 terms, which is stronger than the claimed cutoff 25.
theorem brown_through_28 (n : Nat) (hn : n < 28) : Brown H n := by
  have hd : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 ∨ n = 16 ∨ n = 17 ∨ n = 18 ∨ n = 19 ∨ n = 20 ∨ n = 21 ∨ n = 22 ∨ n = 23 ∨ n = 24 ∨ n = 25 ∨ n = 26 ∨ n = 27 := by omega
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [Brown, preSum, H_zero, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28]

theorem sum28 : preSum H 28 = 211520424 := by
  simp [preSum, H_zero, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28]

theorem brown_fails_29 : ¬ Brown H 28 := by
  simp [Brown, sum28, h28]

theorem picked_le_prefix (H : Nat → Nat) (sel : Nat → Bool) (k : Nat) : picked H sel k ≤ preSum H k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [picked, preSum]
    split <;> omega

theorem prefix_mono (H : Nat → Nat) (a b : Nat) (hab : a ≤ b) : preSum H a ≤ preSum H b := by
  induction b with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact Nat.le_refl _
    · have hprev := ih (by omega)
      rw [preSum]
      omega

-- A finite selection of terms whose sum is below H 28 cannot use any later term.
-- This is the direct missing-integer bridge, with no imported Brown criterion.
theorem picked_below_bound (sel : Nat → Bool) (k : Nat) (hk : picked H sel k < H 28) : picked H sel k ≤ preSum H 28 := by
  induction k with
  | zero => simp [picked]
  | succ k ih =>
    by_cases he : k+1 ≤ 28
    · exact Nat.le_trans (picked_le_prefix H sel (k+1)) (prefix_mono H _ _ he)
    · have hge : 28 ≤ k := by omega
      have hm := H_mono 28 k hge
      rw [picked] at hk ⊢
      by_cases hs : sel k = true
      · simp [hs] at hk
        omega
      · simp [hs] at hk ⊢
        have hp : picked H sel k < H 28 := by omega
        have hi := ih hp
        omega

theorem missing_integer : ∀ (k : Nat) (sel : Nat → Bool), picked H sel k ≠ 211520425 := by
  intro k sel h
  have hb : picked H sel k < H 28 := by rw [h, h28]; decide
  have hp := picked_below_bound sel k hb
  rw [h, sum28] at hp
  omega

theorem witness_incomplete : ¬ Complete H := by
  intro hc
  obtain ⟨k, sel, hs⟩ := hc 211520425 (by decide)
  exact missing_integer k sel hs

theorem refutes_intended_conjecture : ¬ Conjecture := by
  intro hc
  apply witness_incomplete
  apply hc 13 coeff H witness_isPLRS
  intro n hn
  exact brown_through_28 n (by omega)

-- Stronger explicit existential statement, with source conditions and strict increase.
theorem length13_counterexample : ∃ c H : Nat → Nat, IsPLRS 13 c H ∧
    (∀ n, H n < H (n+1)) ∧ (∀ n, n < 28 → Brown H n) ∧
    ¬ Brown H 28 ∧ ¬ Complete H :=
  ⟨coeff, H, witness_isPLRS, H_strict_step, brown_through_28, brown_fails_29, witness_incomplete⟩

#print axioms witness_isPLRS
#print axioms H_strict_step
#print axioms brown_through_28
#print axioms brown_fails_29
#print axioms missing_integer
#print axioms refutes_intended_conjecture
#print axioms length13_counterexample

end PLRS116
