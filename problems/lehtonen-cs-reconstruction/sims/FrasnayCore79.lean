import Std

namespace Frasnay79

theorem invisible_counts {a b w l r : Nat} (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hw : 1 ≤ w) (hl : l ≤ a+w-2) (hr : r ≤ b+w-2)
    (hs : l+r+2 = a+b+w) : a ≤ l ∧ b ≤ r := by omega

theorem first_witness_counts {a b w : Nat} (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hw : 1 ≤ w) : (a-1)+(b+w-1)+2=a+b+w := by omega

theorem last_witness_counts {a b w : Nat} (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hw : 1 ≤ w) : (a+w-1)+(b-1)+2=a+b+w := by omega

theorem take_swap {α : Type} (L R : List α) (x y : α) (a : Nat)
    (h : a ≤ L.length) :
    (L ++ x :: y :: R).take a = (L ++ y :: x :: R).take a := by
  rw [List.take_append_of_le_length h, List.take_append_of_le_length h]

theorem reverse_take_swap {α : Type} (L R : List α) (x y : α) (b : Nat)
    (h : b ≤ R.length) :
    (L ++ x :: y :: R).reverse.take b = (L ++ y :: x :: R).reverse.take b := by
  simp only [List.reverse_append, List.reverse_cons, List.append_assoc]
  rw [List.take_append_of_le_length (by simpa using h), List.take_append_of_le_length (by simpa using h)]

theorem filtered_swap_invisible {α : Type} (L R : List α) (x y : α)
    (keep : α → Bool) (a b w : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) (hw : 1 ≤ w)
    (hl : L.length ≤ a+w-2) (hr : R.length ≤ b+w-2)
    (hs : ((L ++ x :: y :: R).filter keep).length = a+b+w) :
    let X := (L ++ x :: y :: R).filter keep
    let Y := (L ++ y :: x :: R).filter keep
    X.take a = Y.take a ∧ X.reverse.take b = Y.reverse.take b := by
  dsimp
  cases hx : keep x <;> cases hy : keep y
  · simp [hx,hy]
  · simp [hx,hy]
  · simp [hx,hy]
  · simp only [List.filter_append, List.filter_cons, hx, hy, ite_true, List.length_append, List.length_cons] at hs ⊢
    have hL : (L.filter keep).length ≤ a+w-2 := Nat.le_trans (List.length_filter_le _ _) hl
    have hR : (R.filter keep).length ≤ b+w-2 := Nat.le_trans (List.length_filter_le _ _) hr
    have h := invisible_counts ha hb hw hL hR (by omega)
    exact ⟨take_swap _ _ _ _ _ h.1, reverse_take_swap _ _ _ _ _ h.2⟩

#print axioms invisible_counts
#print axioms filtered_swap_invisible
#print axioms first_witness_counts
#print axioms last_witness_counts
end Frasnay79
