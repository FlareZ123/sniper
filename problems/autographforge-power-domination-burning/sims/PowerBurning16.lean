import Std

namespace PowerBurning16

/-- The least set obtained by a domination step followed by zero forcing.
    On finite graphs this is exactly the finite power-domination process. -/
inductive Observed {V : Type} (adj : V → V → Prop) (seeds : V → Prop) : V → Prop
  | seed {v} : seeds v → Observed adj seeds v
  | neighbor {u v} : seeds u → adj u v → Observed adj seeds v
  | force {u v} : Observed adj seeds u → adj u v →
      (∀ w, adj u w → w ≠ v → Observed adj seeds w) → Observed adj seeds v

def Dominates {V : Type} (adj : V → V → Prop) (seeds : List V) : Prop :=
  ∀ v, Observed adj (fun w => w ∈ seeds) v

/-- A nonempty fort has no external vertex with exactly one neighbor in it. -/
def Fort {V : Type} (adj : V → V → Prop) (F : V → Prop) : Prop :=
  (∃ v, F v) ∧ ∀ u v, ¬ F u → F v → adj u v →
    ∃ w, F w ∧ adj u w ∧ w ≠ v

def Meets {V : Type} (adj : V → V → Prop) (F : V → Prop) (S : List V) : Prop :=
  ∃ u, u ∈ S ∧ (F u ∨ ∃ v, F v ∧ adj u v)

theorem fort_unobserved {V : Type} {adj : V → V → Prop} {F : V → Prop}
    {S : List V} (hf : Fort adj F) (hm : ¬ Meets adj F S)
    {v : V} (hv : Observed adj (fun w => w ∈ S) v) : ¬ F v := by
  induction hv with
  | @seed v hs => exact fun h => hm ⟨v, hs, Or.inl h⟩
  | @neighbor u v hs ha => exact fun h => hm ⟨u, hs, Or.inr ⟨v, h, ha⟩⟩
  | @force u v hu ha hrest ihu ihr =>
    intro hv
    obtain ⟨w, hw, haw, hne⟩ := hf.2 u v ihu hv ha
    exact ihr w haw hne hw

theorem must_meet_fort {V : Type} {adj : V → V → Prop} {F : V → Prop}
    {S : List V} (hf : Fort adj F) (hs : Dominates adj S) : Meets adj F S := by
  classical
  by_cases hm : Meets adj F S
  · exact hm
  · obtain ⟨v, hv⟩ := hf.1
    exact False.elim (fort_unobserved hf hm (hs v) hv)

/-- A label map separating the closed neighborhoods of n forts gives n seeds. -/
theorem labeled_fort_bound {V : Type} (adj : V → V → Prop) (n : Nat)
    (F : Fin n → V → Prop) (label : V → Option (Fin n))
    (hf : ∀ i, Fort adj (F i))
    (hl : ∀ i u, (F i u ∨ ∃ v, F i v ∧ adj u v) → label u = some i)
    (S : List V) (hs : Dominates adj S) : n ≤ S.length := by
  have sub : List.finRange n ⊆ S.filterMap label := by
    intro i _
    obtain ⟨u, hu, hN⟩ := must_meet_fort (hf i) hs
    exact List.mem_filterMap.mpr ⟨u, hu, hl i u hN⟩
  have hh := (List.nodup_finRange n).length_le_of_subset sub
  rw [List.length_finRange] at hh
  exact Nat.le_trans hh (List.length_filterMap_le label S)

/-- At most t edge steps; staying in place is allowed to express an upper bound. -/
inductive Reach {V : Type} (adj : V → V → Prop) : Nat → V → V → Prop
  | refl (v : V) : Reach adj 0 v v
  | step {t u v w} : Reach adj t u v → adj v w → Reach adj (t+1) u w
  | wait {t u v} : Reach adj t u v → Reach adj (t+1) u v

/-- The standard ball-cover characterization of graph burning in k rounds.
    An ignition at zero-based time i spreads at most k-1-i edges. -/
def BurnsIn {V : Type} (adj : V → V → Prop) (k : Nat) : Prop :=
  ∃ ign : Fin k → V, ∀ v, ∃ i : Fin k, Reach adj (k-1-i.val) (ign i) v

theorem center_burns {V : Type} (adj : V → V → Prop) (center : V) (r : Nat)
    (hr : ∀ v, Reach adj r center v) : BurnsIn adj (r+1) := by
  refine ⟨fun _ => center, fun v => ⟨⟨0, by omega⟩, ?_⟩⟩
  simpa using hr v

/-- The radius-two tree with n branches, two leaves per branch.
    none is the center, (i,0) a branch vertex, (i,1),(i,2) its leaves. -/
abbrev TreeV (n : Nat) := Option (Fin n × Fin 3)

def treeAdj {n : Nat} : TreeV n → TreeV n → Prop
  | none, none => False
  | none, some (_, j) => j = 0
  | some (_, j), none => j = 0
  | some (i,j), some (i',j') => i = i' ∧ ((j = 0 ∧ j' ≠ 0) ∨ (j ≠ 0 ∧ j' = 0))

def treeFort {n : Nat} (i : Fin n) : TreeV n → Prop
  | none => False
  | some (j,k) => i = j ∧ k ≠ 0

def treeLabel {n : Nat} : TreeV n → Option (Fin n)
  | none => none
  | some (i,_) => some i

theorem tree_fort {n : Nat} (i : Fin n) : Fort treeAdj (treeFort i) := by
  refine ⟨⟨some (i,1), by simp [treeFort]⟩, ?_⟩
  intro u v hu hv ha
  cases v with
  | none => simp [treeFort] at hv
  | some v =>
    rcases v with ⟨j,k⟩
    simp [treeFort] at hv
    rcases hv with ⟨hij,hk⟩
    subst j
    cases u with
    | none => exact False.elim (hk ha)
    | some u =>
      rcases u with ⟨j,l⟩
      simp [treeAdj,hk] at ha
      rcases ha with ⟨hij',hl⟩
      subst j
      subst l
      by_cases h : k = 1
      · subst k
        exact ⟨some (i,2), by simp [treeFort], by simp [treeAdj], by simp⟩
      · exact ⟨some (i,1), by simp [treeFort], by simp [treeAdj], by simpa [Ne, eq_comm] using h⟩

theorem tree_label {n : Nat} (i : Fin n) (u : TreeV n)
    (h : treeFort i u ∨ ∃ v, treeFort i v ∧ treeAdj u v) : treeLabel u = some i := by
  rcases h with h | ⟨v,hv,ha⟩
  · cases u with
    | none => simp [treeFort] at h
    | some u =>
      rcases u with ⟨j,k⟩
      simp [treeFort] at h
      simp [treeLabel,h.1]
  · cases v with
    | none => simp [treeFort] at hv
    | some v =>
      rcases v with ⟨j,k⟩
      simp [treeFort] at hv
      rcases hv with ⟨hij,hk⟩
      subst j
      cases u with
      | none => exact False.elim (hk ha)
      | some u =>
        rcases u with ⟨j,l⟩
        simp [treeAdj,hk] at ha
        simp [treeLabel,ha.1]

theorem tree_power_lower (n : Nat) (S : List (TreeV n))
    (h : Dominates treeAdj S) : n ≤ S.length :=
  labeled_fort_bound treeAdj n treeFort treeLabel tree_fort tree_label S h

theorem tree_radius_two (n : Nat) (v : TreeV n) : Reach treeAdj 2 none v := by
  cases v with
  | none => exact .wait (.wait (.refl none))
  | some v =>
    rcases v with ⟨i,j⟩
    by_cases h : j = 0
    · subst j
      exact .wait (.step (.refl none) (by simp [treeAdj]))
    · exact .step (.step (.refl none) (v := none) (w := some (i,0)) (by simp [treeAdj])) (by simp [treeAdj,h])

theorem tree_burn_three (n : Nat) : BurnsIn (@treeAdj n) 3 :=
  center_burns treeAdj none 2 (tree_radius_two n)

/-- Exact source counterexample at n=5 branches: burning <=3, every
    power dominating seed set has size >=5, so both 3b-5 and 2b-2 fail. -/
theorem source_counterexample : BurnsIn (@treeAdj 5) 3 ∧
    ∀ S : List (TreeV 5), Dominates treeAdj S → 5 ≤ S.length :=
  ⟨tree_burn_three 5, tree_power_lower 5⟩

/-- Source bounds are universally quantified over burning schedules. Since the
    right-hand sides increase with k, the usual minimum-burning-number statement
    is equivalent to these formulations on nonempty finite graphs. -/
def bound3 {V : Type} (adj : V → V → Prop) : Prop :=
  ∀ k, BurnsIn adj k → ∃ S : List V, Dominates adj S ∧ S.length + 5 ≤ 3*k

def bound2 {V : Type} (adj : V → V → Prop) : Prop :=
  ∀ k, BurnsIn adj k → ∃ S : List V, Dominates adj S ∧ S.length + 2 ≤ 2*k

theorem tree_symm {n : Nat} (u v : TreeV n) : treeAdj u v → treeAdj v u := by
  cases u <;> cases v <;> simp [treeAdj]
  all_goals grind

theorem tree_irrefl {n : Nat} (u : TreeV n) : ¬ treeAdj u u := by
  cases u <;> simp [treeAdj]

theorem refute_both : ¬ bound3 (@treeAdj 5) ∧ ¬ bound2 (@treeAdj 5) := by
  constructor
  · intro h
    obtain ⟨S,hs,hlen⟩ := h 3 (tree_burn_three 5)
    have hl := tree_power_lower 5 S hs
    omega
  · intro h
    obtain ⟨S,hs,hlen⟩ := h 3 (tree_burn_three 5)
    have hl := tree_power_lower 5 S hs
    omega

#print axioms refute_both
#print axioms fort_unobserved
#print axioms must_meet_fort
#print axioms labeled_fort_bound
#print axioms center_burns
#print axioms tree_fort
#print axioms tree_power_lower
#print axioms source_counterexample
end PowerBurning16
