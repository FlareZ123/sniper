import Std

namespace PowerBurning75

abbrev V := Fin 5 × Fin 3

def Adj (u v : V) : Prop :=
  u ≠ v ∧ ((u.1 = v.1 ∧ (u.2 = 0 ∨ v.2 = 0)) ∨
    (u.2 = 0 ∧ v.2 = 0 ∧ (u.1 = 0 ∨ v.1 = 0)))
instance : DecidableRel Adj := fun u v => inferInstanceAs (Decidable
  (u ≠ v ∧ ((u.1 = v.1 ∧ (u.2 = 0 ∨ v.2 = 0)) ∨
    (u.2 = 0 ∧ v.2 = 0 ∧ (u.1 = 0 ∨ v.1 = 0)))))

def closed (u v : V) : Prop := u=v ∨ Adj u v
instance : DecidableRel closed := fun u v => inferInstanceAs (Decidable (u=v ∨ Adj u v))

def vertices : List V := (List.finRange 5).flatMap (fun a => (List.finRange 3).map (fun b => (a,b)))

theorem universe_mem (v : V) : v ∈ vertices := by
  rcases v with ⟨a,b⟩
  exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,List.mem_finRange b,rfl⟩⟩

theorem universe_nodup : vertices.Nodup := by decide

theorem universe_size : vertices.length=15 := by decide

theorem adj_symm (u v : V) (h : Adj u v) : Adj v u := by
  refine ⟨Ne.symm h.1,?_⟩
  rcases h.2 with ⟨h1,h2⟩ | ⟨h1,h2,h3⟩
  · exact Or.inl ⟨h1.symm,Or.symm h2⟩
  · exact Or.inr ⟨h2,h1,Or.symm h3⟩

theorem adj_irrefl (u : V) : ¬ Adj u u := fun h => h.1 rfl

-- A finite derivation in the ordinary power-domination process.
inductive Obs (S : List V) : V → Prop
| seed {v} : v ∈ S → Obs S v
| initial {u v} : u ∈ S → Adj u v → Obs S v
| force {u v} : Obs S u → Adj u v → (∀ w, Adj u w → w ≠ v → Obs S w) → Obs S v

def PDS (S : List V) : Prop := ∀ v, Obs S v

def PDLe (k : Nat) : Prop := ∃ S : List V, S.length ≤ k ∧ PDS S

-- Each private leaf can only be adjacent to its own hub.
theorem leaf_neighbor {u v : V} (hv : v.2 ≠ 0) (h : Adj u v) : u=(v.1,0) := by
  rcases h.2 with ⟨h1,h2⟩ | ⟨_,h2,_⟩
  · rcases h2 with h2 | h2
    · exact Prod.ext h1 h2
    · exact False.elim (hv h2)
  · exact False.elim (hv h2)

def twin (v : V) : V := (v.1, if v.2=1 then 2 else 1)

theorem twin_nonhub (v : V) : (twin v).2 ≠ 0 := by
  unfold twin
  split
  · change (2 : Fin 3) ≠ 0; decide
  · change (1 : Fin 3) ≠ 0; decide

theorem twin_ne (v : V) : twin v ≠ v := by
  intro h
  have e := congrArg Prod.snd h
  change (if v.2=1 then (2 : Fin 3) else 1)=v.2 at e
  split at e
  next h1 => rw [h1] at e; contradiction
  next h1 => exact h1 e.symm

theorem twin_adj {u v : V} (hv : v.2 ≠ 0) (h : Adj u v) : Adj u (twin v) := by
  have hu := leaf_neighbor hv h
  subst u
  refine ⟨?_,Or.inl ⟨rfl,Or.inl rfl⟩⟩
  intro e
  exact twin_nonhub v (congrArg Prod.snd e).symm

-- If the entire fiber is seed-free, neither of its two leaves can ever
-- be observed: an attempted first force sees the other unobserved leaf.
theorem no_leaf {S : List V} (g : Fin 5) (hs : ∀ u ∈ S, u.1 ≠ g)
    {v : V} (hv : Obs S v) : v.1=g → v.2≠0 → False := by
  induction hv with
  | seed hm => exact fun hg _ => hs _ hm hg
  | initial hm ha =>
    intro hg hleaf
    have he := leaf_neighbor hleaf ha
    exact hs _ hm (congrArg Prod.fst he |>.trans hg)
  | @force u v ho ha hall ihU ihAll =>
    intro hg hleaf
    exact ihAll (twin v) (twin_adj hleaf ha) (twin_ne v) hg (twin_nonhub v)

theorem every_group_seeded {S : List V} (h : PDS S) (g : Fin 5) : g ∈ S.map Prod.fst := by
  classical
  by_cases hn : g ∈ S.map Prod.fst
  · exact hn
  · exfalso
    have hs : ∀ u ∈ S, u.1 ≠ g := by
      intro u hu he
      exact hn (List.mem_map.mpr ⟨u,hu,he⟩)
    exact no_leaf g hs (h (g,1)) rfl (by change (1 : Fin 3) ≠ 0; decide)

theorem pds_lower {S : List V} (h : PDS S) : 5 ≤ S.length := by
  have sub : ∀ x ∈ List.finRange 5, x ∈ S.map Prod.fst := fun x _ => every_group_seeded h x
  have hh := List.Nodup.length_le_of_subset (List.nodup_finRange 5) sub
  simpa using hh

def hubs : List V := (List.finRange 5).map (fun a => (a,0))

theorem hubs_pds : PDS hubs := by
  intro v
  have hm : (v.1,0) ∈ hubs := List.mem_map.mpr ⟨v.1,List.mem_finRange v.1,rfl⟩
  by_cases hv : v.2=0
  · have e : (v.1,0)=v := Prod.ext rfl hv.symm
    exact Obs.seed (e ▸ hm)
  · apply Obs.initial hm
    refine ⟨?_,Or.inl ⟨rfl,Or.inl rfl⟩⟩
    intro e
    exact hv (congrArg Prod.snd e).symm

theorem exact_pd : PDLe 5 ∧ ∀ k < 5, ¬ PDLe k := by
  constructor
  · exact ⟨hubs,by decide,hubs_pds⟩
  · intro k hk h
    obtain ⟨S,hS,hP⟩ := h
    have := pds_lower hP
    omega

-- Standard graph metric balls, with a wait permitted at each step.
inductive Reach : Nat → V → V → Prop
| zero (u : V) : Reach 0 u u
| succ {r u v w} : Reach r u v → closed v w → Reach (r+1) u w

def BurnsIn (k : Nat) : Prop :=
  ∃ ign : Fin k → V, ∀ v, ∃ i : Fin k, Reach i.val (ign i) v

theorem reach0 {u v : V} (h : Reach 0 u v) : u=v := by cases h; rfl

theorem reach1 {u v : V} (h : Reach 1 u v) : closed u v := by
  cases h with
  | succ h0 h1 =>
    have he := reach0 h0
    subst_vars
    exact h1

theorem from_root (v : V) : Reach 2 (0,0) v := by
  apply Reach.succ (v := (v.1,0))
  · apply Reach.succ (Reach.zero (0,0))
    by_cases h : ((0,0) : V)=(v.1,0)
    · exact Or.inl h
    · exact Or.inr ⟨h,Or.inr ⟨rfl,rfl,Or.inl rfl⟩⟩
  · by_cases h : (v.1,0)=v
    · exact Or.inl h
    · exact Or.inr ⟨h,Or.inl ⟨rfl,Or.inl rfl⟩⟩

theorem burn3 : BurnsIn 3 := ⟨fun _ => (0,0), fun v => ⟨2,from_root v⟩⟩

-- Every closed one-ball misses at least two vertices: a finite literal
-- graph check, with no external decision procedure.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem miss_two (u : V) : ∃ v w : V, v≠w ∧ ¬closed u v ∧ ¬closed u w := by
  have h : ∀ a : Fin 5, ∀ b : Fin 3, ∃ c : Fin 5, ∃ d : Fin 3,
      ∃ e : Fin 5, ∃ f : Fin 3, (c,d)≠(e,f) ∧ ¬closed (a,b) (c,d) ∧ ¬closed (a,b) (e,f) := by decide
  obtain ⟨c,d,e,f,h1,h2,h3⟩ := h u.1 u.2
  exact ⟨(c,d),(e,f),h1,h2,h3⟩

theorem not_burn2 : ¬ BurnsIn 2 := by
  rintro ⟨ign,h⟩
  obtain ⟨v,w,hne,hv,hw⟩ := miss_two (ign 1)
  have he : ∀ x, ¬closed (ign 1) x → ign 0=x := by
    intro x hx
    obtain ⟨i,hi⟩ := h x
    have hc : i=0 ∨ i=1 := by
      have hh : ∀ j : Fin 2, j=0 ∨ j=1 := by decide
      exact hh i
    rcases hc with rfl | rfl
    · exact reach0 hi
    · exact False.elim (hx (reach1 hi))
  exact hne ((he v hv).symm.trans (he w hw))

theorem burns_mono {k l : Nat} (hkl : k ≤ l) (h : BurnsIn k) : BurnsIn l := by
  obtain ⟨ign,hi⟩ := h
  refine ⟨fun i => if h : i.val < k then ign ⟨i.val,h⟩ else (0,0),?_⟩
  intro v
  obtain ⟨i,hv⟩ := hi v
  refine ⟨⟨i.val,Nat.lt_of_lt_of_le i.isLt hkl⟩,?_⟩
  simp only [i.isLt, dite_true]
  exact hv

theorem exact_burning : BurnsIn 3 ∧ ∀ k < 3, ¬ BurnsIn k := by
  exact ⟨burn3, fun k hk h => not_burn2 (burns_mono (by omega) h)⟩

-- Full original counterexample: finite simple connected nontrivial graph,
-- power domination exactly 5 and burning exactly 3.
theorem original_counterexample : vertices.Nodup ∧ (∀ v : V, v ∈ vertices) ∧ vertices.length=15 ∧
    (∀ u v : V, Adj u v → Adj v u) ∧ (∀ v : V, ¬Adj v v) ∧ (∀ v : V, Reach 2 (0,0) v) ∧
    (PDLe 5 ∧ ∀ k < 5, ¬PDLe k) ∧ (BurnsIn 3 ∧ ∀ k < 3, ¬BurnsIn k) ∧ 3*3-5 < 5 :=
  ⟨universe_nodup,universe_mem,universe_size,adj_symm,adj_irrefl,from_root,exact_pd,exact_burning,by decide⟩

#print axioms no_leaf
#print axioms pds_lower
#print axioms hubs_pds
#print axioms exact_pd
#print axioms miss_two
#print axioms exact_burning
#print axioms original_counterexample
end PowerBurning75
