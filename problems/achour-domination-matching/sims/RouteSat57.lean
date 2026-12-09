import Std
namespace RouteSat57
def AtMostOne (owner : Nat → Nat) (f : Nat → Bool) : Prop :=
  ∀ x y, owner x = owner y → f x = true → f y = true → x = y
def Covers (edge : Nat → Nat → Prop) (f : Nat → Bool) : Prop :=
  ∀ x y, edge x y → f x = true ∨ f y = true
def Eligible (ok : Nat → Prop) (f : Nat → Bool) : Prop :=
  ∀ x, f x = true → ok x
def Enlarge (f g : Nat → Bool) : Prop :=
  ∀ x, f x = true → g x = true
def insert (f : Nat → Bool) (x : Nat) : Nat → Bool :=
  fun y => if y = x then true else f y
theorem insert_enlarge (f : Nat → Bool) (x : Nat) : Enlarge f (insert f x) := by
  intro y hy
  unfold insert
  split <;> simp_all
theorem insert_selected (f : Nat → Bool) (x : Nat) : insert f x x = true := by
  simp [insert]
theorem cover_mono (edge : Nat → Nat → Prop) (f g : Nat → Bool)
    (hf : Covers edge f) (hfg : Enlarge f g) : Covers edge g := by
  intro x y he
  rcases hf x y he with hx | hy
  · exact Or.inl (hfg x hx)
  · exact Or.inr (hfg y hy)
theorem insert_empty_group (owner : Nat → Nat) (f : Nat → Bool) (x : Nat)
    (hf : AtMostOne owner f)
    (empty : ∀ y, owner y = owner x → f y ≠ true) :
    AtMostOne owner (insert f x) := by
  intro y z ho hy hz
  by_cases ey : y = x
  · subst y
    by_cases ez : z = x
    · exact ez.symm
    · have hzf : f z = true := by simpa [insert, ez] using hz
      exact False.elim (empty z ho.symm hzf)
  · by_cases ez : z = x
    · subst z
      have hyf : f y = true := by simpa [insert, ey] using hy
      exact False.elim (empty y ho hyf)
    · exact hf y z ho (by simpa [insert, ey] using hy) (by simpa [insert, ez] using hz)
theorem insert_eligible (ok : Nat → Prop) (f : Nat → Bool) (x : Nat)
    (hf : Eligible ok f) (hx : ok x) : Eligible ok (insert f x) := by
  intro y hy
  by_cases e : y = x
  · simpa [e] using hx
  · exact hf y (by simpa [insert, e] using hy)
theorem complete_groups (owner : Nat → Nat) (ok : Nat → Prop)
    (edge : Nat → Nat → Prop) (cs : List Nat) (f : Nat → Bool)
    (ha : AtMostOne owner f) (hc : Covers edge f) (he : Eligible ok f)
    (hw : ∀ c ∈ cs, ∃ x, owner x = c ∧ ok x) :
    ∃ g : Nat → Bool, AtMostOne owner g ∧ Covers edge g ∧ Eligible ok g ∧
      Enlarge f g ∧ ∀ c ∈ cs, ∃ x, owner x = c ∧ g x = true := by
  induction cs generalizing f with
  | nil =>
    exact ⟨f, ha, hc, he, fun _ h => h, by simp⟩
  | cons c cs ih =>
    obtain ⟨g, ga, gc, ge, fg, gs⟩ := ih f ha hc he (by
      intro z hz
      exact hw z (List.mem_cons_of_mem _ hz))
    by_cases present : ∃ x, owner x = c ∧ g x = true
    · refine ⟨g, ga, gc, ge, fg, ?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact present
      · exact gs z hz
    · obtain ⟨x, hxc, hxo⟩ := hw c (by simp)
      have empty : ∀ y, owner y = owner x → g y ≠ true := by
        intro y hy ht
        exact present ⟨y, hy.trans hxc, ht⟩
      have gg := insert_enlarge g x
      refine ⟨insert g x, insert_empty_group owner g x ga empty,
        cover_mono edge g (insert g x) gc gg, insert_eligible ok g x ge hxo,
        fun y hy => gg y (fg y hy), ?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact ⟨x, hxc, insert_selected g x⟩
      · obtain ⟨y, hy, ht⟩ := gs z hz
        exact ⟨y, hy, gg y ht⟩
theorem component_cost (e v m t : Nat) (hc : e = v ∨ e + 1 = v)
    (hm : e ≤ m) (ht : t = m - e + v) : t = m ∨ t = m + 1 := by
  omega
theorem capacity_pseudoforest (e v selected : Nat) (he : e ≤ selected)
    (hv : selected ≤ v) (hc : v ≤ e + 1) : e = v ∨ e + 1 = v := by
  omega
#print axioms insert_enlarge
#print axioms cover_mono
#print axioms insert_empty_group
#print axioms insert_eligible
#print axioms complete_groups
#print axioms component_cost
#print axioms capacity_pseudoforest
end RouteSat57
