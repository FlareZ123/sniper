import Std.Tactic

set_option warningAsError true

namespace TerminalProjection85

/-- The residue of the next grade must be one of the previous two. -/
def Recurs {α : Type} (f : Nat → α) (D : Nat) : Prop :=
  ∀ t, 1 ≤ t → t+2 ≤ D → f (t+2) = f t ∨ f (t+2) = f (t+1)

theorem after_collision {α : Type} (f : Nat → α) (D j : Nat)
    (hr : Recurs f D) (hj : 1 ≤ j) (hc : f j = f (j+1)) :
    ∀ t, j ≤ t → t ≤ D → f t = f j := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro ht hD
    by_cases h0 : t = j
    · subst t
      rfl
    by_cases h1 : t = j+1
    · subst t
      exact hc.symm
    have hp : j ≤ t-2 := by omega
    have he : t-2+2=t := by omega
    have he' : t-2+1=t-1 := by omega
    have hh := hr (t-2) (by omega) (by omega)
    rw [he,he'] at hh
    rcases hh with hh | hh
    · exact hh.trans (ih (t-2) (by omega) hp (by omega))
    · exact hh.trans (ih (t-1) (by omega) (by omega) (by omega))

theorem before_collision {α : Type} (f : Nat → α) (D j : Nat)
    (hr : Recurs f D) (hd : ∀ t, 1 ≤ t → t < j → f t ≠ f (t+1)) :
    ∀ t, 1 ≤ t → t ≤ j → t ≤ D → f t = f (if t%2=1 then 1 else 2) := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro ht htj htD
    by_cases h1 : t=1
    · subst t
      rfl
    by_cases h2 : t=2
    · subst t
      rfl
    have h := hr (t-2) (by omega) (by omega)
    have he : t-2+2=t := by omega
    have he' : t-2+1=t-1 := by omega
    rw [he,he'] at h
    have hh : f t = f (t-2) := by
      rcases h with h | h
      · exact h
      · exfalso
        have hn := hd (t-1) (by omega) (by omega)
        have e : t-1+1=t := by omega
        rw [e] at hn
        exact hn h.symm
    have hi := ih (t-2) (by omega) (by omega) (by omega) (by omega)
    have hm : (t-2)%2=t%2 := by omega
    rw [hm] at hi
    exact hh.trans hi

def Class (j t : Nat) : Nat := if min j t % 2 = 1 then 1 else 2

/-- No collision is represented by j=D. -/
theorem cutoff_class {α : Type} (f : Nat → α) (D j : Nat)
    (hr : Recurs f D) (hj : 2 ≤ j) (hjD : j ≤ D)
    (hd : ∀ t, 1 ≤ t → t < j → f t ≠ f (t+1))
    (hc : j < D → f j = f (j+1)) :
    ∀ t, 1 ≤ t → t ≤ D → f t = f (Class j t) := by
  intro t ht htD
  by_cases h : t ≤ j
  · unfold Class
    rw [Nat.min_eq_right h]
    exact before_collision f D j hr hd t ht h htD
  · unfold Class
    rw [Nat.min_eq_left (by omega : j ≤ t)]
    exact (after_collision f D j hr (by omega) (hc (by omega)) t (by omega) htD).trans
      (before_collision f D j hr hd j (by omega) (by omega) hjD)

theorem class_eq_iff {α : Type} (f : Nat → α) (D j : Nat)
    (h12 : f 1 ≠ f 2) (h : ∀ t, 1 ≤ t → t ≤ D → f t = f (Class j t))
    (u v : Nat) (hu : 1 ≤ u) (hv : 1 ≤ v) (huD : u ≤ D) (hvD : v ≤ D) :
    f u = f v ↔ Class j u = Class j v := by
  rw [h u hu huD, h v hv hvD]
  have h21 : f 2 ≠ f 1 := fun h => h12 h.symm
  unfold Class
  split <;> split <;> simp_all

/-- A pure word at the earlier grade propagates purity to later grades.
If both are pure, equality of ordered residues identifies those grades.
If the earlier word is mixed, its unordered pair contains the later residue. -/
theorem next_residue {α : Type} (a b c : α) (pureLow pureHigh : Prop)
    (hp : pureLow → pureHigh)
    (hd : pureLow → pureHigh → a=c)
    (hm : ¬ pureLow → c=a ∨ c=b) : c=a ∨ c=b := by
  by_cases h : pureLow
  · exact Or.inl (hd h (hp h)).symm
  · exact hm h

/-- Three consecutive exact projection minima in a primary fiber. -/
theorem triple_middle {α : Type} (a b c : α) (pa pb pc : Prop)
    (hab : a ≠ b) (pab : pa → pb) (pbc : pb → pc)
    (ordab : pa → pb → a=b) (ordbc : pb → pc → b=c)
    (mixab : ¬ pa → ¬ pb → a=c) :
    ¬ pa ∧ (pb ↔ b=c) ∧ (¬ pb ↔ a=c) := by
  have hna : ¬ pa := fun h => hab (ordab h (pab h))
  have he : pb → b=c := fun h => ordbc h (pbc h)
  have hne : ¬ pb → a=c := fun h => mixab hna h
  refine ⟨hna, ⟨he, ?_⟩, ⟨hne, ?_⟩⟩
  · intro h
    by_cases hn : pb
    · exact hn
    · exact False.elim (hab ((hne hn).trans h.symm))
  · intro h hp
    exact hab (h.trans (he hp).symm)

/-- At the last possible early-to-tail transition, the high endpoint
cannot be mixed: its pair has equal residues, unlike the low pair. -/
theorem high_forced_pure {α : Type} (a b c e : α) (p : Prop)
    (hab : a ≠ b) (hc : c=a) (he : e=c)
    (h : ¬ p → ((a=c ∧ b=e) ∨ (a=e ∧ b=c))) : p := by
  by_cases hn : p
  · exact hn
  · exfalso
    rcases h hn with h | h
    · exact hab (hc.symm.trans (he.symm.trans h.2.symm))
    · exact hab (hc.symm.trans h.2.symm)

/-- Once an adjacent pair of identical traces shares its middle eigenvalue,
its other eigenvalue must be the same. -/
theorem common_label_trace (f : Nat → Int) (inj : Function.Injective f)
    (a b c : Nat) (h : f a + f b = f b + f c) : a=c := by
  apply inj
  omega

/-- The three-cell trace contradiction with exact missing minima 1,2,3. -/
theorem first_triple_trace (f : Nat → Int) (inj : Function.Injective f)
    (u v : Nat) (hv : 1 ≤ v) (hv2 : v ≤ u+1)
    (hmid : f 1+f 2=f 2+f u) (hhigh : f 1+f 2=f v+f 3) : False := by
  have he : u=1 := (common_label_trace f inj 1 2 u hmid).symm
  have hv' : v=1 ∨ v=2 := by omega
  rcases hv' with hv' | hv'
  · subst v
    have h : f 2=f 3 := by omega
    have := inj h
    omega
  · subst v
    have h : f 1=f 3 := by omega
    have := inj h
    omega

/-- The all-unit two-primary threshold cube realizes all possible early
collision grades; the one-unit cube realizes the final one. -/
theorem collision_index (r j : Nat) (hj : 2 ≤ j) (hjd : j < r+4) :
    (∃ l, l ≤ r ∧ j=2+l) ∨ j=r+3 := by
  by_cases h : j ≤ r+2
  · exact Or.inl ⟨j-2, by omega, by omega⟩
  · exact Or.inr (by omega)

#print axioms after_collision
#print axioms before_collision
#print axioms cutoff_class
#print axioms class_eq_iff
#print axioms next_residue
#print axioms triple_middle
#print axioms high_forced_pure
#print axioms common_label_trace
#print axioms first_triple_trace
#print axioms collision_index

end TerminalProjection85
