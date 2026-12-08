import Std

/-! Saturated phase model for n=t+1. A slot is (historical demand, site).
The first slot is the vacant current arrival phase; the tail lists active
phases in cyclic future-arrival order, oldest first. All n sites occur once.
Swapping the vacancy with a tail occupant is legal for actual preferences
bounded above by the historical demands. After insertion the list rotates.
This file proves the historical-Hall step, exact epoch cost bound, and
no-repair comparator obstruction. The manuscript proves the physical phase
correspondence and whole-word competitive charging. -/
namespace SaturatedHistory67
abbrev Slot := Nat × Nat
abbrev Slots := List Slot

def fits (q : Slots) : Prop := ∀ a ∈ q, 1 ≤ a.1 ∧ a.1 ≤ a.2

def valid (n : Nat) (q : Slots) : Prop :=
  (q.map Prod.snd).Perm (List.range' 1 n) ∧ fits q

def vacValid (n f : Nat) (q : Slots) : Prop :=
  (f :: q.map Prod.snd).Perm (List.range' 1 n) ∧ fits q

def hall (n : Nat) (ps : List Nat) : Prop :=
  ∀ h : Nat, 1 ≤ h → h ≤ n+1 →
    (ps.filter (fun p => decide (h ≤ p))).length ≤ n+1-h

/-- Hall sufficiency at a blocked current phase. -/
theorem eligible_exists {n p f : Nat} {q : Slots}
    (hv : vacValid n f q) (hb : f < p)
    (hh : hall n (p :: q.map Prod.fst)) :
    ∃ a ∈ q, a.1 ≤ f ∧ f < a.2 := by
  have hf : f ∈ List.range' 1 n := hv.1.mem_iff.mp (by simp)
  have hf' := List.mem_range'_1.mp hf
  by_cases hn : ∃ a ∈ q, a.1 ≤ f ∧ f < a.2
  · exact hn
  · exfalso
    let r := q.filter (fun c => decide (f+1 ≤ c.1))
    have hs : List.range' (f+1) (n-f) ⊆ r.map Prod.snd := by
      intro x hx
      have hx' := List.mem_range'_1.mp hx
      have hxr : x ∈ List.range' 1 n := List.mem_range'_1.mpr ⟨by omega,by omega⟩
      have hxq : x ∈ q.map Prod.snd := by
        have hm := hv.1.mem_iff.mpr hxr
        rcases List.mem_cons.mp hm with he | he
        · omega
        · exact he
      obtain ⟨c,hc,hcx⟩ := List.mem_map.mp hxq
      have hpc : f+1 ≤ c.1 := by
        by_cases hc' : f+1 ≤ c.1
        · exact hc'
        · exact False.elim (hn ⟨c,hc,by omega,by omega⟩)
      exact List.mem_map.mpr ⟨c,List.mem_filter.mpr ⟨hc,decide_eq_true hpc⟩,hcx⟩
    have hl := (List.nodup_range' (s := f+1) (n := n-f)).length_le_of_subset hs
    simp only [List.length_range',List.length_map] at hl
    have hcap := hh (f+1) (by omega) (by omega)
    have hp : f+1 ≤ p := by omega
    simp only [List.filter_cons,decide_eq_true hp,ite_true,List.length_cons,
      List.filter_map,List.length_map] at hcap
    change r.length+1 ≤ n+1-(f+1) at hcap
    omega

private theorem vacancy_swap_perm (f g : Nat) (l r : List Nat) :
    (g :: (l ++ f :: r)).Perm (f :: (l ++ g :: r)) := by
  have h1 : (g::f::(l++r)).Perm (g::(l++f::r)) :=
    List.Perm.cons g (List.perm_cons_append_cons f (List.Perm.refl _))
  have h2 : (f::g::(l++r)).Perm (f::(l++g::r)) :=
    List.Perm.cons f (List.perm_cons_append_cons g (List.Perm.refl _))
  exact h1.symm.trans ((List.Perm.swap f g (l++r)).trans h2)

theorem swap_valid {n f g a : Nat} {l r : Slots}
    (hv : vacValid n f (l++(a,g)::r)) (ha : a ≤ f) :
    vacValid n g (l++(a,f)::r) := by
  constructor
  · have hp := hv.1
    simp only [List.map_append,List.map_cons] at hp ⊢
    exact (vacancy_swap_perm f g (l.map Prod.snd) (r.map Prod.snd)).trans hp
  · intro c hc
    rcases List.mem_append.mp hc with hl | hr
    · exact hv.2 c (List.mem_append_left _ hl)
    · rcases List.mem_cons.mp hr with he | hm
      · subst c
        exact ⟨(hv.2 (a,g) (by simp)).1,ha⟩
      · exact hv.2 c (by simp [hm])

/-- A repair ends immediately once the current vacancy is at least p.
Every step uses a car with historical demand at most the vacancy. -/
inductive Fill (p : Nat) : Nat → Slots → Nat → Slots → Nat → Prop
  | done {f : Nat} {q : Slots} : p ≤ f → Fill p f q f q 0
  | swap {f a g v c : Nat} {l r out : Slots} :
      f < p → a ≤ f → f < g →
      Fill p g (l++(a,f)::r) v out c →
      Fill p f (l++(a,g)::r) v out (c+1)

theorem fill_cost {p f g c : Nat} {q out : Slots}
    (h : Fill p f q g out c) : c ≤ p-f := by
  induction h with
  | done hp => omega
  | swap hb ha hg hr ih => omega

theorem fill_demands {p f g c : Nat} {q out : Slots}
    (h : Fill p f q g out c) : out.map Prod.fst = q.map Prod.fst := by
  induction h with
  | done => rfl
  | swap hb ha hg hr ih => simpa using ih

theorem fill_final {p f g c : Nat} {q out : Slots}
    (h : Fill p f q g out c) : p ≤ g := by
  induction h with
  | done hp => exact hp
  | swap hb ha hg hr ih => exact ih

theorem fill_valid {n p f g c : Nat} {q out : Slots}
    (h : Fill p f q g out c) (hv : vacValid n f q) : vacValid n g out := by
  induction h with
  | done => exact hv
  | swap hb ha hg hr ih => exact ih (swap_valid hv ha)

theorem fill_exists_aux (k : Nat) {n p f : Nat} {q : Slots}
    (hk : p-f ≤ k) (hv : vacValid n f q)
    (hh : hall n (p::q.map Prod.fst)) :
    ∃ g out c, Fill p f q g out c := by
  induction k generalizing f q with
  | zero => exact ⟨f,q,0,Fill.done (by omega)⟩
  | succ k ih =>
    by_cases hp : p ≤ f
    · exact ⟨f,q,0,Fill.done hp⟩
    · obtain ⟨a,ha,ha1,ha2⟩ := eligible_exists hv (by omega) hh
      obtain ⟨l,r,he⟩ := List.append_of_mem ha
      subst q
      obtain ⟨d,g⟩ := a
      have hv' : vacValid n g (l++(d,f)::r) := swap_valid hv ha1
      have hh' : hall n (p::(l++(d,f)::r).map Prod.fst) := by simpa using hh
      obtain ⟨v,out,c,hfill⟩ := ih (f := g) (q := l++(d,f)::r) (by omega) hv' hh'
      exact ⟨v,out,c+1,Fill.swap (by omega) ha1 ha2 hfill⟩

theorem fill_exists {n p f : Nat} {q : Slots}
    (hv : vacValid n f q) (hh : hall n (p::q.map Prod.fst)) :
    ∃ g out c, Fill p f q g out c ∧ c ≤ p-f ∧
      p ≤ g ∧ vacValid n g out ∧ out.map Prod.fst = q.map Prod.fst := by
  obtain ⟨g,out,c,h⟩ := fill_exists_aux (p-f) (Nat.le_refl _) hv hh
  exact ⟨g,out,c,h,fill_cost h,fill_final h,fill_valid h hv,fill_demands h⟩

theorem valid_rotate {n f h : Nat} {q : Slots}
    (hv : vacValid n f q) (hh : 1 ≤ h) (hf : h ≤ f) :
    valid n (q++[(h,f)]) := by
  constructor
  · simp only [List.map_append,List.map_cons,List.map_nil]
    exact (List.perm_append_comm (l₁ := q.map Prod.snd) (l₂ := [f])).trans hv.1
  · intro c hc
    rcases List.mem_append.mp hc with hq | hs
    · exact hv.2 c hq
    · simp at hs
      subst c
      exact ⟨hh,hf⟩

theorem head_vac_valid {n h f : Nat} {q : Slots}
    (hv : valid n ((h,f)::q)) : vacValid n f q := by
  exact ⟨hv.1,fun c hc => hv.2 c (by simp [hc])⟩

/-- On a feasible history, repair using the historical demands then rotate.
The old vacant phase's stored demand increases to max h p. -/
inductive HistStep (p : Nat) : Slots → Slots → Nat → Prop
  | go {h f g c : Nat} {q out : Slots} : h ≤ f →
      Fill p f q g out c → HistStep p ((h,f)::q) (out++[(max h p,g)]) c

theorem history_step_exists {n p h f : Nat} {q : Slots}
    (hv : valid n ((h,f)::q))
    (hh : hall n (max h p :: q.map Prod.fst)) :
    ∃ out c, HistStep p ((h,f)::q) out c ∧ valid n out := by
  have hhf := hv.2 (h,f) (by simp)
  have hq := head_vac_valid hv
  by_cases hp : p ≤ f
  · exact ⟨q++[(max h p,f)],0,HistStep.go hhf.2 (Fill.done hp),
      valid_rotate hq (by omega) (by omega)⟩
  · have hh' : hall n (p::q.map Prod.fst) := by
      rw [Nat.max_eq_right (by omega : h ≤ p)] at hh
      exact hh
    obtain ⟨g,out,c,hfill,_,hg,hvo,_⟩ := fill_exists hq hh'
    exact ⟨out++[(max h p,g)],c,HistStep.go hhf.2 hfill,
      valid_rotate hvo (by omega) (by omega)⟩

def demandSum (q : Slots) : Nat := (q.map Prod.fst).sum

theorem history_step_cost {p c : Nat} {q out : Slots}
    (h : HistStep p q out c) : demandSum q + c ≤ demandSum out := by
  cases h with
  | @go h f g c q out hh hf =>
    have hc := fill_cost hf
    have hd := fill_demands hf
    simp only [demandSum,List.map_cons,List.sum_cons,List.map_append,List.map_nil,List.sum_append,hd]
    omega

inductive Epoch : List Nat → Slots → Slots → Nat → Prop
  | nil (q : Slots) : Epoch [] q q 0
  | cons {p : Nat} {ps : List Nat} {q mid out : Slots} {c d : Nat} :
      HistStep p q mid c → Epoch ps mid out d → Epoch (p::ps) q out (c+d)

theorem epoch_cost {ps : List Nat} {q out : Slots} {c : Nat}
    (h : Epoch ps q out c) : demandSum q + c ≤ demandSum out := by
  induction h with
  | nil => simp
  | cons hs hr ih =>
    have hb := history_step_cost hs
    omega

private theorem perm_sum {l r : List Nat} (h : l.Perm r) : l.sum = r.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap x y l => simp [Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

private theorem fits_sum {q : Slots} (h : fits q) :
    q.length ≤ demandSum q ∧ demandSum q ≤ (q.map Prod.snd).sum := by
  induction q with
  | nil => simp [demandSum]
  | cons a q ih =>
    have ha := h a (by simp)
    obtain ⟨hl,hu⟩ := ih (fun c hc => h c (by simp [hc]))
    simp only [demandSum,List.map_cons,List.sum_cons,List.length_cons] at *
    omega

theorem valid_sum_bounds {n : Nat} {q : Slots} (h : valid n q) :
    n ≤ demandSum q ∧ demandSum q ≤ n+n*(n-1)/2 := by
  have hl := h.1.length_eq
  have hs := perm_sum h.1
  have hb := fits_sum h.2
  simp only [List.length_map,List.length_range'] at hl
  rw [List.sum_range'] at hs
  simp only [Nat.mul_one] at hs
  exact ⟨by omega,by omega⟩

/-- One successful historical epoch uses at most n(n-1)/2 moves. -/
theorem epoch_bound {n : Nat} {ps : List Nat} {q out : Slots} {c : Nat}
    (h : Epoch ps q out c) (hi : valid n q) (ho : valid n out) :
    c ≤ n*(n-1)/2 := by
  have hb := epoch_cost h
  have hl := (valid_sum_bounds hi).1
  have hu := (valid_sum_bounds ho).2
  omega

/-- Hall necessity for a valid historical phase assignment. -/
theorem valid_hall {n : Nat} {q : Slots} (hv : valid n q) :
    hall n (q.map Prod.fst) := by
  intro h hh hn
  let r := q.filter (fun c => decide (h ≤ c.1))
  have hd : (q.map Prod.snd).Nodup := hv.1.nodup_iff.mpr (List.nodup_range' (s := 1) (n := n))
  have hd' : (r.map Prod.snd).Nodup := hd.sublist (List.Sublist.map _ (List.filter_sublist ..))
  have hs : r.map Prod.snd ⊆ List.range' h (n+1-h) := by
    intro x hx
    obtain ⟨c,hc,hcx⟩ := List.mem_map.mp hx
    obtain ⟨hcq,hcf⟩ := List.mem_filter.mp hc
    have hcd := hv.2 c hcq
    have hhp : h ≤ c.1 := of_decide_eq_true hcf
    have hcm : c.2 ∈ List.range' 1 n := hv.1.mem_iff.mp (List.mem_map.mpr ⟨c,hcq,rfl⟩)
    have hcb := List.mem_range'_1.mp hcm
    exact List.mem_range'_1.mpr ⟨by omega,by omega⟩
  have hl := hd'.length_le_of_subset hs
  simp only [List.length_map,List.length_range'] at hl
  simp only [List.filter_map,List.length_map]
  exact hl

/-- The historical update of demands alone is independent of relocations. -/
def update (p : Nat) : List Nat → List Nat
  | [] => []
  | h::q => q++[max h p]

def updates : List Nat → List Nat → List Nat
  | [],q => q
  | p::ps,q => updates ps (update p q)

/-- A zero-repair comparator rotates the same fixed phase-to-site bijection.
The historical demand in the current phase is updated by max. -/
inductive ZeroRun : List Nat → Slots → Slots → Prop
  | nil (q : Slots) : ZeroRun [] q q
  | cons {p h f : Nat} {ps : List Nat} {q out : Slots} :
      p ≤ f → ZeroRun ps (q++[(max h p,f)]) out →
      ZeroRun (p::ps) ((h,f)::q) out

theorem zero_run_valid {n : Nat} {ps : List Nat} {q out : Slots}
    (h : ZeroRun ps q out) (hv : valid n q) : valid n out := by
  induction h with
  | nil => exact hv
  | @cons p h f ps q out hp hz ih =>
    have hh := hv.2 (h,f) (by simp)
    exact ih (valid_rotate (head_vac_valid hv) (by omega) (by omega))

theorem zero_run_demands {ps : List Nat} {q out : Slots}
    (h : ZeroRun ps q out) : out.map Prod.fst = updates ps (q.map Prod.fst) := by
  induction h with
  | nil => rfl
  | cons hp hz ih => simpa [updates,update] using ih

/-- If the historical Hall test ever fails, no zero-relocation comparator
starting with the same initial demand vector and any valid phase permutation
can have accepted the epoch's requests. -/
theorem reset_forces_move {n : Nat} {ps : List Nat} {q out : Slots}
    (hv : valid n q) (hbad : ¬ hall n (updates ps (q.map Prod.fst))) :
    ¬ ZeroRun ps q out := by
  intro hz
  have hf := valid_hall (zero_run_valid hz hv)
  rw [zero_run_demands hz] at hf
  exact hbad hf

#print axioms eligible_exists
#print axioms fill_exists
#print axioms history_step_exists
#print axioms history_step_cost
#print axioms epoch_bound
#print axioms valid_hall
#print axioms reset_forces_move
end SaturatedHistory67
