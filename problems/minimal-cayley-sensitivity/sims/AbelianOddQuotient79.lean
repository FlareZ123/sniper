import Init

/-- XOR of the coordinate indicators on [0,n) is true exactly at an
    included coordinate. This is the finite parity aggregation used to
    combine the deletion-quotient characters. -/
def parityRange : Nat → Nat → Bool
  | 0, _ => false
  | n + 1, j => Bool.xor (parityRange n j) (decide (n = j))

theorem parityRange_false_of_ge (n j : Nat) (h : n ≤ j) :
    parityRange n j = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
      have hn : n ≠ j := by omega
      simp [parityRange, hn, ih (by omega)]

theorem parityRange_one (n j : Nat) (hj : j < n) :
    parityRange n j = true := by
  induction n with
  | zero => omega
  | succ n ih =>
      by_cases h : j = n
      · subst j
        have hprev : parityRange n n = false := parityRange_false_of_ge n n (Nat.le_refl n)
        simp [parityRange, hprev]
      · have hjn : j < n := by omega
        have hprev : parityRange n j = true := ih hjn
        have hneq : n ≠ j := by omega
        simp [parityRange, hprev, hneq]

def aggregateCharacters : Nat → (Nat → Nat → Bool) → Nat → Bool
  | 0, _, _ => false
  | n + 1, chars, x => Bool.xor (aggregateCharacters n chars x) (chars n x)

theorem aggregate_eq_parityRange (n j : Nat)
    (chars : Nat → Nat → Bool)
    (hchars : ∀ i, i < n → chars i j = decide (i = j)) :
    aggregateCharacters n chars j = parityRange n j := by
  induction n with
  | zero => rfl
  | succ n ih =>
      have hlast : chars n j = decide (n = j) := hchars n (Nat.lt_succ_self n)
      simp [aggregateCharacters, parityRange,
        ih (fun i hi => hchars i (Nat.lt_trans hi (Nat.lt_succ_self n))), hlast]

theorem aggregate_is_one (n j : Nat) (hj : j < n)
    (chars : Nat → Nat → Bool)
    (hchars : ∀ i, i < n → chars i j = decide (i = j)) :
    aggregateCharacters n chars j = true := by
  rw [aggregate_eq_parityRange n j chars hchars]
  exact parityRange_one n j hj
