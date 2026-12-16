import Std

namespace Indicative79

-- Counts on a list of the underlying ground set.
def size (f : α → Bool) (xs : List α) : Nat := (xs.filter f).length

theorem size_three_le (xs : List α) (a b c : α → Bool)
    (h : ∀ x ∈ xs, (a x = true → b x = false ∧ c x = false) ∧
                     (b x = true → c x = false)) :
    size a xs + size b xs + size c xs ≤ xs.length := by
  induction xs with
  | nil => simp [size]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : ∀ y ∈ xs, (a y = true → b y = false ∧ c y = false) ∧
                        (b y = true → c y = false) := by
      intro y hy
      exact h y (by simp [hy])
    have hn := ih hs
    unfold size at *
    cases ha : a x <;> cases hb : b x <;> cases hc : c x <;>
      simp [ha,hb,hc] at hx ⊢ <;> omega

-- At the tight triple overlap, the three distinct small sides would be
-- pairwise disjoint, each of size r-1 inside a set of size 2r-1.
theorem no_disjoint_triple (xs : List α) (a b c : α → Bool) (r : Nat)
    (hr : 3 ≤ r) (ht : xs.length = 2*r-1)
    (ha : size a xs = r-1) (hb : size b xs = r-1) (hc : size c xs = r-1)
    (h : ∀ x ∈ xs, (a x = true → b x = false ∧ c x = false) ∧
                     (b x = true → c x = false)) : False := by
  have h' := size_three_le xs a b c h
  omega

-- A triangle's three cut changes cannot be exactly one, independent
-- of what the objects are. Three changes have just been excluded.
theorem even_changes [DecidableEq α] (a b c : α)
    (h : a = b ∨ b = c ∨ c = a) :
    ((decide (a ≠ b) ^^ decide (b ≠ c)) ^^ decide (c ≠ a)) = false := by
  rcases h with h | h | h
  · subst b; by_cases h : a = c <;> simp [h, Ne.symm]
  · subst c; by_cases h : a = b <;> simp [h, Ne.symm]
  · subst c; by_cases h : a = b <;> simp [h, Ne.symm]

theorem align_to_anchor (s : α → α → Bool) (o : α)
    (hs : ∀ i j, s i j = s j i)
    (ht : ∀ i j, (s o i ^^ s i j) ^^ s j o = false) :
    ∀ i j, (s o i ^^ s i j) ^^ s o j = false := by
  intro i j
  simpa only [hs j o] using ht i j

theorem exact_end_size (p a : Nat) (hl : p ≤ a-1) (ha : 1 ≤ a)
    (hu : a ≤ p+1) : a = p+1 := by omega

#print axioms size_three_le
#print axioms no_disjoint_triple
#print axioms even_changes
#print axioms align_to_anchor
#print axioms exact_end_size
end Indicative79
