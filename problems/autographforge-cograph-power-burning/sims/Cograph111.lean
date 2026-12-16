import SlaterExact111

namespace Cograph111
open SlaterExact111

/-- Standard power domination: initial closed neighborhood, then zero forcing.
    Inductive derivations are equivalent to successful finite observation
    sequences: concatenate their premises, omitting redundant forces. -/
inductive Obs {V : Type} (adj : V → V → Prop) (s : V → Prop) : V → Prop
| seed {v} : s v → Obs adj s v
| neighbor {u v} : s u → adj u v → Obs adj s v
| force {u v} : Obs adj s u → adj u v →
    (∀ w, adj u w → w ≠ v → Obs adj s w) → Obs adj s v

def PD {V : Type} (adj : V → V → Prop) (s : V → Prop) := ∀ v, Obs adj s v

def One {V : Type} (adj : V → V → Prop) (v : V) := PD adj (· = v)

theorem obs_invariant {V : Type} {adj : V → V → Prop} {s Q : V → Prop}
    (hs : ∀ v, s v → Q v)
    (hn : ∀ u v, s u → adj u v → Q v)
    (hf : ∀ u v, Q u → adj u v → (∀ w, adj u w → w ≠ v → Q w) → Q v)
    {v : V} (h : Obs adj s v) : Q v := by
  induction h with
  | seed h => exact hs _ h
  | neighbor h ha => exact hn _ _ h ha
  | force h ha hrest ih ihr => exact hf _ _ ih ha ihr

/-- The vertex classes are one connected component A in a join child,
    the other components B of that child, and all other join children C.
    No A--B edges; every A--C and B--C edge. Internal edges arbitrary. -/
inductive V (A B C : Type)
| a : A → V A B C
| b : B → V A B C
| c : C → V A B C

def joinAdj {A B C : Type} (aa : A → A → Prop) (bb : B → B → Prop)
    (cc : C → C → Prop) : V A B C → V A B C → Prop
| .a x, .a y => aa x y
| .b x, .b y => bb x y
| .c x, .c y => cc x y
| .a _, .b _ | .b _, .a _ => False
| _, _ => True

variable {A B C : Type} {aa : A → A → Prop} {bb : B → B → Prop}
    {cc : C → C → Prop}

abbrev J := joinAdj aa bb cc

def inv (a0 : A) : V A B C → Prop
| .a a => Obs aa (· = a0) a
| .b b => One aa a0 ∧ ∀ b' : B, b' = b
| .c _ => True

/-- For nonempty B, a seed in A cannot observe a vertex of B unless all
    vertices of A can be observed internally and B is a singleton. -/
theorem join_invariant (a0 : A) (b0 : B) {v : V A B C}
    (h : Obs (joinAdj aa bb cc) (· = V.a a0) v) :
    inv (aa := aa) a0 v := by
  apply obs_invariant (Q := inv (aa := aa) a0) _ _ _ h
  · intro v hv
    subst v
    exact Obs.seed rfl
  · intro u v hu hv
    subst u
    cases v with
    | a a => exact Obs.neighbor (u := a0) rfl hv
    | b b => exact False.elim hv
    | c c => trivial
  · intro u v hu huv hr
    cases v with
    | c c => trivial
    | a a =>
      cases u with
      | a a' =>
        apply Obs.force hu huv
        intro w haw hne
        exact hr (.a w) haw (fun h => hne (V.a.inj h))
      | b b => exact False.elim huv
      | c c =>
        have hB := hr (.b b0) (by trivial) (by simp)
        exact hB.1 a
    | b b =>
      cases u with
      | a a => exact False.elim huv
      | b b' =>
        have he : b = b' := hu.2 b
        subst b
        exact hu
      | c c =>
        constructor
        · intro a
          exact hr (.a a) (by trivial) (by simp)
        · intro b'
          by_cases he : b' = b
          · exact he
          · have hB := hr (.b b') (by trivial) (fun h => he (V.b.inj h))
            exact (hB.2 b).symm

/-- Internal observation steps can be lifted because every C vertex is
    initially observed and there are no A--B edges. -/
theorem lift_obs (a0 a : A) (h : Obs aa (· = a0) a) :
    Obs (joinAdj aa bb cc) (· = V.a a0) (V.a a) := by
  induction h with
  | seed hs => exact Obs.seed (congrArg V.a hs)
  | neighbor hs ha => exact Obs.neighbor (u := V.a _) (congrArg V.a hs) ha
  | @force u v hu huv hr ihu ihr =>
    apply Obs.force (u := V.a u) (v := V.a v) ihu
    · exact huv
    intro w hw hne
    cases w with
    | a w => exact ihr w hw (fun h => hne (congrArg V.a h))
    | b w => exact False.elim hw
    | c w => exact Obs.neighbor (u := V.a a0) rfl (by trivial)

/-- Exact one-seed rule for the cotree join/union decomposition. -/
theorem join_one_iff (a0 : A) (b0 : B) (c0 : C) :
    One (joinAdj aa bb cc) (V.a a0) ↔ One aa a0 ∧ (∀ b : B, b = b0) := by
  constructor
  · intro h
    exact join_invariant a0 b0 (h (.b b0))
  · rintro ⟨hA,hB⟩
    intro v
    cases v with
    | a a => exact lift_obs a0 a (hA a)
    | c c => exact Obs.neighbor (u := V.a a0) rfl (by trivial)
    | b b =>
      apply Obs.force (u := V.c c0) (v := V.b b)
      · exact Obs.neighbor (u := V.a a0) rfl (by trivial)
      · trivial
      · intro w hw hne
        cases w with
        | a a => exact lift_obs a0 a (hA a)
        | c c => exact Obs.neighbor (u := V.a a0) rfl (by trivial)
        | b b' =>
          exact False.elim (hne (congrArg V.b ((hB b').trans (hB b).symm)))

/-- Every graph that is a nontrivial join has a two-vertex dominating set. -/
def binJoin {A C : Type} (aa : A → A → Prop) (cc : C → C → Prop) :
    Sum A C → Sum A C → Prop
| .inl a, .inl b => aa a b
| .inr a, .inr b => cc a b
| _, _ => True

theorem join_two_seeds (a0 : A) (c0 : C) :
    PD (binJoin aa cc) (fun v => v = .inl a0 ∨ v = .inr c0) := by
  intro v
  cases v with
  | inl a => exact Obs.neighbor (u := .inr c0) (Or.inr rfl) (by trivial)
  | inr c => exact Obs.neighbor (u := .inl a0) (Or.inl rfl) (by trivial)

theorem join_radius (a0 : A) (c0 : C) (v : Sum A C) :
    Reach (binJoin aa cc) 2 (.inl a0) v := by
  cases v with
  | inl a => exact .step (.step (.refl _) (by trivial : binJoin aa cc (.inl a0) (.inr c0))) (by trivial)
  | inr c => exact .wait (.step (.refl _) (by trivial))

theorem join_burns_three (a0 : A) (c0 : C) : BurnsIn (binJoin aa cc) 3 := by
  exact ⟨fun _ => .inl a0, fun v => ⟨⟨2, by decide⟩, join_radius a0 c0 v⟩⟩

/-- Every connected graph whose closed neighborhood misses at most one
    vertex has power domination number one; the missing vertex must have
    a neighbor, which is already observed. -/
theorem near_universal_one {W : Type} {adj : W → W → Prop} (v w : W)
    (h : ∀ x, x = w ∨ x = v ∨ adj v x)
    (hn : ∃ u, u ≠ w ∧ adj u w) : One adj v := by
  have hinit : ∀ x, x ≠ w → Obs adj (· = v) x := by
    intro x hx
    rcases h x with he | he | ha
    · exact False.elim (hx he)
    · exact Obs.seed he
    · exact Obs.neighbor (u := v) rfl ha
  intro x
  by_cases hx : x = w
  · subst x
    obtain ⟨u,hu,ha⟩ := hn
    exact Obs.force (hinit u hu) ha (fun y _ hy => hinit y hy)
  · exact hinit x hx

/-- Radius 0 and radius 1 are literally singleton and closed-neighborhood. -/
theorem reach_zero {W : Type} {adj : W → W → Prop} {u v : W}
    (h : Reach adj 0 u v) : u = v := by cases h; rfl

theorem reach_one {W : Type} {adj : W → W → Prop} {u v : W}
    (h : Reach adj 1 u v) : v = u ∨ adj u v := by
  cases h with
  | step h ha => have he := reach_zero h; subst_vars; exact Or.inr ha
  | wait h => exact Or.inl (reach_zero h).symm

theorem burns_two_iff {W : Type} {adj : W → W → Prop} :
    BurnsIn adj 2 ↔ ∃ v w : W, ∀ x, x = w ∨ x = v ∨ adj v x := by
  constructor
  · rintro ⟨ign,h⟩
    refine ⟨ign 1,ign 0,?_⟩
    intro x
    obtain ⟨i,hi⟩ := h x
    have he : i = 0 ∨ i = 1 := by
      have := i.isLt
      rcases Nat.eq_zero_or_pos i.val with hz | hp
      · exact Or.inl (Fin.ext hz)
      · exact Or.inr (Fin.ext (by omega))
    rcases he with he | he
    · subst i; exact Or.inl (reach_zero hi).symm
    · subst i; exact Or.inr (reach_one hi)
  · rintro ⟨v,w,h⟩
    let ign : Fin 2 → W := fun i => if i = 0 then w else v
    refine ⟨ign,?_⟩
    intro x
    rcases h x with he | he | ha
    · subst x; exact ⟨0, by simpa [ign] using (Reach.refl (adj := adj) w)⟩
    · subst x; exact ⟨1, by simpa [ign] using (Reach.wait (Reach.refl (adj := adj) v))⟩
    · exact ⟨1, by simpa [ign] using (Reach.step (Reach.refl (adj := adj) v) ha)⟩

/-- The actual touch-708 relation: on a nontrivial join, if it burns in k
    rounds, it has a power dominating seed set of cardinality at most k-1.
    The hypothesis of a nontrivial join is exactly what connected
    nontrivial cographs supply. -/
theorem join_pd_le_b_sub_one (a0 : A) (c0 : C) {k : Nat}
    (hb : BurnsIn (binJoin aa cc) k) :
    ∃ S : List (Sum A C), PD (binJoin aa cc) (· ∈ S) ∧ S.length + 1 ≤ k := by
  have hk : 2 ≤ k := by
    by_cases hn : 2 ≤ k
    · exact hn
    · exfalso
      have hk' : k = 0 ∨ k = 1 := by omega
      obtain ⟨ign,h⟩ := hb
      rcases hk' with he | he
      · subst k; obtain ⟨i,_⟩ := h (.inl a0); exact Nat.not_lt_zero _ i.isLt
      · subst k
        obtain ⟨i,hi⟩ := h (.inl a0)
        obtain ⟨j,hj⟩ := h (.inr c0)
        have hie : i = 0 := Fin.ext (by have := i.isLt; omega)
        have hje : j = 0 := Fin.ext (by have := j.isLt; omega)
        subst i j
        have hh : (Sum.inl a0 : Sum A C) = Sum.inr c0 := (reach_zero hi).symm.trans (reach_zero hj)
        cases hh
  by_cases h3 : 3 ≤ k
  · refine ⟨[.inl a0,.inr c0],?_,by simp; omega⟩
    intro v
    cases v with
    | inl a => exact Obs.neighbor (u := .inr c0) (by simp) (by trivial)
    | inr c => exact Obs.neighbor (u := .inl a0) (by simp) (by trivial)
  · have he : k = 2 := by omega
    subst k
    obtain ⟨v,w,hw⟩ := burns_two_iff.mp hb
    have hn : ∃ u, u ≠ w ∧ binJoin aa cc u w := by
      cases w with
      | inl a => exact ⟨.inr c0,by simp,by trivial⟩
      | inr c => exact ⟨.inl a0,by simp,by trivial⟩
    have hp := near_universal_one v w hw hn
    refine ⟨[v],?_,by simp⟩
    simpa [One,PD] using hp

#print axioms obs_invariant
#print axioms join_invariant
#print axioms lift_obs
#print axioms join_one_iff
#print axioms join_two_seeds
#print axioms join_radius
#print axioms join_burns_three
#print axioms near_universal_one
#print axioms burns_two_iff
#print axioms join_pd_le_b_sub_one

end Cograph111
