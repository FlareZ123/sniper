import Std

set_option linter.unusedVariables false
namespace MarkedJunction30

inductive Linked (M L : Nat) : Nat → Nat → Prop where
  | refl (a : Nat) (ha : a ≤ M) : Linked M L a a
  | step {a b : Nat} (ha : a ≤ M) (hb : b ≤ M)
      (h : b = a+L ∨ a = b+L ∨ b = a+L+1 ∨ a = b+L+1) : Linked M L a b
  | trans {a b c : Nat} : Linked M L a b → Linked M L b c → Linked M L a c

theorem linked_symm {M L a b : Nat} (h : Linked M L a b) : Linked M L b a := by
  induction h with
  | refl a ha => exact .refl a ha
  | step ha hb h =>
    apply Linked.step hb ha
    rcases h with h | h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr (Or.inr h))
    · exact Or.inr (Or.inr (Or.inl h))
  | trans _ _ ih1 ih2 => exact .trans ih2 ih1

theorem low (M L i : Nat) (hL : 2 ≤ L) (hM : 2*L-2 ≤ M)
    (hi : i ≤ L-2) : Linked M L 0 i := by
  induction i with
  | zero => exact .refl 0 (by omega)
  | succ i ih =>
    have h1 : Linked M L i (i+L+1) := .step (by omega) (by omega) (by omega)
    have h2 : Linked M L (i+L+1) (i+1) := .step (by omega) (by omega) (by omega)
    exact .trans (ih (by omega)) (.trans h1 h2)

theorem base (M L i : Nat) (hL : 2 ≤ L) (hM : 2*L-2 ≤ M)
    (hi : i ≤ 2*L-2) (hne : i ≠ L-1) : Linked M L 0 i := by
  by_cases h : i ≤ L-2
  · exact low M L i hL hM h
  · have h1 : Linked M L 0 (i-L) := low M L (i-L) hL hM (by omega)
    exact .trans h1 (.step (by omega) (by omega) (by omega))

theorem center (M L : Nat) (hL : 2 ≤ L) (hM : 2*L-1 ≤ M) :
    Linked M L 0 (L-1) := by
  have h0 := low M L (L-2) hL (by omega) (by omega)
  have h1 : Linked M L (L-2) (2*L-1) := .step (by omega) (by omega) (by omega)
  have h2 : Linked M L (2*L-1) (L-1) := .step (by omega) (by omega) (by omega)
  exact .trans h0 (.trans h1 h2)

theorem all_linked (M L i : Nat) (hL : 2 ≤ L) (hM : 2*L-1 ≤ M)
    (hi : i ≤ M) : Linked M L 0 i := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : i ≤ 2*L-2
    · by_cases h' : i = L-1
      · subst i; exact center M L hL hM
      · exact base M L i hL (by omega) h h'
    · have h0 : Linked M L 0 (i-L) := ih (i-L) (by omega) (by omega)
      exact .trans h0 (.step (by omega) hi (by omega))

theorem reflection (M L i : Nat) (hL : 2 ≤ L) (hM : 2*L-2 ≤ M)
    (hi : i ≤ M) : Linked M L i (M-i) := by
  by_cases h : M = 2*L-2
  · by_cases h' : i = L-1
    · have heq : M-i=i := by omega
      rw [heq]; exact .refl i hi
    · exact .trans (linked_symm (base M L i hL hM (by omega) h'))
        (base M L (M-i) hL hM (by omega) (by omega))
  · exact .trans (linked_symm (all_linked M L i hL (by omega) hi))
      (all_linked M L (M-i) hL (by omega) (by omega))

-- Common predecessor/successor for translating j by A+1.
theorem bridge_coords (s A j k : Nat) (hA : 1 ≤ A)
    (hj : j+A+1 ≤ s) (hk : A+1 ≤ k ∧ k ≤ s) :
    j+1 ≤ s ∧ k-A ≤ s ∧ j+A ≤ s ∧ k-1 ≤ s ∧
    (j+1)+A=j+A+1 ∧ (k-A)-1=k-(A+1) ∧
    (j+A+1)-1=j+A ∧ (k-(A+1))+A=k-1 := by omega

theorem low_end (h j k : Nat) (hj : j ≤ h) (hk : k ≤ h) (hne : j ≠ k) :
    j+k ≤ 2*h-1 := by omega

theorem high_end (s h j k : Nat) (hj : s-h ≤ j) (hk : s-h ≤ k)
    (hne : j ≠ k) (hh : h ≤ s) : 2*s-2*h+1 ≤ j+k := by omega

theorem unit_bound (a b e h g : Nat) (hb : b=a*h+e) (he : g+2 ≤ e)
    (hbound : b < (a+1)*(g+2)) : h ≤ g+1 := by
  by_cases hn : h ≤ g+1
  · exact hn
  · have hm := Nat.mul_le_mul_left a (show g+2 ≤ h by omega)
    rw [Nat.add_mul] at hbound
    simp at hbound
    omega

theorem central_window (a g s h : Nat) (hs : s=a+g) (ha : 2*g+4 ≤ a)
    (hh : h ≤ g+1) : 3*h+1 ≤ s ∧ 2*(a-g-1) ≤ 2*s-4*h+2 := by omega

theorem span_impossible (h e W k dt : Nat) (he : h < e)
    (hk : k*e ≤ W-1) (hd : dt ≤ k*h) (hw : 1 ≤ W)
    (htwo : 2*W ≤ dt) : False := by
  have hmul := Nat.mul_le_mul_left k (Nat.le_of_lt he)
  omega

end MarkedJunction30
