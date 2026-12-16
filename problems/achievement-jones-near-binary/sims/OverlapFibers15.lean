import Std

namespace OverlapFibers15

abbrev Selector := Nat → Bool
abbrev Word := List Bool

-- A finite word is an abstract address in the selected perfect subtree,
-- not necessarily an initial segment of the original selector of that length.
def address (b : Selector) : Nat → Word
  | 0 => []
  | n+1 => address b n ++ [b n]

@[simp] theorem address_length (b : Selector) (n : Nat) :
    (address b n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [address, ih]

structure Coding where
  len : Word → Nat
  bit : Word → Nat → Bool
  grows : ∀ w c, len w < len (w ++ [c])
  agrees : ∀ w c i, i < len w → bit (w ++ [c]) i = bit w i
  separates : ∀ w, ∃ i, i < len (w ++ [false]) ∧
    i < len (w ++ [true]) ∧ bit (w ++ [false]) i ≠ bit (w ++ [true]) i

namespace Coding

variable (T : Coding)

theorem address_len_ge (b : Selector) (n : Nat) : n ≤ T.len (address b n) := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    have h := T.grows (address b n) (b n)
    simpa [address] using (show n+1 ≤ T.len (address b n ++ [b n]) by omega)

theorem address_len_mono (b : Selector) {n m : Nat} (h : n ≤ m) :
    T.len (address b n) ≤ T.len (address b m) := by
  induction m with
  | zero =>
    have heq : n = 0 := by omega
    subst n
    exact Nat.le_refl _
  | succ m ih =>
    by_cases heq : n = m+1
    · subst n; exact Nat.le_refl _
    · have h' : n ≤ m := by omega
      have hm := ih h'
      have hg := T.grows (address b m) (b m)
      simp only [address]
      omega

theorem address_agree (b : Selector) {n m i : Nat} (hnm : n ≤ m)
    (hi : i < T.len (address b n)) :
    T.bit (address b m) i = T.bit (address b n) i := by
  induction m with
  | zero =>
    have heq : n = 0 := by omega
    subst n
    rfl
  | succ m ih =>
    by_cases h : n = m+1
    · subst n; rfl
    · have hnm' : n ≤ m := by omega
      have hm := T.address_len_mono b hnm'
      rw [address, T.agrees _ _ _ (by omega)]
      exact ih hnm'

def selected (b : Selector) : Selector := fun i => T.bit (address b (i+1)) i

theorem selected_agrees (b : Selector) (n i : Nat)
    (hi : i < T.len (address b n)) : T.selected b i = T.bit (address b n) i := by
  unfold selected
  by_cases h : n ≤ i+1
  · exact T.address_agree b h hi
  · have h' : i+1 ≤ n := by omega
    have g := T.address_len_ge b (i+1)
    exact (T.address_agree b h' (by omega)).symm

theorem selected_injective : Function.Injective T.selected := by
  intro a b hab
  have haddr : ∀ n, address a n = address b n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have hnext : a n = b n := by
        cases ha : a n <;> cases hb : b n <;> try rfl
        · obtain ⟨i, h0, h1, hd⟩ := T.separates (address a n)
          have hA := T.selected_agrees a (n+1) i (by simpa [address, ha] using h0)
          have hB := T.selected_agrees b (n+1) i (by simpa [address, hb, ← ih] using h1)
          rw [address, ha] at hA
          rw [address, hb, ← ih] at hB
          exact False.elim (hd (hA.symm.trans ((congrFun hab i).trans hB)))
        · obtain ⟨i, h0, h1, hd⟩ := T.separates (address a n)
          have hA := T.selected_agrees a (n+1) i (by simpa [address, ha] using h1)
          have hB := T.selected_agrees b (n+1) i (by simpa [address, hb, ← ih] using h0)
          rw [address, ha] at hA
          rw [address, hb, ← ih] at hB
          exact False.elim (hd (hB.symm.trans ((congrFun hab i).symm.trans hA)))
      simp [address, ih, hnext]
  funext n
  have hn := haddr (n+1)
  simp only [address, haddr n, List.append_cancel_left_eq, List.cons.injEq, and_true] at hn
  exact hn

-- Closedness in the prefix topology. No measure-theoretic assumptions here.
def PrefixClosed (P : Selector → Prop) : Prop :=
  ∀ s, (∀ n, ∃ t, P t ∧ ∀ i, i < n → t i = s i) → P s

def Witnessed (P : Selector → Prop) : Prop :=
  ∀ w, ∃ t, P t ∧ ∀ i, i < T.len w → t i = T.bit w i

theorem selected_good (P : Selector → Prop) (closed : PrefixClosed P)
    (witness : T.Witnessed P) (b : Selector) : P (T.selected b) := by
  apply closed
  intro n
  obtain ⟨t, ht, hprefix⟩ := witness (address b n)
  refine ⟨t, ht, ?_⟩
  intro i hi
  have hl := T.address_len_ge b n
  exact (hprefix i (by omega)).trans (T.selected_agrees b n i (by omega)).symm

theorem perfect_fiber (P : Selector → Prop) (closed : PrefixClosed P)
    (witness : T.Witnessed P) : ∃ f : Selector → Selector,
    Function.Injective f ∧ ∀ b, P (f b) :=
  ⟨T.selected, T.selected_injective, T.selected_good P closed witness⟩

#print axioms address_length
#print axioms address_len_ge
#print axioms address_agree
#print axioms selected_agrees
#print axioms selected_injective
#print axioms selected_good
#print axioms perfect_fiber

end Coding

end OverlapFibers15
