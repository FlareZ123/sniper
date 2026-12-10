import Std

namespace CappedSwitching27

abbrev Edge := Nat → Prop
abbrev Family := Edge → Prop

def disj (e f : Edge) : Prop := ∀ v, e v → ¬ f v
def covered (M : Family) (v : Nat) : Prop := ∃ e, M e ∧ e v
def matching (M : Family) : Prop := ∀ e f, M e → M f → e ≠ f → disj e f
def forward (M : Family) (e : Edge) (F : Family) : Family := fun f => (M f ∧ f ≠ e) ∨ F f
def reverse (N : Family) (e : Edge) : Family := fun f => (N f ∧ disj f e) ∨ f = e

theorem disj_sym {e f : Edge} (h : disj e f) : disj f e := by
  intro v hv he
  exact h v he hv

theorem old_new_disjoint {M F : Family} {e g f : Edge}
    (hm : matching M) (he : M e) (hg : M g) (hne : g ≠ e)
    (hf : F f)
    (hfree : ∀ f, F f → ∀ v, f v → ¬ e v → ¬ covered M v) : disj g f := by
  intro v hgv hfv
  by_cases hev : e v
  · exact hm g e hg he hne v hgv hev
  · exact hfree f hf v hfv hev ⟨g, hg, hgv⟩

theorem forward_matching {M F : Family} {e : Edge}
    (hm : matching M) (he : M e) (hfm : matching F)
    (hfree : ∀ f, F f → ∀ v, f v → ¬ e v → ¬ covered M v) :
    matching (forward M e F) := by
  intro g f hg hf hne
  rcases hg with ⟨hg, hge⟩ | hg <;> rcases hf with ⟨hf, hfe⟩ | hf
  · exact hm g f hg hf hne
  · exact old_new_disjoint hm he hg hge hf hfree
  · exact disj_sym (old_new_disjoint hm he hf hfe hg hfree)
  · exact hfm g f hg hf hne

theorem pivots_covered_iff {M F : Family} {e : Edge} {v : Nat}
    (hm : matching M) (he : M e) (hv : e v) :
    covered (forward M e F) v ↔ covered F v := by
  constructor
  · rintro ⟨f, hf, hfv⟩
    rcases hf with ⟨hf,hfe⟩ | hf
    · exact False.elim (hm f e hf he hfe v hfv hv)
    · exact ⟨f,hf,hfv⟩
  · rintro ⟨f,hf,hfv⟩
    exact ⟨f,Or.inr hf,hfv⟩

theorem reverse_forward {M F : Family} {e f : Edge}
    (hm : matching M) (he : M e)
    (hmeets : ∀ g, F g → ∃ v, g v ∧ e v) :
    reverse (forward M e F) e f ↔ M f := by
  constructor
  · rintro (⟨hf, hd⟩ | hfe)
    · rcases hf with ⟨hf,_⟩ | hf
      · exact hf
      · obtain ⟨v,hv,hev⟩ := hmeets f hf
        exact False.elim (hd v hv hev)
    · subst f
      exact he
  · intro hf
    by_cases hfe : f = e
    · exact Or.inr hfe
    · exact Or.inl ⟨Or.inl ⟨hf,hfe⟩,hm f e hf he hfe⟩

theorem reverse_matching {N : Family} {e : Edge} (hn : matching N) : matching (reverse N e) := by
  intro f g hf hg hne
  rcases hf with ⟨hf,hfd⟩ | hfe <;> rcases hg with ⟨hg,hgd⟩ | hge
  · exact hn f g hf hg hne
  · subst g
    exact hfd
  · subst f
    exact disj_sym hgd
  · exact False.elim (hne (hfe.trans hge.symm))

def linear (H : Family) : Prop := ∀ e f, H e → H f → e ≠ f → ∀ v w, e v → e w → f v → f w → v = w

theorem distinct_pivot_edges {H : Family} {e f : Edge} {v w : Nat}
    (hl : linear H) (he : H e) (hf : H f) (hne : e ≠ f)
    (hvw : v ≠ w) (hev : e v) (hew : e w) (hfv : f v) : ¬ f w := by
  intro hfw
  exact hvw (hl e f he hf hne v w hev hew hfv hfw)

theorem reverse_frees_nonpivot {H N : Family} {e f : Edge} {v w : Nat}
    (hl : linear H) (hn : matching N) (he : H e) (hf : H f)
    (hfn : N f) (hfe : f ≠ e) (hev : e v) (hfv : f v)
    (hfw : f w) (hwv : w ≠ v) : ¬ covered (reverse N e) w := by
  rintro ⟨g,hg,hgw⟩
  rcases hg with ⟨hgn,hgd⟩ | hge
  · by_cases hgf : g = f
    · subst g
      exact hgd v hfv hev
    · exact hn f g hfn hgn (Ne.symm hgf) w hfw hgw
  · subst g
    exact hwv (hl f e hf he hfe w v hfw hfv hgw hev)

theorem max_drop (a d r : Nat) (hr : r ≤ d) : max a d ≤ max a (d-r) + r := by
  simp only [Nat.max_def]
  split <;> split <;> omega

theorem square_cross_algebra (a b c d : Int) :
    a*b+c*d-c*b-a*d=(c-a)*(d-b) := by
  grind

#print axioms forward_matching
#print axioms pivots_covered_iff
#print axioms reverse_forward
#print axioms reverse_matching
#print axioms distinct_pivot_edges
#print axioms reverse_frees_nonpivot
#print axioms max_drop
#print axioms square_cross_algebra
end CappedSwitching27
