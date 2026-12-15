import Std

/-! Two universal finite arguments used in the nonsingleton cyclic proof.
    No tournament axioms are hidden in the arithmetic: the adjacent-window
    inequality and orbit hypotheses are explicit. -/
namespace PackedWindow22
universe u v
variable {I : Type u} {P : Type v}

def advance (next : I → I) : Nat → I → I
  | 0,i => i
  | n+1,i => advance next n (next i)

/-- A feasible full window and an insufficient short window force a packed
    barrier. If no such barrier exists, feasibility propagates around the
    whole cyclic orbit. -/
theorem packed_window (next : I → I) (full later : I → Nat) (k : Nat)
    (orbit : ∀ i j, ∃ n, advance next n i = j)
    (shift : ∀ i, later i ≤ full (next i))
    (hf : ∃ i, k ≤ full i) (hl : ∃ j, later j < k) :
    ∃ i, later i < k ∧ k ≤ full i := by
  apply Classical.byContradiction
  intro hnone
  have prop : ∀ i, k ≤ full i → k ≤ later i := by
    intro i hi
    apply Classical.byContradiction
    intro h
    exact hnone ⟨i,by omega,hi⟩
  have all : ∀ n i, k ≤ full i → k ≤ full (advance next n i) := by
    intro n
    induction n with
    | zero => intro i hi; exact hi
    | succ n ih =>
      intro i hi
      exact ih (next i) (Nat.le_trans (prop i hi) (shift i))
  obtain ⟨i,hi⟩ := hf
  obtain ⟨j,hj⟩ := hl
  obtain ⟨n,hn⟩ := orbit i j
  have h := all n i hi
  rw [hn] at h
  have h' := prop j h
  omega

inductive Walk (E : P → P → Prop) : P → P → Prop where
  | refl (a : P) : Walk E a a
  | tail {a b c : P} : Walk E a b → E b c → Walk E a c

/-- Raise capacity coordinates until the first feasible profile. An unchanged
    short window disjoint from the updated coordinate ensures that a newly
    feasible profile is still below the short-window threshold. -/
theorem first_feasible (step : P → P → Prop) (feasible low : P → Prop)
    (cross : ∀ p q, ¬feasible p → step p q → low q)
    {p q : P} (h : Walk step p q) (hp : low p) (hq : feasible q) :
    ∃ t, feasible t ∧ low t := by
  induction h with
  | refl => exact ⟨_,hq,hp⟩
  | @tail b c h e ih =>
    by_cases hb : feasible b
    · exact ih hb
    · exact ⟨c,hq,cross b c hb e⟩

/-- If an unchanged short sum was bounded by an infeasible full window,
    it stays strictly below the target after a one-coordinate increase. -/
theorem unchanged_short (k oldFull oldShort newShort : Nat)
    (infeasible : oldFull < k) (contained : oldShort ≤ oldFull)
    (unchanged : newShort = oldShort) : newShort < k := by omega

/-- The residual first block count is positive and fits its selected capacity. -/
theorem packed_residual (k later cap : Nat) (hlo : later < k)
    (hhi : k ≤ later+cap) : 1 ≤ k-later ∧ k-later ≤ cap ∧ k-later+later=k := by
  omega

/-- A nonempty proper forward-closed family excludes strong connectivity. -/
theorem closed_no_walk {step : P → P → Prop} (S : P → Prop)
    (keep : ∀ p q, S p → step p q → S q)
    {p q : P} (hp : S p) (hq : ¬S q) : ¬Walk step p q := by
  intro h
  have all : ∀ {a b}, Walk step a b → S a → S b := by
    intro a b h
    induction h with
    | refl => exact id
    | tail _ e ih => intro ha; exact keep _ _ (ih ha) e
  exact hq (all h hp)

#print axioms packed_window
#print axioms first_feasible
#print axioms unchanged_short
#print axioms packed_residual
#print axioms closed_no_walk
end PackedWindow22
