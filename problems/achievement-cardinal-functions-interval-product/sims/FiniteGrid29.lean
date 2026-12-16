import Std

def GridRep (Q L j p h : Nat) : Prop := p ≤ Q ∧ h < L ∧ j = p + Q*h

theorem grid_rep_cases (Q L j p h : Nat) (hq : 0 < Q) :
    GridRep Q L j p h ↔
      (p = j%Q ∧ h = j/Q ∧ h < L) ∨
      (p = Q ∧ j%Q = 0 ∧ h+1 = j/Q ∧ h < L) := by
  constructor
  · rintro ⟨hp, hh, hj⟩
    by_cases hlt : p < Q
    · left
      rw [hj, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt, Nat.add_mul_div_left _ _ hq, Nat.div_eq_of_lt hlt]
      simp [hh]
    · right
      have hpeq : p = Q := by omega
      subst p
      rw [hj, Nat.add_mul_mod_self_left, Nat.mod_self, Nat.add_mul_div_left _ _ hq, Nat.div_self hq]
      exact ⟨rfl, rfl, by omega, hh⟩
  · intro hcases
    rcases hcases with ⟨hp, hh, hlt⟩ | ⟨hp, hm, hh, hlt⟩
    · subst p
      subst h
      exact ⟨Nat.le_of_lt (Nat.mod_lt j hq), hlt, (Nat.mod_add_div j Q).symm⟩
    · subst p
      have hj := Nat.mod_add_div j Q
      rw [hm, ← hh, Nat.mul_succ] at hj
      exact ⟨Nat.le_refl Q, hlt, by omega⟩

theorem grid_quotient_lt (Q L j : Nat) (hq : 0 < Q) (hj : j < Q*L) : j/Q < L := by
  apply (Nat.div_lt_iff_lt_mul hq).2
  simpa [Nat.mul_comm] using hj

theorem grid_double_interior (Q L j : Nat) (hq : 0 < Q) (hL : 0 < L)
    (hj0 : 0 < j) (hj : j < Q*L) (hm : j%Q = 0) :
    GridRep Q L j 0 (j/Q) ∧ GridRep Q L j Q (j/Q-1) := by
  have hdiv := Nat.mod_add_div j Q
  have hpos : 0 < j/Q := by
    by_cases heq : j/Q = 0
    · simp [hm, heq] at hdiv
      omega
    · exact Nat.pos_of_ne_zero heq
  have hlt := grid_quotient_lt Q L j hq hj
  constructor
  · apply (grid_rep_cases Q L j 0 (j/Q) hq).2
    exact Or.inl ⟨hm.symm, rfl, hlt⟩
  · apply (grid_rep_cases Q L j Q (j/Q-1) hq).2
    exact Or.inr ⟨rfl, hm, by omega, by omega⟩

theorem grid_unique_nonmultiple (Q L j p h : Nat) (hq : 0 < Q) (hm : j%Q ≠ 0)
    (hr : GridRep Q L j p h) : p = j%Q ∧ h = j/Q := by
  rcases (grid_rep_cases Q L j p h hq).1 hr with ha | hb
  · exact ⟨ha.1, ha.2.1⟩
  · exact False.elim (hm hb.2.1)

#print axioms grid_rep_cases
#print axioms grid_quotient_lt
#print axioms grid_double_interior
#print axioms grid_unique_nonmultiple
