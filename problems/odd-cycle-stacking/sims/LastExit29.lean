import Std

/-! A finite move-list scheduling theorem, with a literal Nat configuration corollary.
The rank certificate is the last-exit invariant; no actual signed intermediate
configuration is required to be executable. -/
namespace LastExit29
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]
abbrev Move (V : Type) := V × V
abbrev Cfg (V : Type) := V → Int

def delta (e : Move V) (v : V) : Int := (if v=e.2 then 1 else 0) - (if v=e.1 then 2 else 0)
def advance (c : Cfg V) (e : Move V) : Cfg V := fun v => c v+delta e v
def net : List (Move V) → Cfg V
  | [] => fun _ => 0
  | e::es => fun v => delta e v+net es v
def balance (c : Cfg V) (es : List (Move V)) : Cfg V := fun v => c v+net es v

def sources : List (Move V) → List V
  | [] => []
  | e::es => if e.1∈sources es then sources es else e.1::sources es

theorem source_mem (es : List (Move V)) (v : V) :
    v∈sources es ↔ ∃ e∈es, e.1=v := by
  induction es with
  | nil => simp [sources]
  | cons e es ih =>
    by_cases h : e.1∈sources es
    · rw [sources,ite_eq_left h]
      constructor
      · intro hv; obtain ⟨f,hf,he⟩ := ih.mp hv
        exact ⟨f,by simp [hf],he⟩
      · rintro ⟨f,hf,he⟩
        rcases List.mem_cons.mp hf with h'|h'
        · subst f; simpa [he] using h
        · exact ih.mpr ⟨f,h',he⟩
    · rw [sources,ite_eq_right h]
      simp only [List.mem_cons]
      constructor
      · intro hv; rcases hv with he|hv
        · exact ⟨e,Or.inl rfl,he.symm⟩
        · obtain ⟨f,hf,he⟩ := ih.mp hv; exact ⟨f,Or.inr hf,he⟩
      · rintro ⟨f,hf,he⟩
        rcases hf with h'|h'
        · subst f; exact Or.inl he.symm
        · exact Or.inr (ih.mpr ⟨f,h',he⟩)

theorem sources_nodup (es : List (Move V)) : (sources es).Nodup := by
  induction es with
  | nil => simp [sources]
  | cons e es ih => unfold sources; split <;> simp [*,List.nodup_cons]

theorem sources_len (es : List (Move V)) : (sources es).length ≤ es.length := by
  induction es with
  | nil => simp [sources]
  | cons e es ih => unfold sources; split <;> simp only [List.length_cons] <;> omega

def mass (c : Cfg V) (vs : List V) : Int := (vs.map c).sum

theorem mass_add (c d : Cfg V) (vs : List V) :
    mass (fun v => c v+d v) vs=mass c vs+mass d vs := by
  induction vs with
  | nil => simp [mass]
  | cons v vs ih => simp only [mass,List.map_cons,List.sum_cons] at *; omega

theorem mass_nonneg (c : Cfg V) (vs : List V) (h : ∀ v∈vs,0≤c v) : 0≤mass c vs := by
  induction vs with
  | nil => simp [mass]
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht := ih (fun w hw=>h w (by simp [hw]))
    simp only [mass,List.map_cons,List.sum_cons] at *; omega

theorem mass_le_length (c : Cfg V) (vs : List V) (h : ∀ v∈vs,c v≤1) : mass c vs≤vs.length := by
  induction vs with
  | nil => simp [mass]
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht := ih (fun w hw=>h w (by simp [hw]))
    simp only [mass,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add] at *; omega

theorem mass_ge_member (c : Cfg V) (vs : List V) (h : ∀ v∈vs,0≤c v) (u : V) (hu : u∈vs) :
    c u≤mass c vs := by
  induction vs with
  | nil => simp at hu
  | cons v vs ih =>
    have hv := h v (by simp)
    have ht : ∀ w∈vs,0≤c w := fun w hw=>h w (by simp [hw])
    rcases List.mem_cons.mp hu with he|hm
    · subst v; have hz := mass_nonneg c vs ht
      simp only [mass,List.map_cons,List.sum_cons] at *; omega
    · have h' := ih ht hm
      simp only [mass,List.map_cons,List.sum_cons] at *; omega

theorem indicator_sum (vs : List V) (u : V) (k : Int) (hn : vs.Nodup) :
    mass (fun v=>if v=u then k else 0) vs=(if u∈vs then k else 0) := by
  induction vs with
  | nil => simp [mass]
  | cons v vs ih =>
    obtain ⟨hn1,hn2⟩ := List.nodup_cons.mp hn
    have ht := ih hn2
    by_cases he : v=u
    · subst v; simp [mass,hn1] at ht ⊢; omega
    · simp [mass,he,Ne.symm he] at ht ⊢
      exact ht

theorem mass_delta (vs : List V) (e : Move V) (hn : vs.Nodup) (hs : e.1∈vs) :
    mass (delta e) vs=(if e.2∈vs then 1 else 0)-2 := by
  have h1 := indicator_sum vs e.2 1 hn
  have h2 := indicator_sum vs e.1 (-2) hn
  have h := mass_add (fun v=>if v=e.2 then 1 else 0) (fun v=>if v=e.1 then -2 else 0) vs
  have he : delta e=(fun v=> (if v=e.2 then 1 else 0)+(if v=e.1 then -2 else 0)) := by
    funext v; unfold delta; split <;> split <;> simp_all
  rw [he,h,h1,h2,ite_eq_left hs]
  omega

def targetCount (vs : List V) (es : List (Move V)) : Nat := (es.filter fun e=>decide (e.2∈vs)).length

theorem mass_net (vs : List V) (es : List (Move V)) (hn : vs.Nodup)
    (hs : ∀ e∈es,e.1∈vs) : mass (net es) vs=(targetCount vs es:Int)-2*es.length := by
  induction es with
  | nil =>
    simp [net,targetCount,mass]
    clear hn hs
    induction vs with
    | nil => rfl
    | cons v vs ih => simp [ih]
  | cons e es ih =>
    have he := mass_delta vs e hn (hs e (by simp))
    have ht := ih (fun f hf=>hs f (by simp [hf]))
    have hh := mass_add (delta e) (net es) vs
    change mass (fun v=>delta e v+net es v) vs= _
    rw [hh,he,ht]
    unfold targetCount
    simp only [List.filter_cons,List.length_cons,Int.natCast_add]
    by_cases h : e.2∈vs <;> simp [h] <;> omega

theorem mass_balance (c : Cfg V) (es : List (Move V)) (vs : List V) (hn : vs.Nodup)
    (hs : ∀ e∈es,e.1∈vs) :
    mass (balance c es) vs=mass c vs+(targetCount vs es:Int)-2*es.length := by
  unfold balance
  rw [mass_add,mass_net vs es hn hs]; omega

theorem all_targets (vs : List V) (es : List (Move V)) (h : targetCount vs es=es.length) :
    ∀ e∈es,e.2∈vs := by
  unfold targetCount at h
  intro e he
  have hh := (List.length_filter_eq_length_iff.mp h) e he
  exact of_decide_eq_true hh

-- A finite rank cannot strictly decrease forever, even on an infinite ambient type.
theorem no_rank_descent (rank : V→Nat) (U : V→Prop)
    (h : ∀ u,U u → ∃ v,U v ∧ rank v<rank u) (u : V) (hu : U u) : False := by
  let P := fun k : Nat => ∀ v : V,U v → rank v=k → False
  have hp : ∀ k,P k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro v hv he
      obtain ⟨w,hw,hl⟩ := h v hv
      exact ih (rank w) (by omega) w hw rfl
  exact hp (rank u) u hu rfl

def RankOK (rank : V→Nat) (d : Cfg V) (es : List (Move V)) : Prop :=
    ∀ u∈sources es,d u=0 → ∃ e∈es,e.1=u ∧ rank e.2<rank u

theorem available (rank : V→Nat) (c d : Cfg V) (es : List (Move V))
    (hne : es≠[]) (hbal : d=balance c es) (hd : ∀ v,0≤d v)
    (hr : RankOK rank d es) : ∃ u∈sources es,2≤c u := by
  classical
  by_cases h : ∃ u∈sources es,2≤c u
  · exact h
  · have hc : ∀ u∈sources es,c u≤1 := by
      intro u hu; by_cases h' : 2≤c u
      · exact False.elim (h ⟨u,hu,h'⟩)
      · omega
    let vs := sources es
    have hs : ∀ e∈es,e.1∈vs := fun e he=>(source_mem es e.1).mpr ⟨e,he,rfl⟩
    have hn := sources_nodup es
    have hlen := sources_len es
    change vs.length≤es.length at hlen
    have hm := mass_le_length c vs hc
    have hz := mass_nonneg d vs (fun v _=>hd v)
    have hi := List.length_filter_le (fun e : Move V=>decide (e.2∈vs)) es
    change targetCount vs es≤es.length at hi
    have hb := mass_balance c es vs hn hs
    rw [← hbal] at hb
    have h0 : mass d vs=0 := by omega
    have htarget : targetCount vs es=es.length := by omega
    have hzero : ∀ v∈vs,d v=0 := by
      intro v hv
      have hh := mass_ge_member d vs (fun w _=>hd w) v hv
      have h' := hd v
      omega
    have hall := all_targets vs es htarget
    have hdesc : ∀ u,u∈vs → ∃ v,v∈vs ∧ rank v<rank u := by
      intro u hu
      obtain ⟨e,he,_,hl⟩ := hr u hu (hzero u hu)
      exact ⟨e.2,hall e he,hl⟩
    cases es with
    | nil => contradiction
    | cons e rest => exact False.elim (no_rank_descent rank (fun u=>u∈vs) hdesc e.1 (hs e (by simp)))


theorem net_erase (es : List (Move V)) (e : Move V) (he : e∈es) (v : V) :
    net (es.erase e) v+delta e v=net es v := by
  induction es with
  | nil => simp at he
  | cons f fs ih =>
    by_cases h : f=e
    · subst f; rw [List.erase_cons_head]; simp only [net]; omega
    · have ht : e∈fs := by simpa [Ne.symm h] using he
      have hh := ih ht
      rw [List.erase_cons_tail (by simpa using h)]
      simp only [net]; omega

theorem balance_erase (c : Cfg V) (es : List (Move V)) (e : Move V) (he : e∈es) :
    balance (advance c e) (es.erase e)=balance c es := by
  funext v
  have h := net_erase es e he v
  simp only [advance,balance]; omega

theorem advance_nonneg (c : Cfg V) (e : Move V) (hc : ∀ v,0≤c v) (he : 2≤c e.1) :
    ∀ v,0≤advance c e v := by
  intro v
  have hv := hc v
  unfold advance delta
  by_cases h : v=e.1
  · subst v; simp only [ite_true]; split <;> omega
  · rw [ite_eq_right h]; split <;> omega

theorem old_source (es : List (Move V)) (e : Move V) (v : V) (hv : v∈sources (es.erase e)) :
    v∈sources es := by
  obtain ⟨f,hf,he⟩ := (source_mem (es.erase e) v).mp hv
  exact (source_mem es v).mpr ⟨f,List.mem_of_mem_erase hf,he⟩

-- If a source has any nondecreasing edge, use one of those first.
-- Otherwise every remaining edge at that source is already decreasing.
theorem choose_safe (rank : V→Nat) (d : Cfg V) (es : List (Move V)) (u : V)
    (hu : u∈sources es) (hr : RankOK rank d es) :
    ∃ e∈es,e.1=u ∧ RankOK rank d (es.erase e) := by
  classical
  by_cases hb : ∃ e∈es,e.1=u ∧ rank u≤rank e.2
  · obtain ⟨e,he,hs,hle⟩ := hb
    refine ⟨e,he,hs,?_⟩
    intro v hv hz
    obtain ⟨f,hf,hfs,hlt⟩ := hr v (old_source es e v hv) hz
    have hne : f≠e := by
      intro h; subst f
      have hvu : v=u := hfs.symm.trans hs
      rw [hvu] at hlt; omega
    exact ⟨f,(List.mem_erase_of_ne hne).mpr hf,hfs,hlt⟩
  · obtain ⟨e,he,hs⟩ := (source_mem es u).mp hu
    refine ⟨e,he,hs,?_⟩
    intro v hv hz
    by_cases hvu : v=u
    · subst v
      obtain ⟨f,hf,hfs⟩ := (source_mem (es.erase e) u).mp hv
      have hlt : rank f.2<rank u := by
        by_cases h : rank u≤rank f.2
        · exact False.elim (hb ⟨f,List.mem_of_mem_erase hf,hfs,h⟩)
        · omega
      exact ⟨f,hf,hfs,hlt⟩
    · obtain ⟨f,hf,hfs,hlt⟩ := hr v (old_source es e v hv) hz
      have hne : f≠e := by
        intro h; subst f; exact hvu (hfs.symm.trans hs)
      exact ⟨f,(List.mem_erase_of_ne hne).mpr hf,hfs,hlt⟩

-- Exec records an actual ordering of precisely the supplied multiset of moves.
-- It removes one occurrence at each legal step.
inductive Exec (adj : V→V→Prop) : List (Move V) → Cfg V → Cfg V → Prop where
  | nil (c : Cfg V) : Exec adj [] c c
  | step {es : List (Move V)} {c d : Cfg V} {e : Move V} :
      e∈es → adj e.1 e.2 → e.1≠e.2 → 2≤c e.1 →
      Exec adj (es.erase e) (advance c e) d → Exec adj es c d

theorem schedule_rank (adj : V→V→Prop) (rank : V→Nat) (es : List (Move V))
    (c d : Cfg V) (hc : ∀ v,0≤c v) (hd : ∀ v,0≤d v)
    (hb : d=balance c es) (ha : ∀ e∈es,adj e.1 e.2 ∧ e.1≠e.2)
    (hr : RankOK rank d es) : Exec adj es c d := by
  by_cases hn : es=[]
  · subst es
    have he : d=c := by rw [hb]; funext v; simp [balance,net]
    rw [he]; exact Exec.nil c
  · obtain ⟨u,hu,hu2⟩ := available rank c d es hn hb hd hr
    obtain ⟨e,he,hes,hr'⟩ := choose_safe rank d es u hu hr
    obtain ⟨ha',hne⟩ := ha e he
    have h2 : 2≤c e.1 := by rw [hes]; exact hu2
    refine Exec.step he ha' hne h2 ?_
    exact schedule_rank adj rank (es.erase e) (advance c e) d
      (advance_nonneg c e hc h2) hd
      (hb.trans (balance_erase c es e he).symm)
      (fun f hf=>ha f (List.mem_of_mem_erase hf)) hr'
termination_by es.length
decreasing_by
  rw [List.length_erase_of_mem he]
  have := List.length_pos_iff.mpr hn
  omega

-- Reachability by edges in the positive-count list. A length-zero path is
-- permitted precisely at a vertex of the final positive support.
inductive PathTo (es : List (Move V)) (d : Cfg V) : V → Nat → Prop where
  | done {u : V} : 0<d u → PathTo es d u 0
  | step {u v : V} {k : Nat} : (u,v)∈es → PathTo es d v k → PathTo es d u (k+1)

def Reaches (es : List (Move V)) (d : Cfg V) (u : V) : Prop := ∃ k,PathTo es d u k

theorem min_nat (P : Nat→Prop) (h : ∃ k,P k) : ∃ k,P k ∧ ∀ l,P l→k≤l := by
  classical
  obtain ⟨k,hk⟩ := h
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hsmall : ∃ l,l<k ∧ P l
    · obtain ⟨l,hl,hP⟩ := hsmall; exact ih l hl hP
    · refine ⟨k,hk,?_⟩
      intro l hP
      by_cases hl : l<k
      · exact False.elim (hsmall ⟨l,hl,hP⟩)
      · omega

noncomputable def rankOf (es : List (Move V)) (d : Cfg V) (u : V) : Nat := by
  classical
  exact if h : Reaches es d u then Classical.choose (min_nat (PathTo es d u) h) else 0

theorem rankOf_min (es : List (Move V)) (d : Cfg V) (u : V) (h : Reaches es d u) :
    PathTo es d u (rankOf es d u) ∧ ∀ k,PathTo es d u k→rankOf es d u≤k := by
  classical
  unfold rankOf
  rw [dite_eq_left h]
  exact Classical.choose_spec (min_nat (PathTo es d u) h)

theorem reaches_rank (es : List (Move V)) (d : Cfg V)
    (h : ∀ u∈sources es,Reaches es d u) : RankOK (rankOf es d) d es := by
  intro u hu hz
  have hp := rankOf_min es d u (h u hu)
  generalize he : rankOf es d u=k at hp
  cases hp.1 with
  | done hpos => omega
  | @step u v k hm hpath =>
    have hv := (rankOf_min es d v ⟨k,hpath⟩).2 k hpath
    exact ⟨(u,v),hm,rfl,by change rankOf es d v<k+1; omega⟩

theorem schedule (adj : V→V→Prop) (es : List (Move V)) (c d : Cfg V)
    (hc : ∀ v,0≤c v) (hd : ∀ v,0≤d v) (hb : d=balance c es)
    (ha : ∀ e∈es,adj e.1 e.2 ∧ e.1≠e.2)
    (hr : ∀ u∈sources es,Reaches es d u) : Exec adj es c d :=
  schedule_rank adj (rankOf es d) es c d hc hd hb ha (reaches_rank es d hr)


theorem exec_balance (adj : V→V→Prop) {es : List (Move V)} {c d : Cfg V}
    (h : Exec adj es c d) : d=balance c es := by
  induction h with
  | nil c => funext v; simp [balance,net]
  | @step es c d e he ha hn h2 rec ih => exact ih.trans (balance_erase c es e he)

theorem exec_nonneg (adj : V→V→Prop) {es : List (Move V)} {c d : Cfg V}
    (h : Exec adj es c d) (hc : ∀ v,0≤c v) : ∀ v,0≤d v := by
  induction h with
  | nil => exact hc
  | @step es c d e he ha hn h2 rec ih => exact ih (advance_nonneg c e hc h2)

theorem exec_edges (adj : V→V→Prop) {es : List (Move V)} {c d : Cfg V}
    (h : Exec adj es c d) : ∀ e∈es,adj e.1 e.2 ∧ e.1≠e.2 := by
  induction h with
  | nil => simp
  | @step es c d e he ha hn h2 rec ih =>
    intro f hf
    by_cases h : f=e
    · subst f; exact ⟨ha,hn⟩
    · exact ih f ((List.mem_erase_of_ne h).mpr hf)

theorem PathTo.mono {es fs : List (Move V)} {d : Cfg V} {u : V} {k : Nat}
    (h : PathTo es d u k) (hs : es⊆fs) : PathTo fs d u k := by
  induction h with
  | done hp => exact PathTo.done hp
  | step he hp ih => exact PathTo.step (hs he) ih

theorem no_out_net_nonneg (es : List (Move V)) (v : V) (h : ∀ e∈es,e.1≠v) : 0≤net es v := by
  induction es with
  | nil => simp [net]
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun f hf=>h f (by simp [hf]))
    simp only [net,delta,ite_eq_right (Ne.symm he)]
    split <;> omega

-- Necessity: the destination of an executed move either moves later or retains
-- a positive pebble at the end. Induction traces each incident vertex to support.
theorem exec_paths (adj : V→V→Prop) {es : List (Move V)} {c d : Cfg V}
    (h : Exec adj es c d) (hc : ∀ v,0≤c v) :
    ∀ e∈es,Reaches es d e.1 ∧ Reaches es d e.2 := by
  induction h with
  | nil => simp
  | @step es c d e he ha hn h2 rec ih =>
    have hc' := advance_nonneg c e hc h2
    have hb := exec_balance adj rec
    have hs : es.erase e⊆es := fun _ h=>List.mem_of_mem_erase h
    have hp : Reaches es d e.2 := by
      by_cases hout : e.2∈sources (es.erase e)
      · obtain ⟨f,hf,hfs⟩ := (source_mem (es.erase e) e.2).mp hout
        obtain ⟨k,hp⟩ := (ih hc' f hf).1
        rw [hfs] at hp
        exact ⟨k,hp.mono hs⟩
      · have hnot : ∀ f∈es.erase e,f.1≠e.2 := by
          intro f hf hfs
          exact hout ((source_mem (es.erase e) e.2).mpr ⟨f,hf,hfs⟩)
        have hnet := no_out_net_nonneg (es.erase e) e.2 hnot
        have hv : 0≤c e.2 := hc _
        have hdest : 0<advance c e e.2 := by simp [advance,delta,Ne.symm hn]; omega
        have hd : 0<d e.2 := by rw [hb]; simp only [balance]; omega
        exact ⟨0,PathTo.done hd⟩
    intro f hf
    by_cases hfe : f=e
    · subst f
      obtain ⟨k,hp'⟩ := hp
      exact ⟨⟨k+1,PathTo.step he hp'⟩,⟨k,hp'⟩⟩
    · obtain ⟨⟨k,hp1⟩,⟨l,hp2⟩⟩ := ih hc' f ((List.mem_erase_of_ne hfe).mpr hf)
      exact ⟨⟨k,hp1.mono hs⟩,⟨l,hp2.mono hs⟩⟩

-- Full equivalence, not just a sufficient integer relaxation.
theorem exec_iff (adj : V→V→Prop) (es : List (Move V)) (c d : Cfg V)
    (hc : ∀ v,0≤c v) :
    Exec adj es c d ↔
    (∀ v,0≤d v) ∧ d=balance c es ∧ (∀ e∈es,adj e.1 e.2 ∧ e.1≠e.2) ∧
      (∀ e∈es,Reaches es d e.1 ∧ Reaches es d e.2) := by
  constructor
  · intro h
    exact ⟨exec_nonneg adj h hc,exec_balance adj h,exec_edges adj h,exec_paths adj h hc⟩
  · rintro ⟨hd,hb,ha,hr⟩
    apply schedule adj es c d hc hd hb ha
    intro u hu
    obtain ⟨e,he,hs⟩ := (source_mem es u).mp hu
    rw [← hs]; exact (hr e he).1

-- Literal Nat count-vector moves, exactly the source's consume-two/create-one game.
abbrev NatCfg (V : Type) := V→Nat

def NatStep (adj : V→V→Prop) (c d : NatCfg V) : Prop :=
    ∃ u v,adj u v ∧ 2≤c u ∧ ∀ x,d x=if x=u then c x-2 else if x=v then c x+1 else c x

inductive NatReach (adj : V→V→Prop) : NatCfg V → NatCfg V → Prop where
  | refl (c : NatCfg V) : NatReach adj c c
  | tail {c d f : NatCfg V} : NatReach adj c d → NatStep adj d f → NatReach adj c f

def toNatCfg (c : Cfg V) : NatCfg V := fun v=>(c v).toNat

theorem natStep_advance (adj : V→V→Prop) (c : Cfg V) (e : Move V)
    (hc : ∀ v,0≤c v) (ha : adj e.1 e.2) (hn : e.1≠e.2) (h2 : 2≤c e.1) :
    NatStep adj (toNatCfg c) (toNatCfg (advance c e)) := by
  refine ⟨e.1,e.2,ha,?_,?_⟩
  · unfold toNatCfg; omega
  · intro x
    have hcx := hc x
    have hax := advance_nonneg c e hc h2 x
    have h1 := Int.toNat_of_nonneg hcx
    have h2' := Int.toNat_of_nonneg hax
    unfold toNatCfg
    by_cases hs : x=e.1
    · subst x
      simp only [ite_true,advance,delta,ite_eq_right hn] at h2' ⊢
      omega
    · by_cases ht : x=e.2
      · subst x
        simp only [ite_true,ite_eq_right hs,advance,delta] at h2' ⊢
        omega
      · simp only [ite_eq_right hs,ite_eq_right ht,advance,delta] at h2' ⊢
        omega

theorem natReach_trans (adj : V→V→Prop) {c d f : NatCfg V}
    (h : NatReach adj c d) (s : NatReach adj d f) : NatReach adj c f := by
  induction s with
  | refl => exact h
  | tail _ hstep ih => exact NatReach.tail ih hstep

theorem exec_natReach (adj : V→V→Prop) {es : List (Move V)} {c d : Cfg V}
    (h : Exec adj es c d) (hc : ∀ v,0≤c v) : NatReach adj (toNatCfg c) (toNatCfg d) := by
  induction h with
  | nil => exact NatReach.refl _
  | @step es c d e he ha hn h2 rec ih =>
    have hs := natStep_advance adj c e hc ha hn h2
    exact natReach_trans adj (NatReach.tail (NatReach.refl _) hs) (ih (advance_nonneg c e hc h2))

def ofNatCfg (c : NatCfg V) : Cfg V := fun v=>(c v:Int)

@[simp] theorem toNat_ofNatCfg (c : NatCfg V) : toNatCfg (ofNatCfg c)=c := by
  funext v; simp [toNatCfg,ofNatCfg]

theorem nat_schedule (adj : V→V→Prop) (es : List (Move V)) (c d : NatCfg V)
    (hb : ∀ v,(d v:Int)=(c v:Int)+net es v)
    (ha : ∀ e∈es,adj e.1 e.2 ∧ e.1≠e.2)
    (hr : ∀ e∈es,Reaches es (ofNatCfg d) e.1) : NatReach adj c d := by
  have hc : ∀ v,0≤ofNatCfg c v := by intro v; simp [ofNatCfg]
  have hd : ∀ v,0≤ofNatCfg d v := by intro v; simp [ofNatCfg]
  have hbal : ofNatCfg d=balance (ofNatCfg c) es := by funext v; exact hb v
  have hrs : ∀ u∈sources es,Reaches es (ofNatCfg d) u := by
    intro u hu; obtain ⟨e,he,hes⟩ := (source_mem es u).mp hu
    rw [← hes]; exact hr e he
  have h := schedule adj es (ofNatCfg c) (ofNatCfg d) hc hd hbal ha hrs
  simpa only [toNat_ofNatCfg] using exec_natReach adj h hc

-- Same literal Fin(2n+1) adjacency as the independent all-n lower proof.
def cycleAdj {n : Nat} (u v : Fin (2*n+1)) : Prop :=
    u.val+1=v.val ∨ v.val+1=u.val ∨ (u.val=0 ∧ v.val=2*n) ∨ (v.val=0 ∧ u.val=2*n)

theorem cycleAdj_ne {n : Nat} (hn : 1≤n) {u v : Fin (2*n+1)} (ha : cycleAdj u v) : u≠v := by
  intro h; subst v; unfold cycleAdj at ha; omega

def Stacked {V : Type} (c : NatCfg V) : Prop := ∃ v,0<c v ∧ ∀ u,u≠v→c u=0

theorem literal_cycle_schedule (n : Nat) (hn : 1≤n) (es : List (Move (Fin (2*n+1))))
    (c d : NatCfg (Fin (2*n+1))) (hb : ∀ v,(d v:Int)=(c v:Int)+net es v)
    (ha : ∀ e∈es,cycleAdj e.1 e.2) (hr : ∀ e∈es,Reaches es (ofNatCfg d) e.1)
    (hs : Stacked d) : ∃ f,NatReach cycleAdj c f ∧ Stacked f :=
  ⟨d,nat_schedule cycleAdj es c d hb (fun e he=>⟨ha e he,cycleAdj_ne hn (ha e he)⟩) hr,hs⟩

#print axioms mass_balance
#print axioms available
#print axioms choose_safe
#print axioms schedule_rank
#print axioms reaches_rank
#print axioms schedule
#print axioms exec_iff
#print axioms nat_schedule
#print axioms literal_cycle_schedule
end LastExit29
