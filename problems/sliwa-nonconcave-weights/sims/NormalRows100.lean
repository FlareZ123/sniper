import Std

/-! The integer support and finite-colouring component of the two-row
extension of the Araújo–Azevedo–Barbosa–Bezerra normal-sequence construction.
The ambient Banach-space analysis is separate. -/
namespace NormalRows100

def slot : Nat → Nat → Nat
  | 0, k => 2*k+1
  | n+1, k => 2*slot n k

theorem slot_pos (n k : Nat) : 0 < slot n k := by
  induction n with
  | zero => simp [slot]
  | succ n ih => simp only [slot]; omega

theorem slot_gt (n k : Nat) : n < slot n k := by
  induction n with
  | zero => exact slot_pos 0 k
  | succ n ih => simp only [slot]; omega

theorem slot_injective (n m k l : Nat) (h : slot n k = slot m l) :
    n = m ∧ k = l := by
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => simp [slot] at h; omega
    | succ m => simp only [slot] at h; omega
  | succ n ih =>
    cases m with
    | zero => simp only [slot] at h; omega
    | succ m =>
      simp only [slot] at h
      have he : slot n k = slot m l := by omega
      obtain ⟨hn,hk⟩ := ih m he
      exact ⟨congrArg Nat.succ hn,hk⟩

-- The old row comprises its label and all odd multiples of 2^n.
-- The extension borrows the next exponent's odd-multiple row.
def Row (n x : Nat) : Prop :=
  x = n ∨ (∃ k, x = slot n k) ∨ (∃ k, x = slot (n+1) k)

theorem row_conflict {m n x : Nat} (hmn : m < n)
    (hx : Row m x) (hy : Row n x) :
    n = m+1 ∨ (∃ k, n = slot m k) ∨ (∃ k, n = slot (m+1) k) := by
  rcases hx with hx | ⟨k,hx⟩ | ⟨k,hx⟩
  · rcases hy with hy | ⟨l,hy⟩ | ⟨l,hy⟩
    · omega
    · have h := slot_gt n l; omega
    · have h := slot_gt (n+1) l; omega
  · rcases hy with hy | ⟨l,hy⟩ | ⟨l,hy⟩
    · exact Or.inr (Or.inl ⟨k,hy.symm.trans hx⟩)
    · have he := (slot_injective m n k l (hx.symm.trans hy)).1; omega
    · have he := (slot_injective m (n+1) k l (hx.symm.trans hy)).1; omega
  · rcases hy with hy | ⟨l,hy⟩ | ⟨l,hy⟩
    · exact Or.inr (Or.inr ⟨k,hy.symm.trans hx⟩)
    · exact Or.inl (slot_injective (m+1) n k l (hx.symm.trans hy)).1.symm
    · have he := (slot_injective (m+1) (n+1) k l (hx.symm.trans hy)).1; omega

noncomputable def exponent (n : Nat) : Nat := by
  classical
  exact if h : ∃ r k, n = slot r k then Classical.choose h else 0

theorem exponent_slot (n k : Nat) : exponent (slot n k) = n := by
  classical
  have h : ∃ r j, slot n k = slot r j := ⟨n,k,rfl⟩
  unfold exponent
  rw [dite_eq_left h]
  obtain ⟨j,hj⟩ := Classical.choose_spec h
  exact (slot_injective n (Classical.choose h) k j hj).1.symm

theorem exponent_lt (n : Nat) (hn : 0 < n) : exponent n < n := by
  classical
  unfold exponent
  split
  next h =>
    obtain ⟨k,hk⟩ := Classical.choose_spec h
    have hh := slot_gt (Classical.choose h) k
    omega
  next h => exact hn

-- A conflict with an earlier label is one of at most three parents.
theorem conflict_parent {m n x : Nat} (hmn : m < n)
    (hx : Row m x) (hy : Row n x) :
    m = n-1 ∨ m = exponent n ∨ m = exponent n-1 := by
  rcases row_conflict hmn hx hy with h | ⟨k,h⟩ | ⟨k,h⟩
  · exact Or.inl (by omega)
  · exact Or.inr (Or.inl (by rw [h,exponent_slot]))
  · exact Or.inr (Or.inr (by rw [h,exponent_slot]; omega))

def pick (a b c : Fin 4) : Fin 4 :=
  if a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 then 0
  else if a ≠ 1 ∧ b ≠ 1 ∧ c ≠ 1 then 1
  else if a ≠ 2 ∧ b ≠ 2 ∧ c ≠ 2 then 2
  else 3

theorem pick_avoids (a b c : Fin 4) :
    pick a b c ≠ a ∧ pick a b c ≠ b ∧ pick a b c ≠ c := by
  revert a b c
  decide

noncomputable def color : (n : Nat) → Fin 4
  | 0 => 0
  | n+1 => pick (color n) (color (exponent (n+1))) (color (exponent (n+1)-1))
termination_by n => n
decreasing_by
  all_goals have h := exponent_lt (n+1) (by omega); omega

theorem color_avoids_parents (n : Nat) (hn : 0 < n) :
    color n ≠ color (n-1) ∧ color n ≠ color (exponent n) ∧
    color n ≠ color (exponent n-1) := by
  cases n with
  | zero => omega
  | succ n =>
    rw [color]
    simpa only [Nat.succ_sub_one] using
      pick_avoids (color n) (color (exponent (n+1))) (color (exponent (n+1)-1))

theorem different_color_of_overlap {m n x : Nat} (hmn : m < n)
    (hx : Row m x) (hy : Row n x) : color m ≠ color n := by
  have hp := color_avoids_parents n (by omega)
  rcases conflict_parent hmn hx hy with h | h | h
  · rw [h]; exact Ne.symm hp.1
  · rw [h]; exact Ne.symm hp.2.1
  · rw [h]; exact Ne.symm hp.2.2

def Unbounded (B : Nat → Prop) : Prop := ∀ M, ∃ n, M ≤ n ∧ B n

theorem finite_color_unbounded (B : Nat → Prop) (hB : Unbounded B)
    (c : Nat → Fin 4) : ∃ d : Fin 4, Unbounded (fun n => B n ∧ c n = d) := by
  classical
  apply Classical.byContradiction
  intro h
  have cutoff (d : Fin 4) : ∃ M, ∀ n, M ≤ n → B n → c n ≠ d := by
    have hd : ¬ Unbounded (fun n => B n ∧ c n = d) := fun hu => h ⟨d,hu⟩
    unfold Unbounded at hd
    obtain ⟨M,hM⟩ := Classical.not_forall.mp hd
    exact ⟨M,fun n hMn hBn hcn => hM ⟨n,hMn,hBn,hcn⟩⟩
  obtain ⟨M0,h0⟩ := cutoff 0
  obtain ⟨M1,h1⟩ := cutoff 1
  obtain ⟨M2,h2⟩ := cutoff 2
  obtain ⟨M3,h3⟩ := cutoff 3
  obtain ⟨n,hn,hBn⟩ := hB (M0+M1+M2+M3)
  have he : c n = 0 ∨ c n = 1 ∨ c n = 2 ∨ c n = 3 := by
    have hh : (c n).val = 0 ∨ (c n).val = 1 ∨ (c n).val = 2 ∨ (c n).val = 3 := by omega
    rcases hh with hh | hh | hh | hh
    · exact Or.inl (Fin.eq_of_val_eq hh)
    · exact Or.inr (Or.inl (Fin.eq_of_val_eq hh))
    · exact Or.inr (Or.inr (Or.inl (Fin.eq_of_val_eq hh)))
    · exact Or.inr (Or.inr (Or.inr (Fin.eq_of_val_eq hh)))
  rcases he with he | he | he | he
  · exact h0 n (by omega) hBn he
  · exact h1 n (by omega) hBn he
  · exact h2 n (by omega) hBn he
  · exact h3 n (by omega) hBn he

-- Full infinite independent-row extraction, not a finite sample.
theorem independent_rows (B : Nat → Prop) (hB : Unbounded B) :
    ∃ C : Nat → Prop, Unbounded C ∧ (∀ n, C n → B n) ∧
      (∀ m n, C m → C n → m < n → ∀ x, Row m x → ¬ Row n x) := by
  obtain ⟨d,hd⟩ := finite_color_unbounded B hB color
  refine ⟨fun n => B n ∧ color n = d,hd,fun n hn => hn.1,?_⟩
  intro m n hm hn hmn x hx hy
  exact different_color_of_overlap hmn hx hy (hm.2.trans hn.2.symm)

#print axioms slot_injective
#print axioms row_conflict
#print axioms conflict_parent
#print axioms pick_avoids
#print axioms color_avoids_parents
#print axioms finite_color_unbounded
#print axioms independent_rows

end NormalRows100
