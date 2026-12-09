import Std

namespace RadixPort72

/-- Low digit first; this is the integer represented by the finite digit list. -/
def value (q : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => d + q * value q ds

/-- Every integer in the length-r radix interval has a legal digit list. -/
theorem radixDigits (q r n : Nat) (hq : 0 < q) (hn : n < q ^ r) :
    ∃ ds : List Nat, ds.length = r ∧ (∀ d ∈ ds, d < q) ∧ value q ds = n := by
  induction r generalizing n with
  | zero =>
    have h : n = 0 := by simp at hn; omega
    subst n
    exact ⟨[], rfl, by simp, rfl⟩
  | succ r ih =>
    have hd : n / q < q ^ r := by
      apply (Nat.div_lt_iff_lt_mul hq).2
      simpa [Nat.pow_succ, Nat.mul_comm] using hn
    obtain ⟨ds, hl, hb, hv⟩ := ih (n / q) hd
    refine ⟨n % q :: ds, by simp [hl], ?_, ?_⟩
    · intro d hm
      simp only [List.mem_cons] at hm
      rcases hm with he | hm
      · subst d; exact Nat.mod_lt n hq
      · exact hb d hm
    · simp [value, hv, Nat.mod_add_div]

/-- Appending a most significant digit changes the value by that digit times q^length. -/
theorem valueAppend (q d : Nat) (ds : List Nat) :
    value q (ds ++ [d]) = value q ds + d * q ^ ds.length := by
  induction ds with
  | nil => simp [value]
  | cons a as ih =>
    simp [value, ih, Nat.pow_succ, Nat.mul_add]
    rw [Nat.mul_comm q (d * q ^ as.length), Nat.mul_assoc]
    omega

/-- Truncating the highest digit gives exactly the smaller initial interval. -/
theorem truncatedHighest (q r n h : Nat) (hq : 0 < q)
    (hn : n < h * q ^ r) :
    ∃ ds : List Nat, ∃ d : Nat, ds.length = r ∧
      (∀ a ∈ ds, a < q) ∧ d < h ∧ value q (ds ++ [d]) = n := by
  have hp : 0 < q ^ r := Nat.pow_pos hq
  have hdiv : n / q ^ r < h := by
    exact (Nat.div_lt_iff_lt_mul hp).2 hn
  obtain ⟨ds, hl, hb, hv⟩ := radixDigits q r (n % q ^ r) hq (Nat.mod_lt n hp)
  refine ⟨ds, n / q ^ r, hl, hb, hdiv, ?_⟩
  rw [valueAppend, hl, hv, Nat.mul_comm (n / q ^ r), Nat.mod_add_div]

/-- The extra 1 in every digit's scheduled age gives positive birth-time increments. -/
theorem positiveAge (q j d : Nat) : 0 < 1 + d * q ^ j := by omega

/-- All smaller intermediate times exist when the final scheduled event exists. -/
theorem intermediateAge (tau a b horizon : Nat) (ha : 0 < a) (hb : 0 < b)
    (hh : tau + a + b ≤ horizon) : tau < tau + a ∧ tau + a < tau + a + b ∧
    tau + a ≤ horizon := by omega

/-- The early ages need only a chain of age-one births. -/
theorem earlyAge (s ell : Nat) (hs : 0 < s) (h : s ≤ ell) : s - 1 < ell := by omega

/-- The rank and the capacity count in the sharpened construction. -/
theorem birthDegreeBudget (Delta birth quota : Nat) (h : birth + quota ≤ Delta)
    (used : Nat) (hu : used ≤ quota) : birth + used ≤ Delta := by omega

theorem refinedBudget (Delta : Nat) (h : 4 ≤ Delta) :
    2 + (Delta - 2) = Delta ∧ 3 + (Delta - 3) = Delta := by omega

#print axioms radixDigits
#print axioms valueAppend
#print axioms truncatedHighest
#print axioms positiveAge
#print axioms intermediateAge
#print axioms earlyAge
#print axioms birthDegreeBudget
#print axioms refinedBudget

end RadixPort72
