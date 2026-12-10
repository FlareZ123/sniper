import Std

namespace Burning26

inductive Obs {V : Type} (adj : V -> V -> Prop) (S : V -> Prop) : V -> Prop
  | seed {v} : S v -> Obs adj S v
  | neighbor {u v} : S u -> adj u v -> Obs adj S v
  | force {u v} : Obs adj S u -> adj u v ->
      (forall w, adj u w -> w ≠ v -> Obs adj S w) -> Obs adj S v

def PD {V : Type} (adj : V -> V -> Prop) (S : List V) : Prop :=
  forall v, Obs adj (fun w => w ∈ S) v

def Fort {V : Type} (adj : V -> V -> Prop) (F : V -> Prop) : Prop :=
  (∃ v, F v) ∧ forall u v, ¬ F u -> F v -> adj u v ->
    ∃ w, F w ∧ adj u w ∧ w ≠ v

def Meets {V : Type} (adj : V -> V -> Prop) (F : V -> Prop) (S : List V) : Prop :=
  ∃ u, u ∈ S ∧ (F u ∨ ∃ v, F v ∧ adj u v)

/-- Independent least-closure proof of the closed-fort necessity. -/
theorem fort_disjoint {V : Type} {adj : V -> V -> Prop} {F : V -> Prop}
    {S : List V} (hf : Fort adj F) (hm : ¬ Meets adj F S)
    {v : V} (ho : Obs adj (fun w => w ∈ S) v) : ¬ F v := by
  induction ho with
  | @seed v hv => exact fun h => hm ⟨v,hv,Or.inl h⟩
  | @neighbor u v hu huv => exact fun h => hm ⟨u,hu,Or.inr ⟨v,h,huv⟩⟩
  | @force u v hu huv hrest ihu ihr =>
    intro hv
    obtain ⟨w,hw,haw,hne⟩ := hf.2 u v ihu hv huv
    exact ihr w haw hne hw

theorem must_meet {V : Type} {adj : V -> V -> Prop} {F : V -> Prop}
    {S : List V} (hf : Fort adj F) (hpd : PD adj S) : Meets adj F S := by
  classical
  by_cases hm : Meets adj F S
  · exact hm
  · obtain ⟨v,hv⟩ := hf.1
    exact False.elim (fort_disjoint hf hm (hpd v) hv)

theorem fort_count {V : Type} (adj : V -> V -> Prop) {n : Nat}
    (F : Fin n -> V -> Prop) (label : V -> Fin n)
    (hf : forall i, Fort adj (F i))
    (hl : forall i u, (F i u ∨ ∃ v, F i v ∧ adj u v) -> label u = i)
    {S : List V} (hs : PD adj S) : n <= S.length := by
  have sub : List.finRange n ⊆ S.map label := by
    intro i _
    obtain ⟨u,hu,hN⟩ := must_meet (hf i) hs
    exact List.mem_map.mpr ⟨u,hu,hl i u hN⟩
  have h := (List.nodup_finRange n).length_le_of_subset sub
  simpa using h

inductive Reach {V : Type} (adj : V -> V -> Prop) : Nat -> V -> V -> Prop
  | refl (v : V) : Reach adj 0 v v
  | step {t u v w} : Reach adj t u v -> adj v w -> Reach adj (t+1) u w
  | wait {t u v} : Reach adj t u v -> Reach adj (t+1) u v

theorem reach_zero {V : Type} {adj : V -> V -> Prop} {u v : V}
    (h : Reach adj 0 u v) : u = v := by cases h; rfl

theorem reach_refl {V : Type} (adj : V -> V -> Prop) (n : Nat) (v : V) : Reach adj n v v := by
  induction n with
  | zero => exact .refl v
  | succ n ih => exact .wait ih

theorem reach_one {V : Type} {adj : V -> V -> Prop} {u v : V}
    (h : Reach adj 1 u v) : u = v ∨ adj u v := by
  cases h with
  | step h ha => cases reach_zero h; exact Or.inr ha
  | wait h => exact Or.inl (reach_zero h)

def Burns {V : Type} (adj : V -> V -> Prop) (k : Nat) : Prop :=
  ∃ ign : Fin k -> V, forall v, ∃ i : Fin k, Reach adj (k-1-i.val) (ign i) v

theorem radius_burn {V : Type} (adj : V -> V -> Prop) (v : V) (r : Nat)
    (h : forall w, Reach adj r v w) : Burns adj (r+1) := by
  refine ⟨fun _ => v, fun w => ⟨⟨0,by omega⟩,?_⟩⟩
  simpa using h w

/-- A nonempty graph cannot burn in zero rounds, and a one-round cover
    has at most one vertex. -/
theorem burns_zero_false {V : Type} {adj : V -> V -> Prop} (v : V) : ¬ Burns adj 0 := by
  intro h; obtain ⟨_,h⟩ := h; obtain ⟨i,_⟩ := h v; exact Fin.elim0 i

theorem burns_one_eq {V : Type} {adj : V -> V -> Prop} (h : Burns adj 1) (u v : V) : u = v := by
  obtain ⟨ign,h⟩ := h
  obtain ⟨i,hi⟩ := h u
  obtain ⟨j,hj⟩ := h v
  have hij : i = j := by apply Fin.ext; omega
  subst j
  have hu : ign i = u := reach_zero (by simpa using hi)
  have hv : ign i = v := reach_zero (by simpa using hj)
  exact hu.symm.trans hv

/-- In a two-round cover, two seeds suffice even without connectivity. -/
theorem burns_two_pd_two {V : Type} {adj : V -> V -> Prop}
    (h : Burns adj 2) : ∃ S : List V, S.length = 2 ∧ PD adj S := by
  obtain ⟨ign,h⟩ := h
  refine ⟨[ign 0,ign 1],rfl,?_⟩
  intro v
  obtain ⟨i,hi⟩ := h v
  have h01 : i = 0 ∨ i = 1 := by
    have hh := i.isLt
    by_cases h0 : i.val = 0
    · exact Or.inl (Fin.ext h0)
    · exact Or.inr (Fin.ext (by omega))
  rcases h01 with rfl | rfl
  · have hh : Reach adj 1 (ign 0) v := by simpa using hi
    rcases reach_one hh with he | ha
    · rw [<-he]; exact .seed (by simp)
    · exact .neighbor (u:=ign 0) (by simp) ha
  · have hh : Reach adj 0 (ign 1) v := by simpa using hi
    rw [<-(reach_zero hh)]; exact .seed (by simp)

/-- Connectivity sufficient for a one-seed proof: every proper nonempty
    subset has an oriented edge to its complement. -/
def CutConnected {V : Type} (adj : V -> V -> Prop) : Prop :=
  forall (U : V -> Prop), (∃ u, U u) -> (∃ v, ¬ U v) ->
    ∃ u v, U u ∧ ¬ U v ∧ adj u v

theorem burns_two_pd_one {V : Type} {adj : V -> V -> Prop}
    (hc : CutConnected adj) (h : Burns adj 2) : ∃ s : V, PD adj [s] := by
  classical
  obtain ⟨ign,h⟩ := h
  let s := ign 0
  let t := ign 1
  have hcov : forall v, v = s ∨ adj s v ∨ v = t := by
    intro v
    obtain ⟨i,hi⟩ := h v
    have h01 : i = 0 ∨ i = 1 := by
      by_cases h0 : i.val = 0
      · exact Or.inl (Fin.ext h0)
      · exact Or.inr (Fin.ext (by have := i.isLt; omega))
    rcases h01 with rfl | rfl
    · have hh : Reach adj 1 s v := by simpa [s] using hi
      rcases reach_one hh with he | ha
      · exact Or.inl he.symm
      · exact Or.inr (Or.inl ha)
    · have hh : Reach adj 0 t v := by simpa [t] using hi
      exact Or.inr (Or.inr (reach_zero hh).symm)
  have hobs : forall v, v ≠ t -> Obs adj (fun w => w ∈ [s]) v := by
    intro v hne
    rcases hcov v with he | ha | he
    · subst v; exact .seed (by simp)
    · exact .neighbor (u:=s) (by simp) ha
    · exact False.elim (hne he)
  refine ⟨s,?_⟩
  intro v
  by_cases hv : v = t
  · subst v
    by_cases he : t = s
    · rw [he]; exact .seed (by simp)
    · obtain ⟨u,v,hu,hv,ha⟩ := hc (fun x => x ≠ t) ⟨s,Ne.symm he⟩ ⟨t,by simp⟩
      have hvt : v = t := by simpa using hv
      subst v
      exact .force (hobs u hu) ha (fun w _ hw => hobs w hw)
  · exact hobs v hv

/-- A graph with two private leaves per core vertex. -/
abbrev CV (V : Type) := V × Fin 3

def cor {V : Type} (adj : V -> V -> Prop) (u v : CV V) : Prop :=
  (u.2 = 0 ∧ v.2 = 0 ∧ adj u.1 v.1) ∨
  (u.1 = v.1 ∧ ((u.2 = 0 ∧ v.2 ≠ 0) ∨ (u.2 ≠ 0 ∧ v.2 = 0)))

theorem cor_symm {V : Type} {adj : V -> V -> Prop}
    (hs : forall u v, adj u v -> adj v u) (u v : CV V) : cor adj u v -> cor adj v u := by
  rcases u with ⟨u,j⟩; rcases v with ⟨v,k⟩
  simp [cor]
  intro h
  rcases h with ⟨hj,hk,ha⟩ | ⟨he,h⟩
  · exact Or.inl ⟨hk,hj,hs u v ha⟩
  · refine Or.inr ⟨he.symm,?_⟩
    rcases h with h | h
    · exact Or.inr ⟨h.2,h.1⟩
    · exact Or.inl ⟨h.2,h.1⟩

theorem cor_irrefl {V : Type} {adj : V -> V -> Prop}
    (hi : forall u, ¬ adj u u) (u : CV V) : ¬ cor adj u u := by
  simp [cor,hi]

def leafFort {V : Type} (u : V) (v : CV V) : Prop := u = v.1 ∧ v.2 ≠ 0

theorem leafFort_ok {V : Type} (adj : V -> V -> Prop) (u : V) : Fort (cor adj) (leafFort u) := by
  refine ⟨⟨(u,1),by simp [leafFort]⟩,?_⟩
  intro a b _ hb hab
  rcases a with ⟨a,j⟩; rcases b with ⟨b,k⟩
  simp [leafFort] at hb
  obtain ⟨rfl,hk⟩ := hb
  simp [cor,hk] at hab
  obtain ⟨rfl,rfl⟩ := hab
  by_cases h1 : k = 1
  · subst k
    exact ⟨(a,2),by simp [leafFort],by simp [cor],by simp⟩
  · exact ⟨(a,1),by simp [leafFort],by simp [cor],by simpa [eq_comm] using h1⟩

theorem leaf_label {V : Type} (adj : V -> V -> Prop) (i : V) (u : CV V)
    (h : leafFort i u ∨ ∃ v, leafFort i v ∧ cor adj u v) : u.1 = i := by
  rcases h with h | ⟨v,hv,ha⟩
  · exact h.1.symm
  · rcases ha with h | h
    · exact False.elim (hv.2 h.2.1)
    · exact h.1.trans hv.1.symm

theorem corona_pd_lower {n : Nat} (adj : Fin n -> Fin n -> Prop)
    {S : List (CV (Fin n))} (h : PD (cor adj) S) : n <= S.length :=
  fort_count (cor adj) leafFort Prod.fst (leafFort_ok adj) (leaf_label adj) h

def hubs (n : Nat) : List (CV (Fin n)) := (List.finRange n).map fun i => (i,0)

theorem hubs_len (n : Nat) : (hubs n).length = n := by simp [hubs]

theorem hubs_pd {n : Nat} (adj : Fin n -> Fin n -> Prop) : PD (cor adj) (hubs n) := by
  intro v
  rcases v with ⟨i,j⟩
  have hm : (i,0) ∈ hubs n := by simp [hubs]
  by_cases h0 : j = 0
  · subst j; exact .seed hm
  · exact .neighbor hm (by simp [cor,h0])

/-- Projection of a corona walk to the core does not increase length. -/
theorem project {V : Type} {adj : V -> V -> Prop} {t : Nat} {u v : CV V}
    (h : Reach (cor adj) t u v) : Reach adj t u.1 v.1 := by
  induction h with
  | refl => exact .refl _
  | @step t u v w h ha ih =>
    rcases ha with hc | hl
    · exact .step ih hc.2.2
    · rw [<-hl.1]; exact .wait ih
  | wait _ ih => exact .wait ih

/-- For a leaf endpoint one can save a step after projection. This is valid
    even when the path is entirely inside a fiber. -/
theorem project_leaf {V : Type} {adj : V -> V -> Prop} {t : Nat} {u v : CV V}
    (h : Reach (cor adj) t u v) (hv : v.2 ≠ 0) : Reach adj (t-1) u.1 v.1 := by
  induction h with
  | refl => exact .refl _
  | @step t u v w h ha ih =>
    rcases ha with hc | hl
    · exact False.elim (hv hc.2.1)
    · simp only [Nat.add_sub_cancel]
      rw [<-hl.1]; exact project h
  | @wait t u v h ih =>
    cases t with
    | zero => simpa using ih hv
    | succ t => simpa using (Reach.wait (ih hv))

theorem lift_hubs {V : Type} {adj : V -> V -> Prop} {t : Nat} {u v : V}
    (h : Reach adj t u v) : Reach (cor adj) t (u,0) (v,0) := by
  induction h with
  | refl => exact .refl _
  | step _ ha ih => exact .step ih (Or.inl ⟨rfl,rfl,ha⟩)
  | wait _ ih => exact .wait ih

/-- Exact burning shift: two private leaves prevent the final ignition from
    compensating for a core vertex missed by all truncated balls. -/
theorem corona_burn_down {V : Type} {adj : V -> V -> Prop} {k : Nat}
    (h : Burns (cor adj) (k+1)) : Burns adj k := by
  obtain ⟨ign,hcov⟩ := h
  let last : Fin (k+1) := ⟨k,by omega⟩
  refine ⟨fun i => (ign ⟨i.val,by omega⟩).1,?_⟩
  intro a
  have hleaf : ∃ j : Fin 3, j ≠ 0 ∧ (a,j) ≠ ign last := by
    by_cases he : (a,1) = ign last
    · refine ⟨2,by decide,?_⟩
      intro he2
      have h12 := congrArg Prod.snd (he.trans he2.symm)
      exact (by decide : (1:Fin 3) ≠ 2) h12
    · exact ⟨1,by decide,he⟩
  obtain ⟨j,hj,hne⟩ := hleaf
  obtain ⟨i,hi⟩ := hcov (a,j)
  have hil : i.val < k := by
    by_cases hh : i.val < k
    · exact hh
    · have hei : i = last := by apply Fin.ext; dsimp [last]; omega
      subst i
      have hz : Reach (cor adj) 0 (ign last) (a,j) := by simpa [last] using hi
      exact False.elim (hne (reach_zero hz).symm)
  refine ⟨⟨i.val,hil⟩,?_⟩
  have hp := project_leaf hi hj
  simpa [Nat.sub_sub,Nat.add_comm] using hp

theorem corona_burn_up {V : Type} {adj : V -> V -> Prop} {k : Nat}
    (root : V) (h : Burns adj k) : Burns (cor adj) (k+1) := by
  obtain ⟨ign,hcov⟩ := h
  let ci : Fin (k+1) -> CV V := fun i => if hi : i.val < k then (ign ⟨i.val,hi⟩,0) else (root,0)
  refine ⟨ci,?_⟩
  intro v; rcases v with ⟨a,j⟩
  obtain ⟨i,hi⟩ := hcov a
  let ii : Fin (k+1) := ⟨i.val,by omega⟩
  refine ⟨ii,?_⟩
  have he : ci ii = (ign i,0) := by simp [ci,ii,i.isLt]
  rw [he]
  have htime : k+1-1-ii.val = (k-1-i.val)+1 := by dsimp [ii]; omega
  rw [htime]
  have hl := lift_hubs hi
  by_cases hj : j = 0
  · subst j; exact .wait hl
  · exact .step hl (by simp [cor,hj])

theorem corona_burning_shift {V : Type} (adj : V -> V -> Prop) (root : V) (k : Nat) :
    Burns (cor adj) (k+1) ↔ Burns adj k :=
  ⟨corona_burn_down,corona_burn_up root⟩

/-- Star core on n+1 vertices. -/
def star {n : Nat} (u v : Fin (n+1)) : Prop := u ≠ v ∧ (u = 0 ∨ v = 0)

theorem star_symm {n : Nat} (u v : Fin (n+1)) (h : star u v) : star v u :=
  ⟨h.1.symm,h.2.symm⟩

theorem star_irrefl {n : Nat} (u : Fin (n+1)) : ¬ star u u := by simp [star]

theorem star_radius_one {n : Nat} (v : Fin (n+1)) : Reach star 1 0 v := by
  by_cases h : v = 0
  · subst v; exact .wait (.refl 0)
  · exact .step (.refl 0) ⟨Ne.symm h,Or.inl rfl⟩

theorem star_burn_two (n : Nat) : Burns (@star n) 2 := radius_burn star 0 1 star_radius_one

theorem star_not_burn_one {n : Nat} (hn : 1 <= n) : ¬ Burns (@star n) 1 := by
  intro h
  let one : Fin (n+1) := ⟨1,by omega⟩
  have he : (0 : Fin (n+1)) = one := burns_one_eq h 0 one
  have hv := congrArg Fin.val he
  simp [one] at hv

theorem star_corona_burn_three (n : Nat) : Burns (cor (@star n)) 3 :=
  corona_burn_up 0 (star_burn_two n)

theorem star_corona_not_burn_two {n : Nat} (hn : 1 <= n) : ¬ Burns (cor (@star n)) 2 :=
  fun h => star_not_burn_one hn (corona_burn_down h)

theorem star_corona_pd_exact (n : Nat) :
    (∀ S : List (CV (Fin (n+1))), PD (cor (@star n)) S -> n+1 <= S.length) ∧
    (∃ S : List (CV (Fin (n+1))), PD (cor (@star n)) S ∧ S.length = n+1) :=
  ⟨fun _ h => corona_pd_lower star h, ⟨hubs (n+1),hubs_pd star,hubs_len _⟩⟩

def bound3 {V : Type} (adj : V -> V -> Prop) : Prop :=
  forall k, Burns adj k -> ∃ S : List V, PD adj S ∧ S.length+5 <= 3*k

def bound2 {V : Type} (adj : V -> V -> Prop) : Prop :=
  forall k, Burns adj k -> ∃ S : List V, PD adj S ∧ S.length+2 <= 2*k

theorem connected_15_refutation : ¬ bound3 (cor (@star 4)) ∧ ¬ bound2 (cor (@star 4)) := by
  constructor
  · intro h
    obtain ⟨S,hp,hn⟩ := h 3 (star_corona_burn_three 4)
    have hb := corona_pd_lower (@star 4) hp
    omega
  · intro h
    obtain ⟨S,hp,hn⟩ := h 3 (star_corona_burn_three 4)
    have hb := corona_pd_lower (@star 4) hp
    omega

/-- Disjoint union of a 9-vertex star corona and two isolated vertices. -/
abbrev DV := Sum (CV (Fin 3)) (Fin 2)
def disAdj : DV -> DV -> Prop
  | .inl u, .inl v => cor (@star 2) u v
  | _, _ => False

def disFort (i : Fin 5) (v : DV) : Prop := match v with
  | .inl (j,k) => i.val = j.val ∧ k ≠ 0
  | .inr j => i.val = j.val + 3

def disLabel (v : DV) : Fin 5 := match v with
  | .inl (j,_) => ⟨j.val,by omega⟩
  | .inr j => ⟨j.val+3,by omega⟩

/-- The forts are two private leaves in each core fiber, or one isolated vertex. -/
theorem disFort_ok (i : Fin 5) : Fort disAdj (disFort i) := by
  constructor
  · by_cases hi : i.val < 3
    · exact ⟨Sum.inl (⟨i.val,hi⟩,1),by simp [disFort]⟩
    · exact ⟨Sum.inr ⟨i.val-3,by omega⟩,by simp [disFort]; omega⟩
  · intro u v hu hv ha
    cases u with
    | inr j => cases v <;> simp [disAdj] at ha
    | inl u =>
      cases v with
      | inr j => simp [disAdj] at ha
      | inl v =>
        rcases u with ⟨a,j⟩; rcases v with ⟨b,k⟩
        simp [disFort] at hv
        obtain ⟨he,hk⟩ := hv
        simp [disAdj,cor,hk] at ha
        obtain ⟨rfl,rfl⟩ := ha
        by_cases h1 : k=1
        · subst k
          refine ⟨Sum.inl (a,2),by simp [disFort,he],by simp [disAdj,cor],?_⟩
          intro h; have h12 := congrArg (fun (v : DV) => match v with | .inl v => v.2 | .inr _ => 0) h
          exact (by decide : (2:Fin 3) ≠ 1) h12
        · refine ⟨Sum.inl (a,1),by simp [disFort,he],by simp [disAdj,cor],?_⟩
          intro h; have h12 := congrArg (fun (v : DV) => match v with | .inl v => v.2 | .inr _ => 0) h
          exact h1 h12.symm

theorem disLabel_ok (i : Fin 5) (u : DV) (h : disFort i u ∨ ∃ v, disFort i v ∧ disAdj u v) : disLabel u = i := by
  apply Fin.ext
  rcases h with h | ⟨v,hv,ha⟩
  · cases u with
    | inl u => rcases u with ⟨a,j⟩; exact h.1.symm
    | inr j => exact h.symm
  · cases u with
    | inr j => cases v <;> simp [disAdj] at ha
    | inl u =>
      cases v with
      | inr j => simp [disAdj] at ha
      | inl v =>
        rcases u with ⟨a,j⟩; rcases v with ⟨b,k⟩
        simp [disFort] at hv
        simp [disAdj,cor,hv.2] at ha
        exact (congrArg Fin.val ha.1).trans hv.1.symm

theorem dis_pd_lower {S : List DV} (h : PD disAdj S) : 5 <= S.length :=
  fort_count disAdj disFort disLabel disFort_ok disLabel_ok h

theorem lift_dis {t : Nat} {u v : CV (Fin 3)} (h : Reach (cor (@star 2)) t u v) :
    Reach disAdj t (.inl u) (.inl v) := by
  induction h with
  | refl => exact .refl _
  | step _ ha ih => exact .step ih ha
  | wait _ ih => exact .wait ih

def disIgn (i : Fin 3) : DV := if i=0 then .inl (0,0) else if i=1 then .inr 0 else .inr 1

theorem dis_burn_three : Burns disAdj 3 := by
  refine ⟨disIgn,?_⟩
  intro v; cases v with
  | inl v =>
    refine ⟨0,?_⟩
    rcases v with ⟨j,k⟩
    have h := lift_hubs (star_radius_one j)
    have hv : Reach (cor (@star 2)) 2 (0,0) (j,k) := by
      by_cases hk : k=0
      · subst k; exact .wait h
      · exact .step h (by simp [cor,hk])
    simpa [disIgn] using lift_dis hv
  | inr j =>
    by_cases hj : j=0
    · subst j; refine ⟨1,?_⟩
      simpa [disIgn] using (Reach.wait (Reach.refl (adj:=disAdj) (Sum.inr 0 : DV)))
    · have he : j=1 := by apply Fin.ext; have h := j.isLt; omega
      subst j; refine ⟨2,?_⟩
      simpa [disIgn] using (Reach.refl (adj:=disAdj) (Sum.inr 1 : DV))

theorem dis_11_refutation : ¬ bound2 disAdj := by
  intro h
  obtain ⟨S,hp,hn⟩ := h 3 dis_burn_three
  have hb := dis_pd_lower hp
  omega

/-- Arithmetic reduction of the order lower bound, conditional on the
    standard Zhao--Kang--Chang n/3 theorem for connected graphs. -/
theorem min_connected (n b p : Nat) (hn : 2 <= n) (hb : 2 <= b)
    (h_small : n=2 -> p=1) (h_bound : 3<=n -> 3*p<=n)
    (hb2 : b=2 -> p<=1) (hviolate : 3*b < p+5) : 15 <= n := by omega

/-- Here t is component count, s the number of components of order <=2.
    If s=t then every component has power-domination number one. -/
theorem min_general (n b p t s : Nat) (hb : 2 <= b) (hbt : t<=b)
    (hst : s<=t) (hsmall : s=t -> p=t) (h_bound : 3*p<=n+2*s)
    (hb2 : b=2 -> p<=2) (hviolate : 2*b < p+2) : 11 <= n := by omega

#print axioms fort_disjoint
#print axioms fort_count
#print axioms burns_two_pd_two
#print axioms burns_two_pd_one
#print axioms corona_pd_lower
#print axioms hubs_pd
#print axioms project_leaf
#print axioms corona_burning_shift
#print axioms star_corona_burn_three
#print axioms star_corona_not_burn_two
#print axioms star_corona_pd_exact
#print axioms connected_15_refutation
#print axioms disFort_ok
#print axioms disLabel_ok
#print axioms dis_pd_lower
#print axioms dis_burn_three
#print axioms dis_11_refutation
#print axioms min_connected
#print axioms min_general

end Burning26
