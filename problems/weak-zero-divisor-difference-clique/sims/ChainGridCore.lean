import Std

namespace ChainGridCore

theorem selected_pair_compatible {P : Type} (leP : P → P → Prop)
    (bar : P → P) (w r : P → Nat) (sel : P → Prop)
    (inv : ∀ x, bar (bar x) = x)
    (mw : ∀ x y, leP x y → w x ≤ w y)
    (mr : ∀ x y, leP x y → r x ≤ r y)
    (er : ∀ x y, leP x y → r x = r y → x = y)
    (winW : ∀ x, sel x → w (bar x) ≤ w x)
    (winR : ∀ x, sel x → w x = w (bar x) → r (bar x) ≤ r x)
    (unique : ∀ x, x ≠ bar x → sel x → ¬ sel (bar x))
    (x y : P) (hx : sel x) (hy : sel y) (hne : x ≠ y) :
    ¬ (leP x (bar y) ∧ leP y (bar x)) := by
  intro h
  have hw1 := winW x hx
  have hw2 := winW y hy
  have hw3 := mw x (bar y) h.1
  have hw4 := mw y (bar x) h.2
  have hxe : w x = w (bar x) := by omega
  have hye : w y = w (bar y) := by omega
  have hr1 := winR x hx hxe
  have hr2 := winR y hy hye
  have hr3 := mr x (bar y) h.1
  have hr4 := mr y (bar x) h.2
  have he : x = bar y := er x (bar y) h.1 (by omega)
  have he' : bar x = y := by rw [he, inv]
  have hne' : x ≠ bar x := by rw [he']; exact hne
  have hy' : sel (bar x) := by rw [he']; exact hy
  exact unique x hne' hx hy'

theorem no_alternating (a b c d k : Nat)
    (e1 : a + c > k) (e2 : b + d > k)
    (n1 : a + d ≤ k) (n2 : b + c ≤ k) : False := by omega

theorem high_overlap (a b k : Nat) (ha : 2*a > k) (hb : 2*b > k) : a+b > k := by omega

theorem odd_high_compatible (m b : Nat) (hb : b ≤ m) : (m+1)+b ≤ 2*m+1 := by omega

theorem even_high_excludes_top (m a : Nat) (ha : 2*a > 2*m) : a+m > 2*m := by omega

theorem full_axis_adjacent (a k : Nat) (ha : a > 0) : a+k>k := by omega

theorem four_clique_cover_gap (m : Nat) (hm : 2 ≤ m) :
    4*m*(m-1) < (2*m+1)*(2*m-2) := by
  obtain ⟨u, rfl⟩ : ∃ u, m = u+2 := ⟨m-2, by omega⟩
  grind

#print axioms selected_pair_compatible
#print axioms no_alternating
#print axioms high_overlap
#print axioms odd_high_compatible
#print axioms even_high_excludes_top
#print axioms full_axis_adjacent
#print axioms four_clique_cover_gap
end ChainGridCore
