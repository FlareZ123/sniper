import Std.Tactic

def StarScore (n : Nat) : Prop := n = 0 ∨ (3 ≤ n ∧ n ≠ 5)

theorem starScore_iff_three_four (n : Nat) :
    StarScore n ↔ ∃ a b : Nat, n = 3 * a + 4 * b := by
  constructor
  · intro h
    rcases h with h0 | h
    · subst n
      exact ⟨0, 0, rfl⟩
    · rcases h with ⟨h3, h5⟩
      revert h3 h5
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro h3 h5
        by_cases h3eq : n = 3
        · subst n
          exact ⟨1, 0, rfl⟩
        by_cases h4eq : n = 4
        · subst n
          exact ⟨0, 1, rfl⟩
        by_cases h6eq : n = 6
        · subst n
          exact ⟨2, 0, rfl⟩
        by_cases h7eq : n = 7
        · subst n
          exact ⟨1, 1, rfl⟩
        by_cases h8eq : n = 8
        · subst n
          exact ⟨0, 2, rfl⟩
        have hn9 : 9 ≤ n := by omega
        have hprev3 : 3 ≤ n - 3 := by omega
        have hprev5 : n - 3 ≠ 5 := by omega
        obtain ⟨a, b, hab⟩ := ih (n - 3) (by omega) hprev3 hprev5
        refine ⟨a + 1, b, ?_⟩
        omega
  · rintro ⟨a, b, hab⟩
    subst n
    by_cases hzero : a + b = 0
    · have ha : a = 0 := by omega
      have hb : b = 0 := by omega
      subst a
      subst b
      exact Or.inl rfl
    · apply Or.inr
      constructor
      · omega
      · omega

#print axioms starScore_iff_three_four
