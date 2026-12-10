import Lean

namespace Color77

/-- The successor permutation of the finite palette. -/
def cyc {k : Nat} (i : Fin k) : Fin k :=
  ⟨if i.val + 1 < k then i.val + 1 else 0, by
    split <;> omega⟩

theorem cyc_injective {k : Nat} {i j : Fin k} (h : cyc i = cyc j) : i = j := by
  apply Fin.ext
  have h' := congrArg Fin.val h
  simp only [cyc] at h'
  split at h' <;> split at h' <;> omega

/-- A nonempty proper subset of a cyclic palette has an outgoing edge. -/
theorem cyclic_boundary {k : Nat} (p : Fin k → Prop)
    (hne : ∃ i, p i) (hproper : ∃ i, ¬ p i) :
    ∃ i, p i ∧ ¬ p (cyc i) := by
  classical
  apply Classical.byContradiction
  intro h
  have step : ∀ i, p i → p (cyc i) := by
    intro i hi
    apply Classical.byContradiction
    intro hn
    exact h ⟨i, hi, hn⟩
  have mono : ∀ (b : Nat) (hb : b < k) (a : Fin k),
      a.val ≤ b → p a → p ⟨b,hb⟩ := by
    intro b
    induction b with
    | zero =>
      intro hb a hab ha
      have he : a = (⟨0,hb⟩ : Fin k) := Fin.ext (Nat.eq_zero_of_le_zero hab)
      exact he ▸ ha
    | succ b ih =>
      intro hb a hab ha
      by_cases he : a.val = b+1
      · have he' : a = (⟨b+1,hb⟩ : Fin k) := Fin.ext he
        exact he' ▸ ha
      · have hbk : b < k := by omega
        have prev : p (⟨b,hbk⟩ : Fin k) := ih hbk a (by omega) ha
        have hh := step ⟨b,hbk⟩ prev
        have hc : cyc (⟨b,hbk⟩ : Fin k) = ⟨b+1,hb⟩ := by
          apply Fin.ext
          simp [cyc, hb]
        exact hc ▸ hh
  obtain ⟨a,ha⟩ := hne
  obtain ⟨b,hb⟩ := hproper
  have hk : 0 < k := Nat.zero_lt_of_lt a.isLt
  have hal := a.isLt
  have hlast : k-1 < k := by omega
  have last : p (⟨k-1,hlast⟩ : Fin k) := mono (k-1) hlast a (by omega) ha
  have hzero : p (⟨0,hk⟩ : Fin k) := by
    have hs := step ⟨k-1,hlast⟩ last
    have hc : cyc (⟨k-1,hlast⟩ : Fin k) = ⟨0,hk⟩ := by
      apply Fin.ext
      have hh : ¬ (k-1+1 < k) := by omega
      simp [cyc, hh]
    exact hc ▸ hs
  exact hb (mono b.val b.isLt ⟨0,hk⟩ (Nat.zero_le _) hzero)

/-- A global dominating palette in a graph whose adjacent outside vertices
    cannot share a palette neighbor extends to a proper coloring of the graph.
    The analytic construction may prescribe distinct colors on the palette. -/
theorem global_palette_coloring {V : Type} {k : Nat}
    (adj : V → V → Prop) (d : Fin k → V)
    (symm : ∀ {u v}, adj u v → adj v u)
    (irrefl : ∀ v, ¬ adj v v)
    (common : ∀ u v i, adj u v → adj u (d i) → adj v (d i) → False)
    (hdom : ∀ v, (∀ i, d i ≠ v) → ∃ i, adj v (d i))
    (hcodom : ∀ v, (∀ i, d i ≠ v) → ∃ i, ¬ adj v (d i)) :
    ∃ f : V → Fin k, ∀ u v, adj u v → f u ≠ f v := by
  classical
  let valid : V → Fin k → Prop := fun v i =>
    d i = v ∨ ∃ j, adj v (d j) ∧ ¬ adj v (d i) ∧ i = cyc j
  have hex : ∀ v, ∃ i, valid v i := by
    intro v
    by_cases h : ∃ i, d i = v
    · obtain ⟨i,hi⟩ := h
      exact ⟨i, Or.inl hi⟩
    · have ho : ∀ i, d i ≠ v := fun i hi => h ⟨i,hi⟩
      obtain ⟨j,hj,hnext⟩ := cyclic_boundary (fun i => adj v (d i))
        (hdom v ho) (hcodom v ho)
      exact ⟨cyc j, Or.inr ⟨j,hj,hnext,rfl⟩⟩
  let f : V → Fin k := fun v => Classical.choose (hex v)
  have hv : ∀ v, valid v (f v) := fun v => Classical.choose_spec (hex v)
  refine ⟨f, ?_⟩
  intro u v huv heq
  have hu := hv u
  have hv' : valid v (f u) := heq.symm ▸ hv v
  rcases hu with hu | ⟨j,huj,hun,hji⟩
  · rcases hv' with hv' | ⟨l,hvl,hvn,hli⟩
    · have he : u = v := hu.symm.trans hv'
      exact irrefl u (he.symm ▸ huv)
    · exact hvn (by rw [hu]; exact symm huv)
  · rcases hv' with hv' | ⟨l,hvl,hvn,hli⟩
    · exact hun (by rw [hv']; exact huv)
    · have hjl : j = l := cyc_injective (hji.symm.trans hli)
      exact common u v j huv huj (hjl ▸ hvl)

/-- Exact source-class theorem: any restrained dominating set in a
    triangle-free graph yields a coloring with at most its own cardinality. -/
theorem restrained_coloring {V : Type} {k : Nat}
    (adj : V → V → Prop) (d : Fin k → V)
    (symm : ∀ {u v}, adj u v → adj v u)
    (irrefl : ∀ v, ¬ adj v v)
    (triangle_free : ∀ u v w, adj u v → adj u w → adj v w → False)
    (hdom : ∀ v, (∀ i, d i ≠ v) → ∃ i, adj v (d i))
    (hrest : ∀ v, (∀ i, d i ≠ v) → ∃ w, adj v w ∧ ∀ i, d i ≠ w) :
    ∃ f : V → Fin k, ∀ u v, adj u v → f u ≠ f v := by
  apply global_palette_coloring adj d symm irrefl
  · intro u v i
    exact triangle_free u v (d i)
  · exact hdom
  · intro v ho
    obtain ⟨w,hvw,hw⟩ := hrest v ho
    obtain ⟨i,hi⟩ := hdom w hw
    exact ⟨i, fun hv => triangle_free v w (d i) hvw hv hi⟩

#print axioms cyclic_boundary
#print axioms global_palette_coloring
#print axioms restrained_coloring
end Color77
