import Std

namespace RankBandsAgent29

-- A boundary at depth h separates ranks <= h from ranks > h.
def above (h r : Nat) : Prop := r <= h

def sameBand (B : Nat → Prop) (x y : Nat) : Prop :=
  ∀ h, B h → (above h x ↔ above h y)

theorem adjacent_same_band (B : Nat → Prop) (r : Nat) (h : ¬ B r) :
    sameBand B r (r+1) := by
  intro k hk
  unfold above
  have hne : k ≠ r := fun e => h (e ▸ hk)
  omega

theorem adjacent_boundary_changes_band (B : Nat → Prop) (r : Nat)
    (h : B r) : ¬ sameBand B r (r+1) := by
  intro hab
  have H := hab r h
  unfold above at H
  omega

-- A rank suffix truncated to its preceding band boundary is exact, with
-- one disjoint residual rank interval.
theorem prefix_split (r k a : Nat) (ha : a <= k) :
    (r <= k) ↔ ((r <= a) ∨ (a < r ∧ r <= k)) := by omega

theorem prefix_split_disjoint (r k a : Nat) :
    ¬ ((r <= a) ∧ (a < r ∧ r <= k)) := by omega

-- The localized grid only retains boundaries that are the predecessor of
-- an observed degree. The predecessor arithmetic needs no geometric claim.
def gridPred (k b s : Nat) : Nat := k - ((k+b-s) % b)

theorem pred_gap (k b s : Nat) (hb : 0 < b) :
    gridPred k b s <= k ∧ k - gridPred k b s < b := by
  unfold gridPred
  have h := Nat.mod_lt (k+b-s) hb
  omega

theorem pred_residue (k b s : Nat) (hb : 0 < b) (hs : s < b)
    (hp : 0 < gridPred k b s) : gridPred k b s % b = s := by
  unfold gridPred at *
  have he := Nat.mod_add_div (k+b-s) b
  have hm := Nat.mod_lt (k+b-s) hb
  have hh : k - (k+b-s)%b = s + b * ((k+b-s)/b - 1) := by
    have hd : 1 <= (k+b-s)/b := by
      by_cases hz : (k+b-s)/b = 0
      · simp [hz] at he
        omega
      · exact Nat.one_le_iff_ne_zero.mpr hz
    obtain ⟨d,hd'⟩ := Nat.exists_eq_add_of_le hd
    have he' : b * ((k+b-s)/b) = b + b*d := by rw [hd']; simp [Nat.mul_add]
    rw [he'] at he
    rw [hd']; simp
    omega
  rw [hh]
  simp [Nat.add_mod, Nat.mod_eq_of_lt hs]

-- A retained grid depth is paid by at most one shift.
theorem unique_shift (h b s t : Nat) (hs : h % b = s) (ht : h % b = t) : s = t := by omega

-- At a query, two lifetime objects of one row cannot both be active if
-- their intervals are disjoint.
theorem disjoint_lifetimes (l r l' r' j : Nat) (h : r < l' ∨ r' < l) :
    ¬ ((l <= j ∧ j <= r) ∧ (l' <= j ∧ j <= r')) := by omega

-- Three orthogonal threshold predicates select exactly the intersection.
theorem three_predicates {α : Type} (x : α) (s e a : α → Nat) (j k : Nat) :
    (s x <= j ∧ j <= e x ∧ a x <= k) ↔
    ((s x <= j ∧ j <= e x) ∧ a x <= k) := by simp [and_assoc]

-- Each change at a selected boundary starts at most two new lifetimes.
theorem lifetime_budget (steps : List (Nat × Nat))
    (h : ∀ s ∈ steps, s.1 <= 2*s.2) :
    (steps.map Prod.fst).sum <= 2*(steps.map Prod.snd).sum := by
  induction steps with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (by intro s hs; exact h s (by simp [hs]))
    simp at *
    omega

-- If the top member of a fixed sample recurs after a different member,
-- those two wires have alternated twice in the relative order.
theorem envelope_no_return (rank : Nat → Nat → Nat) (top : Nat → Nat)
    (S : Nat → Prop) (a b c : Nat) (hab : a < b) (hbc : b < c)
    (hmem : ∀ t, S (top t))
    (hmin : ∀ t u, S u → u ≠ top t → rank t (top t) < rank t u)
    (hs : ∀ i j u v w, u < v → v < w →
       ¬ (rank u i < rank u j ∧ rank v j < rank v i ∧ rank w i < rank w j))
    (hret : top a = top c) : top a = top b := by
  by_cases hneq : top a = top b
  · exact hneq
  · exfalso
    apply hs (top a) (top b) a b c hab hbc
    refine ⟨hmin a (top b) (hmem b) (Ne.symm hneq),
      hmin b (top a) (hmem a) hneq, ?_⟩
    rw [hret]
    exact hmin c (top b) (hmem b) (by rw [← hret]; exact Ne.symm hneq)

-- The shallow-level K_{s,t}-free window keeps at least s labels if the
-- chosen prefix has h >= 2s and loses at most floor(h/2) labels.
theorem window_survivors (h s exits : Nat) (hh : 2*s <= h)
    (he : 2*exits <= h) : s <= h-exits := by omega

#print axioms adjacent_same_band
#print axioms adjacent_boundary_changes_band
#print axioms prefix_split
#print axioms prefix_split_disjoint
#print axioms pred_gap
#print axioms pred_residue
#print axioms unique_shift
#print axioms disjoint_lifetimes
#print axioms three_predicates
#print axioms lifetime_budget
#print axioms envelope_no_return
#print axioms window_survivors

end RankBandsAgent29
