import Burning26

namespace Cap26
open Burning26

abbrev Base (V : Type) (m : Nat) := Sum V (Fin m)
abbrev Expanded (V : Type) (m : Nat) := Sum V (Fin m × Fin 9)

def baseAdj {V : Type} {m : Nat} (a : V -> V -> Prop) (par : Fin m -> V) :
    Base V m -> Base V m -> Prop
  | .inl u, .inl v => a u v
  | .inl u, .inr i => u = par i
  | .inr i, .inl u => u = par i
  | .inr _, .inr _ => False

def edges : List (Nat × Nat) :=
  [(0,2),(0,4),(1,3),(1,5),(2,3),(2,6),(3,7),(4,5),(4,6),(5,7),(6,7),(0,8),(1,8)]

def capAdj (u v : Fin 9) : Prop :=
  (edges.contains (u.val,v.val) || edges.contains (v.val,u.val)) = true

instance (u v : Fin 9) : Decidable (capAdj u v) := by unfold capAdj; infer_instance

def extAdj {V : Type} {m : Nat} (a : V -> V -> Prop) (par : Fin m -> V) :
    Expanded V m -> Expanded V m -> Prop
  | .inl u, .inl v => a u v
  | .inl u, .inr (i,j) => u = par i ∧ j = 8
  | .inr (i,j), .inl u => u = par i ∧ j = 8
  | .inr (i,j), .inr (i',j') => i = i' ∧ capAdj j j'

def embed {V : Type} {m : Nat} : Base V m -> Expanded V m
  | .inl u => .inl u
  | .inr i => .inr (i,8)

def project {V : Type} {m : Nat} : Expanded V m -> Base V m
  | .inl u => .inl u
  | .inr (i,_) => .inr i

@[simp] theorem project_embed {V : Type} {m : Nat} (v : Base V m) :
    project (embed v) = v := by cases v <;> rfl

theorem embed_injective {V : Type} {m : Nat} {u v : Base V m} (h : embed u = embed v) : u = v := by
  simpa using congrArg project h

theorem core_adj_embed {V : Type} {m : Nat} (a : V -> V -> Prop) (par : Fin m -> V)
    (u : V) (v : Base V m) : extAdj a par (.inl u) (embed v) ↔ baseAdj a par (.inl u) v := by
  cases v <;> simp [embed,extAdj,baseAdj]

theorem core_neighbor_image {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {u : V} {v : Expanded V m} (h : extAdj a par (.inl u) v) : embed (project v) = v := by
  cases v with
  | inl v => rfl
  | inr v => rcases v with ⟨i,j⟩; simp [extAdj] at h; simp [project,embed,h.2]

theorem embed_adj {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {u v : Base V m} (h : baseAdj a par u v) : extAdj a par (embed u) (embed v) := by
  cases u <;> cases v <;> simp [baseAdj,extAdj,embed] at h ⊢ <;> assumption

/-- The nonport cube vertices form a fort, and the nine possible singleton
    seeds have literal residual forts. All certificates below are checked
    by ordinary kernel reduction over Fin 9. -/
def nonport (j : Fin 9) : Prop := j ≠ 8

def residualList (s : Fin 9) : List Nat :=
  match s.val with
  | 0 => [3,5,6,7]
  | 1 => [2,4,6,7]
  | 2 => [1,4,5,7,8]
  | 3 => [0,4,5,6,8]
  | 4 => [1,2,3,7,8]
  | 5 => [0,2,3,6,8]
  | 6 => [0,1,3,5]
  | 7 => [0,1,2,4]
  | _ => [2,3,4,5,6,7]

def res (s j : Fin 9) : Prop := j.val ∈ residualList s
instance (s j : Fin 9) : Decidable (res s j) := by unfold res; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem res_fort (s : Fin 9) : Fort capAdj (res s) := by
  have h : forall s : Fin 9, (∃ j, res s j) ∧
    forall u v : Fin 9, ¬ res s u -> res s v -> capAdj u v ->
       ∃ w : Fin 9, res s w ∧ capAdj u w ∧ w ≠ v := by decide
  exact h s

set_option maxRecDepth 10000 in
theorem res_seed (s : Fin 9) : ¬ res s s := by
  have h : forall s : Fin 9, ¬ res s s := by decide
  exact h s

set_option maxRecDepth 10000 in
theorem res_neighbor (s j : Fin 9) (h : capAdj s j) : ¬ res s j := by
  have h' : forall s j : Fin 9, capAdj s j -> ¬ res s j := by decide
  exact h' s j h

set_option maxRecDepth 10000 in
theorem nonport_fort : Fort capAdj nonport := by
  have h : (∃ j : Fin 9, j ≠ 8) ∧ forall u v : Fin 9, ¬ (u ≠ 8) -> v ≠ 8 ->
      capAdj u v -> ∃ w : Fin 9, w ≠ 8 ∧ capAdj u w ∧ w ≠ v := by decide
  exact h

set_option maxRecDepth 10000 in
theorem res_port_iff (s : Fin 9) : res s 8 ↔ (s=2 ∨ s=3 ∨ s=4 ∨ s=5) := by
  have h : forall s : Fin 9, res s 8 ↔ (s=2 ∨ s=3 ∨ s=4 ∨ s=5) := by decide
  exact h s

def localSet {V : Type} {m : Nat} (i : Fin m) (R : Fin 9 -> Prop) : Expanded V m -> Prop
  | .inl _ => False
  | .inr (k,j) => k = i ∧ R j

theorem local_fort {V : Type} {m : Nat} (a : V -> V -> Prop) (par : Fin m -> V)
    (i : Fin m) (R : Fin 9 -> Prop) (hf : Fort capAdj R) (hp : ¬ R 8) :
    Fort (extAdj a par) (localSet i R) := by
  constructor
  · obtain ⟨j,hj⟩ := hf.1; exact ⟨.inr (i,j), rfl, hj⟩
  · intro u v hu hv ha
    cases v with
    | inl v => exact False.elim hv
    | inr v =>
      rcases v with ⟨k,j⟩
      change k = i ∧ R j at hv
      obtain ⟨he,hj⟩ := hv; subst k
      cases u with
      | inl u =>
        change u=par i ∧ j=8 at ha
        exact False.elim (hp (ha.2 ▸ hj))
      | inr u =>
        rcases u with ⟨k,l⟩
        change k=i ∧ capAdj l j at ha
        obtain ⟨hk,he⟩ := ha; subst k
        have hl : ¬ R l := fun h => hu ⟨rfl,h⟩
        obtain ⟨w,hw,haw,hne⟩ := hf.2 l j hl hj he
        refine ⟨.inr (i,w), ⟨rfl,hw⟩, ⟨rfl,haw⟩, ?_⟩
        intro hh; exact hne (congrArg Prod.snd (Sum.inr.inj hh))

theorem local_meets {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {i : Fin m} {R : Fin 9 -> Prop} (hp : ¬ R 8) {S : List (Expanded V m)}
    (h : Meets (extAdj a par) (localSet i R) S) :
    ∃ j, Sum.inr (i,j) ∈ S ∧ (R j ∨ ∃ k, R k ∧ capAdj j k) := by
  obtain ⟨u,hu,hh⟩ := h
  rcases hh with hh | ⟨v,hv,ha⟩
  · cases u with
    | inl u => exact False.elim hh
    | inr u =>
      rcases u with ⟨k,j⟩
      change k=i ∧ R j at hh
      obtain ⟨he,hj⟩ := hh; subst k; exact ⟨j,hu,Or.inl hj⟩
  · cases v with
    | inl v => exact False.elim hv
    | inr v =>
      rcases v with ⟨k,j⟩
      change k=i ∧ R j at hv
      obtain ⟨he,hj⟩ := hv; subst k
      cases u with
      | inl u =>
        change u=par i ∧ j=8 at ha
        exact False.elim (hp (ha.2 ▸ hj))
      | inr u =>
        rcases u with ⟨k,l⟩
        change k=i ∧ capAdj l j at ha
        obtain ⟨hk,he⟩ := ha; subst k
        exact ⟨l,hu,Or.inr ⟨j,hj,he⟩⟩

theorem every_cap_seed {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : List (Expanded V m)} (hs : PD (extAdj a par) S) (i : Fin m) :
    ∃ j, Sum.inr (i,j) ∈ S := by
  have h := must_meet (local_fort a par i nonport nonport_fort (by simp [nonport])) hs
  obtain ⟨j,hj,_⟩ := local_meets (R:=nonport) (by simp [nonport]) h
  exact ⟨j,hj⟩

theorem singleton_cap_port {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : List (Expanded V m)} (hs : PD (extAdj a par) S) (i : Fin m) (s : Fin 9)
    (hsingle : forall j, Sum.inr (i,j) ∈ S -> j=s) : res s 8 := by
  classical
  by_cases hp : res s 8
  · exact hp
  exfalso
  have h := must_meet (local_fort a par i (res s) (res_fort s) hp) hs
  obtain ⟨j,hj,hh⟩ := local_meets hp h
  have he := hsingle j hj
  subst j
  rcases hh with hh | ⟨k,hk,ha⟩
  · exact res_seed s hh
  · exact res_neighbor s k ha hk

/-- Pendant leaf observation implies observation of its parent. -/
theorem leaf_obs_parent {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : Base V m -> Prop} {i : Fin m} (h : Obs (baseAdj a par) S (.inr i)) :
    Obs (baseAdj a par) S (.inl (par i)) := by
  cases h with
  | seed h => exact .neighbor h rfl
  | @neighbor u v hs ha =>
    cases u with
    | inl u => change u=par i at ha; subst u; exact .seed hs
    | inr k => exact False.elim ha
  | @force u v hu ha hrest =>
    cases u with
    | inl u => change u=par i at ha; subst u; exact hu
    | inr k => exact False.elim ha


/-- Observation in the expanded graph is bounded by the base observation
    process and a certified residual fort in every not-yet-observed cap. -/
theorem compressed_pd {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : List (Expanded V m)} {W : List (Base V m)} (hs : PD (extAdj a par) S)
    (rep : Fin m -> Fin 9)
    (hcore : forall u, Sum.inl u ∈ S -> Sum.inl u ∈ W)
    (hcap : forall i j, Sum.inr (i,j) ∈ S -> (j=rep i ∨ Sum.inr i ∈ W)) :
    PD (baseAdj a par) W := by
  classical
  let B : Base V m -> Prop := fun v => Obs (baseAdj a par) (fun w => w ∈ W) v
  let Q : Expanded V m -> Prop := fun v => match v with
    | .inl u => B (.inl u)
    | .inr (i,j) => B (.inr i) ∨ ¬ res (rep i) j
  have hport : forall i, ¬ B (.inr i) -> res (rep i) 8 := by
    intro i hi
    apply singleton_cap_port hs i (rep i)
    intro j hj
    rcases hcap i j hj with h | h
    · exact h
    · exact False.elim (hi (.seed h))
  have hemb : forall v, Q (embed v) ↔ B v := by
    intro v
    cases v with
    | inl v => rfl
    | inr i =>
      change (B (.inr i) ∨ ¬ res (rep i) 8) ↔ B (.inr i)
      constructor
      · intro h
        rcases h with h | h
        · exact h
        · by_cases hb : B (.inr i)
          · exact hb
          · exact False.elim (h (hport i hb))
      · exact Or.inl
  have hobs : forall v, Obs (extAdj a par) (fun w => w ∈ S) v -> Q v := by
    intro v h
    induction h with
    | @seed v hv =>
      cases v with
      | inl u => exact Obs.seed (hcore u hv)
      | inr v =>
        rcases v with ⟨i,j⟩
        change B (.inr i) ∨ ¬ res (rep i) j
        rcases hcap i j hv with he | hw
        · subst j; exact Or.inr (res_seed (rep i))
        · exact Or.inl (.seed hw)
    | @neighbor u v hu ha =>
      cases u with
      | inl u =>
        have hv := core_neighbor_image ha
        have ha' : baseAdj a par (.inl u) (project v) :=
          (core_adj_embed a par u (project v)).1 (by simpa only [hv] using ha)
        have hb : B (project v) := Obs.neighbor (hcore u hu) ha'
        exact hv ▸ (hemb _).2 hb
      | inr u =>
        rcases u with ⟨i,j⟩
        cases v with
        | inl v =>
          change v=par i ∧ j=8 at ha
          obtain ⟨he,hj⟩ := ha; subst v; subst j
          change B (.inl (par i))
          by_cases hw : Sum.inr i ∈ W
          · exact Obs.neighbor hw rfl
          · have hb : B (.inr i) := by
              by_cases hb : B (.inr i)
              · exact hb
              · have hr := hport i hb
                rcases hcap i 8 hu with he | hw'
                · have hres : res (rep i) (rep i) := he ▸ hr
                  exact False.elim (res_seed _ hres)
                · exact False.elim (hw hw')
            exact leaf_obs_parent hb
        | inr v =>
          rcases v with ⟨k,l⟩
          change i=k ∧ capAdj j l at ha
          obtain ⟨he,hjl⟩ := ha; subst k
          change B (.inr i) ∨ ¬ res (rep i) l
          rcases hcap i j hu with he | hw
          · subst j; exact Or.inr (res_neighbor _ _ hjl)
          · exact Or.inl (.seed hw)
    | @force u v hu ha hrest ihu ihr =>
      cases u with
      | inl u =>
        have hv := core_neighbor_image ha
        have ha' : baseAdj a par (.inl u) (project v) :=
          (core_adj_embed a par u (project v)).1 (by simpa only [hv] using ha)
        have hb : B (project v) := by
          apply Obs.force ihu ha'
          intro w hw hn
          have he : extAdj a par (.inl u) (embed w) := (core_adj_embed a par u w).2 hw
          have hne : embed w ≠ v := by
            intro hh; apply hn; simpa using congrArg project hh
          exact (hemb w).1 (ihr (embed w) he hne)
        exact hv ▸ (hemb _).2 hb
      | inr u =>
        rcases u with ⟨i,j⟩
        cases v with
        | inl v =>
          change v=par i ∧ j=8 at ha
          obtain ⟨he,hj⟩ := ha; subst v; subst j
          have hb : B (.inr i) := (hemb (.inr i)).1 ihu
          exact leaf_obs_parent hb
        | inr v =>
          rcases v with ⟨k,l⟩
          change i=k ∧ capAdj j l at ha
          obtain ⟨he,hjl⟩ := ha; subst k
          change B (.inr i) ∨ ¬ res (rep i) l
          by_cases hb : B (.inr i)
          · exact Or.inl hb
          · apply Or.inr
            intro hl
            change B (.inr i) ∨ ¬ res (rep i) j at ihu
            have hj : ¬ res (rep i) j := ihu.resolve_left hb
            obtain ⟨w,hw,hew,hn⟩ := (res_fort (rep i)).2 j l hj hl hjl
            have hne : (Sum.inr (i,w) : Expanded V m) ≠ Sum.inr (i,l) := by
              intro he; exact hn (congrArg Prod.snd (Sum.inr.inj he))
            have hqw := ihr (.inr (i,w)) (show extAdj a par (.inr (i,j)) (.inr (i,w)) from ⟨rfl,hew⟩) hne
            change B (.inr i) ∨ ¬ res (rep i) w at hqw
            exact (hqw.resolve_left hb) hw
  intro v
  exact (hemb v).1 (hobs (embed v) (hs (embed v)))

/-- Remove one representative in every cap, keeping all core seeds and
    mapping any extra cap seeds to their corresponding base leaves. -/
def keep {V : Type} {m : Nat} (rep : Fin m -> Fin 9) : Expanded V m -> Bool
  | .inl _ => true
  | .inr (i,j) => decide (j ≠ rep i)

def capLabel {V : Type} {m : Nat} : Expanded V m -> Option (Fin m)
  | .inl _ => none
  | .inr (i,_) => some i

theorem filter_lengths {X : Type} (p : X -> Bool) (S : List X) :
    (S.filter p).length + (S.filter (fun x => !p x)).length = S.length := by
  induction S with
  | nil => simp
  | cons x S ih => cases h : p x <;> simp [h] <;> omega

theorem cap_replacement_lower {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : List (Expanded V m)} (hs : PD (extAdj a par) S) :
    ∃ W : List (Base V m), PD (baseAdj a par) W ∧ m + W.length ≤ S.length := by
  classical
  let rep : Fin m -> Fin 9 := fun i => Classical.choose (every_cap_seed hs i)
  have hrep : forall i, Sum.inr (i,rep i) ∈ S := fun i => Classical.choose_spec (every_cap_seed hs i)
  let W := (S.filter (keep rep)).map project
  have hW : PD (baseAdj a par) W := by
    apply compressed_pd hs rep
    · intro u hu
      exact List.mem_map.mpr ⟨.inl u,List.mem_filter.mpr ⟨hu,rfl⟩,rfl⟩
    · intro i j hj
      by_cases he : j=rep i
      · exact Or.inl he
      · apply Or.inr
        exact List.mem_map.mpr ⟨.inr (i,j),List.mem_filter.mpr ⟨hj,by simp [keep,he]⟩,rfl⟩
  let R := S.filter (fun x => !(keep rep x))
  have hsub : List.finRange m ⊆ R.filterMap capLabel := by
    intro i _
    exact List.mem_filterMap.mpr ⟨.inr (i,rep i),List.mem_filter.mpr ⟨hrep i,by simp [keep]⟩,rfl⟩
  have hR : m ≤ R.length := by
    have h := (List.nodup_finRange m).length_le_of_subset hsub
    rw [List.length_finRange] at h
    exact Nat.le_trans h (List.length_filterMap_le capLabel R)
  have hl := filter_lengths (keep rep) S
  have hwlen : W.length = (S.filter (keep rep)).length := by simp [W]
  refine ⟨W,hW,?_⟩
  change m ≤ (S.filter (fun x => !(keep rep x))).length at hR
  omega


/-- Observation of a base vertex lifts to its core vertex or cap port.
    The extra invariant records that an observed leaf has an observed parent. -/
theorem lift_observation {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {W : List (Base V m)} {S : List (Expanded V m)}
    (hseed : forall v, v ∈ W -> embed v ∈ S)
    {v : Base V m} (h : Obs (baseAdj a par) (fun w => w ∈ W) v) :
    Obs (extAdj a par) (fun w => w ∈ S) (embed v) ∧
    (forall i, v = .inr i -> Obs (extAdj a par) (fun w => w ∈ S) (.inl (par i))) := by
  induction h with
  | @seed v hv =>
    constructor
    · exact .seed (hseed v hv)
    · intro i he; subst v
      exact .neighbor (hseed _ hv) (show extAdj a par (.inr (i,8)) (.inl (par i)) from ⟨rfl,rfl⟩)
  | @neighbor u v hu ha =>
    constructor
    · exact .neighbor (hseed u hu) (embed_adj ha)
    · intro i he; subst v
      cases u with
      | inl u => change u=par i at ha; subst u; exact .seed (hseed _ hu)
      | inr j => exact False.elim ha
  | @force u v hu ha hrest ihu ihr =>
    cases u with
    | inr i =>
      cases v with
      | inl v =>
        change v=par i at ha; subst v
        exact ⟨ihu.2 i rfl,by intro j hh; cases hh⟩
      | inr j => exact False.elim ha
    | inl u =>
      constructor
      · apply Obs.force ihu.1 (embed_adj ha)
        intro w hw hn
        change extAdj a par (.inl u) w at hw
        have he := core_neighbor_image hw
        have hw' : baseAdj a par (.inl u) (project w) :=
          (core_adj_embed a par u (project w)).1 (by simpa only [he] using hw)
        have hne : project w ≠ v := by
          intro hh; apply hn; rw [<-he,hh]
        exact he ▸ (ihr (project w) hw' hne).1
      · intro i he; subst v
        change u=par i at ha; subst u
        exact ihu.1

/-- A force along a cap edge is valid whenever its other cap neighbors and
    its external parent are already observed. -/
theorem cap_force {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : List (Expanded V m)} {i : Fin m} {u v : Fin 9}
    (hu : Obs (extAdj a par) (fun w => w ∈ S) (.inr (i,u)))
    (ha : capAdj u v)
    (hp : Obs (extAdj a par) (fun w => w ∈ S) (.inl (par i)))
    (hr : forall w, capAdj u w -> w ≠ v -> Obs (extAdj a par) (fun w => w ∈ S) (.inr (i,w))) :
    Obs (extAdj a par) (fun w => w ∈ S) (.inr (i,v)) := by
  apply Obs.force hu (show extAdj a par (.inr (i,u)) (.inr (i,v)) from ⟨rfl,ha⟩)
  intro w hw hne
  cases w with
  | inl w => change w=par i ∧ u=8 at hw; rw [hw.1]; exact hp
  | inr w =>
    rcases w with ⟨k,j⟩
    change i=k ∧ capAdj u j at hw
    obtain ⟨hk,hj⟩ := hw; subst k
    apply hr j hj
    intro he; subst j; exact hne rfl

set_option maxRecDepth 10000 in
theorem neighbors8 (j : Fin 9) (h : capAdj 8 j) : j=0 ∨ j=1 := by
  have h' : forall j : Fin 9, capAdj 8 j -> j=0 ∨ j=1 := by decide
  exact h' j h
set_option maxRecDepth 10000 in
theorem neighbors0 (j : Fin 9) (h : capAdj 0 j) : j=2 ∨ j=4 ∨ j=8 := by
  have h' : forall j : Fin 9, capAdj 0 j -> j=2 ∨ j=4 ∨ j=8 := by decide
  exact h' j h
set_option maxRecDepth 10000 in
theorem neighbors3 (j : Fin 9) (h : capAdj 3 j) : j=1 ∨ j=2 ∨ j=7 := by
  have h' : forall j : Fin 9, capAdj 3 j -> j=1 ∨ j=2 ∨ j=7 := by decide
  exact h' j h
set_option maxRecDepth 10000 in
theorem neighbors1 (j : Fin 9) (h : capAdj 1 j) : j=3 ∨ j=5 ∨ j=8 := by
  have h' : forall j : Fin 9, capAdj 1 j -> j=3 ∨ j=5 ∨ j=8 := by decide
  exact h' j h

/-- One seed at cube vertex 2 completes the cap after its port is reached.
    All four forcing steps are verified against the literal edge list. -/
theorem finish_cap {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {S : List (Expanded V m)} {i : Fin m}
    (hs : Sum.inr (i,2) ∈ S)
    (hp : Obs (extAdj a par) (fun w => w ∈ S) (.inl (par i)))
    (h8 : Obs (extAdj a par) (fun w => w ∈ S) (.inr (i,8))) :
    forall j, Obs (extAdj a par) (fun w => w ∈ S) (.inr (i,j)) := by
  let O : Fin 9 -> Prop := fun j => Obs (extAdj a par) (fun w => w ∈ S) (.inr (i,j))
  have h2 : O 2 := .seed hs
  have h0 : O 0 := Obs.neighbor hs (show extAdj a par (.inr (i,2)) (.inr (i,0)) from ⟨rfl,by decide⟩)
  have h3 : O 3 := Obs.neighbor hs (show extAdj a par (.inr (i,2)) (.inr (i,3)) from ⟨rfl,by decide⟩)
  have h6 : O 6 := Obs.neighbor hs (show extAdj a par (.inr (i,2)) (.inr (i,6)) from ⟨rfl,by decide⟩)
  have h1 : O 1 := by
    apply cap_force h8 (by decide : capAdj 8 1) hp
    intro j hj hn
    rcases neighbors8 j hj with h | h
    · subst j; exact h0
    · exact False.elim (hn h)
  have h4 : O 4 := by
    apply cap_force h0 (by decide : capAdj 0 4) hp
    intro j hj hn
    rcases neighbors0 j hj with h | h | h
    · subst j; exact h2
    · exact False.elim (hn h)
    · subst j; exact h8
  have h7 : O 7 := by
    apply cap_force h3 (by decide : capAdj 3 7) hp
    intro j hj hn
    rcases neighbors3 j hj with h | h | h
    · subst j; exact h1
    · subst j; exact h2
    · exact False.elim (hn h)
  have h5 : O 5 := by
    apply cap_force h1 (by decide : capAdj 1 5) hp
    intro j hj hn
    rcases neighbors1 j hj with h | h | h
    · subst j; exact h3
    · exact False.elim (hn h)
    · subst j; exact h8
  intro j
  have hall : forall j : Fin 9, j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 := by decide
  rcases hall j with h | h | h | h | h | h | h | h | h <;> subst j
  all_goals first | exact h0 | exact h1 | exact h2 | exact h3 | exact h4 | exact h5 | exact h6 | exact h7 | exact h8

theorem cap_replacement_upper {V : Type} {m : Nat} {a : V -> V -> Prop} {par : Fin m -> V}
    {W : List (Base V m)} (hW : PD (baseAdj a par) W) :
    ∃ S : List (Expanded V m), PD (extAdj a par) S ∧ S.length = m+W.length := by
  let S : List (Expanded V m) := (List.finRange m).map (fun i => Sum.inr (i,2)) ++ W.map embed
  have hs : forall v, v ∈ W -> embed v ∈ S := by
    intro v hv; apply List.mem_append.mpr; exact Or.inr (List.mem_map.mpr ⟨v,hv,rfl⟩)
  have hcap : forall i : Fin m, Sum.inr (i,2) ∈ S := by
    intro i; apply List.mem_append.mpr
    exact Or.inl (List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩)
  refine ⟨S,?_,by simp [S]⟩
  intro v
  cases v with
  | inl u => exact (lift_observation hs (hW (.inl u))).1
  | inr v =>
    rcases v with ⟨i,j⟩
    have hl := lift_observation hs (hW (.inr i))
    exact finish_cap (hcap i) (hl.2 i rfl) hl.1 j

/-- Exact optimum correspondence, without needing a finite enumeration of
    the core. For finite cores these two list-length inequalities imply
    gamma_P(expanded) = m + gamma_P(base). -/
theorem cap_replacement_budget {V : Type} {m n : Nat} (a : V -> V -> Prop) (par : Fin m -> V) :
    (∃ S : List (Expanded V m), PD (extAdj a par) S ∧ S.length ≤ m+n) ↔
    (∃ W : List (Base V m), PD (baseAdj a par) W ∧ W.length ≤ n) := by
  constructor
  · rintro ⟨S,hs,hn⟩
    obtain ⟨W,hw,hlen⟩ := cap_replacement_lower hs
    exact ⟨W,hw,by omega⟩
  · rintro ⟨W,hw,hn⟩
    obtain ⟨S,hs,hlen⟩ := cap_replacement_upper hw
    exact ⟨S,hs,by omega⟩

#print axioms res_fort
#print axioms res_seed
#print axioms res_neighbor
#print axioms nonport_fort
#print axioms res_port_iff
#print axioms local_fort
#print axioms every_cap_seed
#print axioms singleton_cap_port
#print axioms leaf_obs_parent
#print axioms compressed_pd
#print axioms cap_replacement_lower
#print axioms lift_observation
#print axioms cap_force
#print axioms finish_cap
#print axioms cap_replacement_upper
#print axioms cap_replacement_budget

end Cap26
