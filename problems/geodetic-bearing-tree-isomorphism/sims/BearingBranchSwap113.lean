import Std

/-- In a one-sided exchange, the whole outgoing branch must match the
    incoming branch: it cannot occur among its own proper descendant branches. -/
theorem whole_branch_forced {α : Type} (size : α → Nat)
    {a b : α} {xs ys : List α}
    (h : (b :: xs).Perm (a :: ys))
    (small : ∀ y ∈ ys, size y < size b) : b = a := by
  have hb : b ∈ a :: ys := h.mem_iff.mp (by simp)
  rcases List.mem_cons.mp hb with he | hy
  · exact he
  · exact False.elim (Nat.lt_irrefl _ (small b hy))

/-- The same argument also cancels the matched whole branch. -/
theorem whole_branch_cancel {α : Type} (size : α → Nat)
    {a b : α} {xs ys : List α}
    (h : (b :: xs).Perm (a :: ys))
    (small : ∀ y ∈ ys, size y < size b) : b = a ∧ xs.Perm ys := by
  have e := whole_branch_forced size h small
  subst a
  exact ⟨rfl, h.cons_inv⟩

/-- An off-cycle root of positive depth cannot have a descendant branch
    reaching the half-cycle length under the bounded-height hypothesis. -/
theorem descendant_short (d H h z : Nat)
    (hd : 0 < d) (hH : H ≤ h) (hz : z + d ≤ H) : z < h := by omega

/-- The toward-cycle direction reaches beyond the half-cycle length. -/
theorem parent_long (d h : Nat) (hd : 0 < d) : h < d+h := by omega

/-- A deepest leaf behind an omitted endpoint exceeds the old height bound. -/
theorem deepest_endpoint_forced (h H k : Nat) (hk : k < h) :
    H < h + H - k := by omega

/-- A candidate cycle wholly in one root branch puts the opposite old
    endpoint strictly farther than the old maximum permitted height. -/
theorem midpoint_forced (h H d : Nat) (hh : H ≤ h) (hd : 0 < d) :
    H < h + d := by omega

#print axioms whole_branch_forced
#print axioms whole_branch_cancel
#print axioms descendant_short
#print axioms parent_long
#print axioms deepest_endpoint_forced
#print axioms midpoint_forced
