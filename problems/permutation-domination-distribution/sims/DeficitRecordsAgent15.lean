import Std

namespace DeficitRecordsAgent15

def Edge (p : Nat → Nat) (i j : Nat) : Prop :=
  (i < j ∧ p j < p i) ∨ (j < i ∧ p i < p j)

def PrefixMax (p : Nat → Nat) (i : Nat) : Prop :=
  ∀ j, j < i → p j < p i

def SuffixMin (n : Nat) (p : Nat → Nat) (i : Nat) : Prop :=
  ∀ j, i < j → j < n → p i < p j

def InjectiveOn (n : Nat) (p : Nat → Nat) : Prop :=
  ∀ i j, i < n → j < n → p i = p j → i = j

theorem prefix_record_max (n : Nat) (p : Nat → Nat) (hi : InjectiveOn n p)
    (i : Nat) (hin : i < n) :
    ∃ j, j ≤ i ∧ PrefixMax p j ∧ (∀ t, t ≤ i → p t ≤ p j) := by
  induction i with
  | zero =>
    refine ⟨0, Nat.le_refl _, ?_, ?_⟩
    · intro t h; omega
    · intro t h
      have ht : t = 0 := by omega
      rw [ht]
      exact Nat.le_refl _
  | succ i ih =>
    obtain ⟨j, hj, hjr, hjm⟩ := ih (by omega)
    by_cases h : p j < p (i+1)
    · refine ⟨i+1, Nat.le_refl _, ?_, ?_⟩
      · intro t ht
        have ht' : t ≤ i := by omega
        exact Nat.lt_of_le_of_lt (hjm t ht') h
      · intro t ht
        by_cases ht' : t ≤ i
        · exact Nat.le_of_lt (Nat.lt_of_le_of_lt (hjm t ht') h)
        · have he : t = i+1 := by omega
          rw [he]
          exact Nat.le_refl _
    · refine ⟨j, by omega, hjr, ?_⟩
      intro t ht
      by_cases ht' : t ≤ i
      · exact hjm t ht'
      · have he : t = i+1 := by omega
        rw [he]
        omega

theorem prefix_dominates (n : Nat) (p : Nat → Nat) (hi : InjectiveOn n p)
    (i : Nat) (hin : i < n) :
    ∃ j, j < n ∧ PrefixMax p j ∧ (j = i ∨ Edge p i j) := by
  obtain ⟨j, hj, hjr, hjm⟩ := prefix_record_max n p hi i hin
  refine ⟨j, by omega, hjr, ?_⟩
  by_cases h : j = i
  · exact Or.inl h
  · apply Or.inr; apply Or.inr
    have hle := hjm i (Nat.le_refl _)
    have hne : p i ≠ p j := by
      intro he; exact h ((hi i j hin (by omega) he).symm)
    exact ⟨by omega, by omega⟩

theorem suffix_record_min (n : Nat) (p : Nat → Nat) (i : Nat) (hin : i < n) :
    ∃ j, i ≤ j ∧ j < n ∧ SuffixMin n p j ∧ (∀ t, i ≤ t → t < n → p j ≤ p t) := by
  suffices hh : ∀ d i, n - i = d → i < n →
      ∃ j, i ≤ j ∧ j < n ∧ SuffixMin n p j ∧ (∀ t, i ≤ t → t < n → p j ≤ p t) by
    exact hh (n-i) i rfl hin
  intro d
  induction d with
  | zero => intro i h hi; omega
  | succ d ih =>
    intro i he hi
    by_cases hlast : i+1 = n
    · refine ⟨i, Nat.le_refl _, hi, ?_, ?_⟩
      · intro t ht htn; omega
      · intro t ht htn
        have ht' : t = i := by omega
        rw [ht']
        exact Nat.le_refl _
    · obtain ⟨j, hj, hjn, hjr, hjm⟩ := ih (i+1) (by omega) (by omega)
      by_cases h : p i < p j
      · refine ⟨i, Nat.le_refl _, hi, ?_, ?_⟩
        · intro t ht htn
          exact Nat.lt_of_lt_of_le h (hjm t (by omega) htn)
        · intro t ht htn
          by_cases ht' : i = t
          · subst t; omega
          · exact Nat.le_of_lt (Nat.lt_of_lt_of_le h (hjm t (by omega) htn))
      · refine ⟨j, by omega, hjn, hjr, ?_⟩
        intro t ht htn
        by_cases ht' : i = t
        · subst t; omega
        · exact hjm t (by omega) htn

theorem suffix_dominates (n : Nat) (p : Nat → Nat) (hi : InjectiveOn n p)
    (i : Nat) (hin : i < n) :
    ∃ j, j < n ∧ SuffixMin n p j ∧ (j = i ∨ Edge p i j) := by
  obtain ⟨j, hj, hjn, hjr, hjm⟩ := suffix_record_min n p i hin
  refine ⟨j, hjn, hjr, ?_⟩
  by_cases h : j = i
  · exact Or.inl h
  · apply Or.inr; apply Or.inl
    have hle := hjm i (Nat.le_refl _) hin
    have hne : p i ≠ p j := by intro he; exact h ((hi i j hin hjn he).symm)
    exact ⟨by omega, by omega⟩

theorem both_records_isolated (n : Nat) (p : Nat → Nat) (i : Nat)
    (ha : PrefixMax p i) (hb : SuffixMin n p i) (j : Nat) (hjn : j < n) :
    ¬ Edge p i j := by
  intro h
  cases h with
  | inl h => have := hb j h.1 hjn; omega
  | inr h => have := ha j h.1; omega

theorem prefix_increasing (p : Nat → Nat) (i j : Nat) (hij : i < j)
    (hj : PrefixMax p j) : p i < p j := hj i hij

theorem suffix_increasing (n : Nat) (p : Nat → Nat) (i j : Nat) (hij : i < j)
    (hjn : j < n) (hi : SuffixMin n p i) : p i < p j := hi j hij hjn

#print axioms prefix_record_max
#print axioms prefix_dominates
#print axioms suffix_record_min
#print axioms suffix_dominates
#print axioms both_records_isolated
#print axioms prefix_increasing
#print axioms suffix_increasing
end DeficitRecordsAgent15
