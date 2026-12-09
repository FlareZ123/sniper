import Std

/-!
# Metered parking with optimal local repair (Agent 2)
Preferences and positions are one-based; queues are newest-first.
No relocation may put a car below its own preference. The entrant parks
before the oldest excess car departs, exactly as in the original definition.
The executable repair moves an eligible car into the rightmost vacancy,
choosing its original position as far right as possible, only if the usual
first-free rule would fail.
-/
namespace MeteredRelocation
abbrev Car := Nat × Nat
abbrev Queue := List Car

def valid (n : Nat) (q : Queue) : Prop :=
  (q.map Prod.snd).Nodup ∧ ∀ c ∈ q, 1 ≤ c.1 ∧ c.1 ≤ c.2 ∧ c.2 ≤ n

def hall (n : Nat) (ps : List Nat) : Prop :=
  ∀ h : Nat, 1 ≤ h → h ≤ n + 1 →
    (ps.filter (fun p => decide (h ≤ p))).length ≤ n + 1 - h

def free (n : Nat) (q : Queue) : List Nat :=
  (List.range' 1 n).filter (fun x => !(q.map Prod.snd).contains x)

def eligible (q : Queue) (f : Nat) : List Nat :=
  (q.filter (fun c => decide (c.1 ≤ f ∧ f < c.2))).map Prod.snd

def relocate (q : Queue) (f g : Nat) : Queue :=
  q.map (fun c => if c.2 = g then (c.1, f) else c)

theorem free_mem (n : Nat) (q : Queue) (x : Nat) :
    x ∈ free n q ↔ 1 ≤ x ∧ x ≤ n ∧ x ∉ q.map Prod.snd := by
  simp only [free, List.mem_filter, List.mem_range', Bool.not_eq_true',
    Bool.eq_false_iff]
  constructor
  · rintro ⟨⟨i, hi, hx⟩, hn⟩
    simp at hx
    exact ⟨by omega, by omega, fun h => hn (List.contains_iff_mem.mpr h)⟩
  · rintro ⟨h1, h2, hn⟩
    exact ⟨⟨x - 1, by omega, by simp; omega⟩, fun h => hn (List.contains_iff_mem.mp h)⟩

theorem eligible_mem (q : Queue) (f g : Nat) :
    g ∈ eligible q f ↔ ∃ c ∈ q, c.2 = g ∧ c.1 ≤ f ∧ f < g := by
  simp only [eligible, List.mem_map, List.mem_filter, decide_eq_true_eq]
  constructor
  · rintro ⟨c, ⟨hc, h1, h2⟩, rfl⟩
    exact ⟨c, hc, rfl, h1, h2⟩
  · rintro ⟨c, hc, rfl, h1, h2⟩
    exact ⟨c, ⟨hc, h1, h2⟩, rfl⟩

theorem valid_hall {n : Nat} {q : Queue} (hv : valid n q) :
    hall n (q.map Prod.fst) := by
  intro h hh hn
  let r := q.filter (fun c => decide (h ≤ c.1))
  have hd : (r.map Prod.snd).Nodup :=
    hv.1.sublist ((List.filter_sublist (p := fun c : Car => decide (h ≤ c.1)) (l := q)).map Prod.snd)
  have hs : r.map Prod.snd ⊆ List.range' h (n + 1 - h) := by
    intro x hx
    obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hx
    obtain ⟨hq, hp⟩ := List.mem_filter.mp hc
    have hb := hv.2 c hq
    have hp' : h ≤ c.1 := of_decide_eq_true hp
    apply List.mem_range'.2
    exact ⟨c.2 - h, by omega, by simp; omega⟩
  have hl := hd.length_le_of_subset hs
  simp only [List.length_map, List.length_range'] at hl
  rw [List.filter_map, List.length_map]
  exact hl

theorem same_site {q : Queue} (hd : (q.map Prod.snd).Nodup)
    {a b : Car} (ha : a ∈ q) (hb : b ∈ q) (he : a.2 = b.2) : a = b := by
  induction q with
  | nil => simp at ha
  | cons c cs ih =>
    simp only [List.map_cons, List.nodup_cons] at hd
    rcases List.mem_cons.mp ha with hac | ha'
    · rcases List.mem_cons.mp hb with hbc | hb'
      · exact hac.trans hbc.symm
      · exact False.elim (hd.1 (show c.2 ∈ cs.map Prod.snd from
          (congrArg Prod.snd hac ▸ he).symm ▸ List.mem_map_of_mem hb'))
    · rcases List.mem_cons.mp hb with hbc | hb'
      · exact False.elim (hd.1 (show c.2 ∈ cs.map Prod.snd from
          (he.trans (congrArg Prod.snd hbc)) ▸ List.mem_map_of_mem ha'))
      · exact ih hd.2 ha' hb' 

theorem relocate_prefs (q : Queue) (f g : Nat) :
    (relocate q f g).map Prod.fst = q.map Prod.fst := by
  simp only [relocate, List.map_map]
  apply List.map_congr_left
  intro c hc
  simp only [Function.comp_apply]
  split <;> rfl

theorem relocate_sites (q : Queue) (f g : Nat) :
    (relocate q f g).map Prod.snd = (q.map Prod.snd).map (fun x => if x = g then f else x) := by
  simp only [relocate, List.map_map]
  apply List.map_congr_left
  intro c hc
  simp only [Function.comp_apply]
  split <;> rfl

theorem relocate_valid {n f g : Nat} {q : Queue} (hv : valid n q)
    (hf : f ∈ free n q) (hg : g ∈ eligible q f) : valid n (relocate q f g) := by
  obtain ⟨hf1, hfn, hfo⟩ := (free_mem n q f).mp hf
  obtain ⟨a, ha, hag, hap, hfg⟩ := (eligible_mem q f g).mp hg
  constructor
  · rw [relocate_sites]
    unfold List.Nodup
    rw [List.pairwise_map]
    refine hv.1.imp_of_mem ?_
    intro x y hx hy hne
    change (if x = g then f else x) ≠ (if y = g then f else y)
    by_cases h1 : x = g <;> by_cases h2 : y = g
    · exact (hne (h1.trans h2.symm)).elim
    · simp [h1, h2]
      intro e
      exact hfo (e ▸ hy)
    · simp [h1, h2]
      intro e
      exact hfo (e ▸ hx)
    · simp [h1, h2, hne]
  · intro c hc
    obtain ⟨b, hb, hbc⟩ := List.mem_map.mp hc
    have vb := hv.2 b hb
    split at hbc
    · rename_i hbg
      have he := same_site hv.1 hb ha (hbg.trans hag.symm)
      subst b
      subst c
      exact ⟨vb.1, hap, hfn⟩
    · subst c
      exact vb

theorem relocate_frees {n f g : Nat} {q : Queue} (hv : valid n q)
    (hg : g ∈ eligible q f) : g ∈ free n (relocate q f g) := by
  obtain ⟨a, ha, hag, _, hfg⟩ := (eligible_mem q f g).mp hg
  have va := hv.2 a ha
  apply (free_mem n (relocate q f g) g).2
  refine ⟨by omega, by omega, ?_⟩
  rw [relocate_sites]
  intro h
  obtain ⟨x, _, he⟩ := List.mem_map.mp h
  by_cases hx : x = g <;> simp [hx] at he
  omega

theorem add_valid {n p x : Nat} {q : Queue} (hv : valid n q)
    (hp : 1 ≤ p) (hpx : p ≤ x) (hx : x ∈ free n q) : valid n ((p,x)::q) := by
  obtain ⟨_, hxn, hxo⟩ := (free_mem n q x).mp hx
  constructor
  · simp [List.nodup_cons, hxo, hv.1]
  · intro c hc
    rcases List.mem_cons.mp hc with rfl | hc
    · exact ⟨hp, hpx, hxn⟩
    · exact hv.2 c hc

theorem hall_free {n p : Nat} {q : Queue} (hv : valid n q) (hp : 1 ≤ p)
    (hh : hall n (p :: q.map Prod.fst)) : (free n q).max?.isSome := by
  cases he : (free n q).max? with
  | some f => simp
  | none =>
    have he' := List.max?_eq_none_iff.mp he
    have hs : List.range' 1 n ⊆ q.map Prod.snd := by
      intro x hx
      obtain ⟨i, hi, heq⟩ := List.mem_range'.mp hx
      simp at heq
      by_cases hn : x ∈ q.map Prod.snd
      · exact hn
      ·
        have hf := (free_mem n q x).2 ⟨by omega, by omega, hn⟩
        rw [he'] at hf
        simp at hf
    have hl := (List.nodup_range' (s := 1) (n := n)).length_le_of_subset hs
    simp only [List.length_range', List.length_map] at hl
    have ha := hh 1 (by omega) (by omega)
    have hfilter : (q.map Prod.fst).filter (fun p => decide (1 ≤ p)) = q.map Prod.fst := by
      apply List.filter_eq_self.mpr
      intro x hx
      obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hx
      exact decide_eq_true (hv.2 c hc).1
    simp only [List.filter_cons, decide_eq_true hp, ite_true, hfilter, List.length_cons,
      List.length_map] at ha
    omega

theorem hall_eligible {n p f : Nat} {q : Queue} (_hv : valid n q)
    (hh : hall n (p :: q.map Prod.fst)) (hf : (free n q).max? = some f)
    (hfp : f < p) : (eligible q f).max?.isSome := by
  obtain ⟨hfmem, hfmax⟩ := List.max?_eq_some_iff.mp hf
  obtain ⟨_, hfn, _⟩ := (free_mem n q f).mp hfmem
  cases he : (eligible q f).max? with
  | some g => simp
  | none =>
    have he' := List.max?_eq_none_iff.mp he
    let r := q.filter (fun c => decide (f+1 ≤ c.1))
    have hs : List.range' (f+1) (n-f) ⊆ r.map Prod.snd := by
      intro x hx
      obtain ⟨i, hi, hxi⟩ := List.mem_range'.mp hx
      simp at hxi
      have hxf : f < x := by omega
      have hxn : x ≤ n := by omega
      have hocc : x ∈ q.map Prod.snd := by
        by_cases hn : x ∈ q.map Prod.snd
        · exact hn
        · exact False.elim ((Nat.not_le_of_lt hxf) (hfmax x ((free_mem n q x).2 ⟨by omega,hxn,hn⟩)))
      obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hocc
      have hcp : f+1 ≤ c.1 := by
        by_cases hbad : f+1 ≤ c.1
        · exact hbad
        · have hec := (eligible_mem q f c.2).2 ⟨c,hc,rfl,by omega,hxf⟩
          rw [he'] at hec
          simp at hec
      exact List.mem_map.mpr ⟨c,List.mem_filter.mpr ⟨hc,decide_eq_true hcp⟩,rfl⟩
    have hl := (List.nodup_range' (s := f+1) (n := n-f)).length_le_of_subset hs
    simp only [List.length_range', List.length_map] at hl
    have ha := hh (f+1) (by omega) (by omega)
    have hfp' : f+1 ≤ p := by omega
    simp only [List.filter_cons, decide_eq_true hfp', ite_true, List.length_cons,
      List.filter_map, List.length_map] at ha
    change r.length + 1 ≤ n+1-(f+1) at ha
    omega

/-- Ordinary first vacant position weakly above p. -/
def first (n p : Nat) (q : Queue) : Option Nat :=
  ((free n q).filter (fun x => decide (p ≤ x))).min?

/-- Fuel is only a termination device; n+1 is sufficient on every valid state. -/
def insertRepair (n p : Nat) (fuel : Nat) (q : Queue) : Option Queue :=
  match fuel with
  | 0 => none
  | k+1 =>
    match first n p q with
    | some x => some ((p,x)::q)
    | none =>
      match (free n q).max? with
      | none => none
      | some f =>
        match (eligible q f).max? with
        | none => none
        | some g => insertRepair n p k (relocate q f g)

def insert (n p : Nat) (q : Queue) : Option Queue := insertRepair n p (n+1) q

theorem first_sound {n p x : Nat} {q : Queue} (hx : first n p q = some x) :
    x ∈ free n q ∧ p ≤ x := by
  obtain ⟨hm, _⟩ := List.min?_eq_some_iff.mp hx
  obtain ⟨hf, hp⟩ := List.mem_filter.mp hm
  exact ⟨hf, of_decide_eq_true hp⟩

theorem first_none_lt {n p f : Nat} {q : Queue} (he : first n p q = none)
    (hf : f ∈ free n q) : f < p := by
  have he' := List.min?_eq_none_iff.mp he
  by_cases hp : p ≤ f
  · have hm : f ∈ (free n q).filter (fun x => decide (p ≤ x)) := List.mem_filter.mpr ⟨hf, decide_eq_true hp⟩
    rw [he'] at hm
    simp at hm
  · omega

theorem repair_sound {n p k : Nat} {q out : Queue} (hv : valid n q) (hp : 1 ≤ p)
    (he : insertRepair n p k q = some out) :
    valid n out ∧ out.map Prod.fst = p :: q.map Prod.fst := by
  induction k generalizing q with
  | zero => simp [insertRepair] at he
  | succ k ih =>
    cases hx : first n p q with
    | some x =>
      simp only [insertRepair, hx, Option.some.injEq] at he
      subst out
      obtain ⟨hf,hpx⟩ := first_sound hx
      exact ⟨add_valid hv hp hpx hf,rfl⟩
    | none =>
      cases hf : (free n q).max? with
      | none => simp [insertRepair,hx,hf] at he
      | some f =>
        cases hg : (eligible q f).max? with
        | none => simp [insertRepair,hx,hf,hg] at he
        | some g =>
          simp only [insertRepair,hx,hf,hg] at he
          have hv' := relocate_valid hv (List.max?_eq_some_iff.mp hf).1 (List.max?_eq_some_iff.mp hg).1
          obtain ⟨ho, hps⟩ := ih hv' he
          rw [relocate_prefs] at hps
          exact ⟨ho,hps⟩

theorem repair_complete_aux {n p k f : Nat} {q : Queue} (hv : valid n q) (hp : 1 ≤ p)
    (hh : hall n (p :: q.map Prod.fst)) (hf : (free n q).max? = some f)
    (hk : n - f < k) : (insertRepair n p k q).isSome := by
  induction k generalizing q f with
  | zero => omega
  | succ k ih =>
    cases hx : first n p q with
    | some x => simp [insertRepair,hx]
    | none =>
      have hfmem := (List.max?_eq_some_iff.mp hf).1
      have hfp := first_none_lt hx hfmem
      obtain ⟨g,hg⟩ := Option.isSome_iff_exists.mp (hall_eligible hv hh hf hfp)
      have hgmem := (List.max?_eq_some_iff.mp hg).1
      obtain ⟨c,hc,hcg,hcp,hfg⟩ := (eligible_mem q f g).mp hgmem
      have hv' := relocate_valid hv hfmem hgmem
      have hh' : hall n (p :: (relocate q f g).map Prod.fst) := by simpa only [relocate_prefs] using hh
      have hfree := relocate_frees hv hgmem
      obtain ⟨f',hf'⟩ := Option.isSome_iff_exists.mp (hall_free hv' hp hh')
      have hgf' := (List.max?_eq_some_iff.mp hf').2 g hfree
      have hfn := (free_mem n q f).mp hfmem |>.2.1
      have hf'n := ((free_mem n (relocate q f g) f').mp (List.max?_eq_some_iff.mp hf').1).2.1
      have hkn : n - f' < k := by omega
      simp only [insertRepair,hx,hf,hg]
      exact ih hv' hh' hf' hkn

theorem insert_correct {n p : Nat} {q : Queue} (hv : valid n q) (hp : 1 ≤ p) :
    (insert n p q).isSome ↔ hall n (p :: q.map Prod.fst) := by
  constructor
  · intro he
    obtain ⟨out,hout⟩ := Option.isSome_iff_exists.mp he
    obtain ⟨hv',hps⟩ := repair_sound hv hp hout
    rw [← hps]
    exact valid_hall hv'
  · intro hh
    obtain ⟨f,hf⟩ := Option.isSome_iff_exists.mp (hall_free hv hp hh)
    exact repair_complete_aux hv hp hh hf (by omega)

theorem valid_take {n t : Nat} {q : Queue} (hv : valid n q) : valid n (q.take t) := by
  constructor
  · exact hv.1.sublist ((List.take_sublist t q).map Prod.snd)
  · intro c hc
    exact hv.2 c ((List.take_sublist t q).subset hc)

theorem hall_sublist {n : Nat} {ps qs : List Nat} (hh : hall n qs) (hs : ps.Sublist qs) : hall n ps := by
  intro h h1 hn
  exact Nat.le_trans ((hs.filter (fun p => decide (h ≤ p))).length_le) (hh h h1 hn)

/-- Each arrival is inserted before dropping the oldest excess car. -/
def run (n t : Nat) (q : Queue) (ps : List Nat) : Bool :=
  match ps with
  | [] => true
  | p::rest =>
    match insert n p q with
    | none => false
    | some out => run n t (out.take t) rest

/-- Preference-only sliding-window Hall criterion. -/
def windowOK (n t : Nat) (hist : List Nat) (ps : List Nat) : Prop :=
  match ps with
  | [] => True
  | p::rest => hall n (p :: hist.take t) ∧ windowOK n t (p::hist) rest

theorem take_history (p t : Nat) (hist : List Nat) :
    (p :: hist.take t).take t = (p :: hist).take t := by
  cases t with
  | zero => rfl
  | succ t => simp [List.take_take]

theorem run_window {n t : Nat} {q : Queue} {hist ps : List Nat}
    (hv : valid n q) (hq : q.map Prod.fst = hist.take t)
    (hp : ∀ p ∈ ps, 1 ≤ p) : run n t q ps = true ↔ windowOK n t hist ps := by
  induction ps generalizing q hist with
  | nil => simp [run,windowOK]
  | cons p rest ih =>
    have hp0 := hp p (by simp)
    have hpr : ∀ p ∈ rest, 1 ≤ p := fun p h => hp p (by simp [h])
    have hcorrect := insert_correct hv hp0
    rw [hq] at hcorrect
    cases he : insert n p q with
    | none =>
      simp only [run,he,windowOK,Bool.false_eq_true, false_iff]
      intro h
      have hx := hcorrect.mpr h.1
      simp [he] at hx
    | some out =>
      obtain ⟨hv',hps⟩ := repair_sound hv hp0 he
      have hhist : (out.take t).map Prod.fst = (p :: hist).take t := by
        rw [List.map_take,hps,hq,take_history]
      have hhall := hcorrect.mp (by simp [he])
      simp only [run,he,windowOK]
      rw [ih (valid_take hv') hhist hpr]
      exact ⟨fun h => ⟨hhall,h⟩,fun h => h.2⟩

theorem window_nested {n t s : Nat} {hist ps : List Nat} (hts : t ≤ s)
    (hs : windowOK n s hist ps) : windowOK n t hist ps := by
  induction ps generalizing hist with
  | nil => trivial
  | cons p rest ih =>
    exact ⟨hall_sublist hs.1 ((List.take_sublist_take_left hts).cons_cons p),ih hs.2⟩

/-- Public definition of the new metered parking functions. -/
def accepts (n t : Nat) (ps : List Nat) : Bool := run n t [] ps

theorem empty_valid (n : Nat) : valid n [] := by simp [valid]

theorem accepts_iff_window {n t : Nat} {ps : List Nat} (hp : ∀ p ∈ ps, 1 ≤ p) :
    accepts n t ps = true ↔ windowOK n t [] ps :=
  run_window (empty_valid n) (by simp) hp

theorem nested {n t s : Nat} {ps : List Nat} (hp : ∀ p ∈ ps, 1 ≤ p)
    (hts : t ≤ s) (hs : accepts n s ps = true) : accepts n t ps = true :=
  (accepts_iff_window hp).mpr (window_nested hts ((accepts_iff_window hp).mp hs))

/-- The unrepaired first-free process of the original question. -/
def ordinaryTrace (n t : Nat) (q : Queue) (ps : List Nat) : Option (List Queue) :=
  match ps with
  | [] => some []
  | p::rest =>
    match first n p q with
    | none => none
    | some x =>
      let out := (p,x)::q
      (ordinaryTrace n t (out.take t) rest).map (fun trace => out::trace)

/-- The repaired trace, recording states immediately before departures. -/
def repairTrace (n t : Nat) (q : Queue) (ps : List Nat) : Option (List Queue) :=
  match ps with
  | [] => some []
  | p::rest =>
    match insert n p q with
    | none => none
    | some out => (repairTrace n t (out.take t) rest).map (fun trace => out::trace)

theorem insert_agrees {n p x : Nat} {q : Queue} (hx : first n p q = some x) :
    insert n p q = some ((p,x)::q) := by simp [insert,insertRepair,hx]

theorem trace_agrees {n t : Nat} {q : Queue} {ps : List Nat} {tr : List Queue}
    (he : ordinaryTrace n t q ps = some tr) : repairTrace n t q ps = some tr := by
  induction ps generalizing q tr with
  | nil => simpa [ordinaryTrace,repairTrace] using he
  | cons p rest ih =>
    cases hx : first n p q with
    | none => simp [ordinaryTrace,hx] at he
    | some x =>
      cases hz : ordinaryTrace n t (((p,x)::q).take t) rest with
      | none => simp [ordinaryTrace,hx,hz] at he
      | some z =>
        simp [ordinaryTrace,hx,hz] at he
        subst tr
        simp [repairTrace,insert_agrees hx,ih hz]

theorem trace_run {n t : Nat} {q : Queue} {ps : List Nat} :
    (repairTrace n t q ps).isSome = run n t q ps := by
  induction ps generalizing q with
  | nil => rfl
  | cons p rest ih =>
    cases he : insert n p q with
    | none => simp [repairTrace,run,he]
    | some out =>
      cases hz : repairTrace n t (out.take t) rest <;>
        simp [repairTrace,run,he,← ih (q := out.take t),hz]

theorem ordinary_included {n t : Nat} {ps : List Nat}
    (h : (ordinaryTrace n t [] ps).isSome) : accepts n t ps = true := by
  obtain ⟨tr,htr⟩ := Option.isSome_iff_exists.mp h
  have he := trace_agrees htr
  unfold accepts
  rw [← trace_run (n := n) (t := t) (q := []) (ps := ps)] <;> simp [he]

/-- Capacity for repeated identical preferences. -/
theorem hall_replicate {n p k : Nat} (hp : 1 ≤ p) (hpn : p ≤ n) :
    hall n (List.replicate k p) ↔ k ≤ n + 1 - p := by
  constructor
  · intro h
    have he := h p hp (by omega)
    simpa [List.filter_replicate] using he
  · intro hk h h1 hn
    rw [List.filter_replicate]
    by_cases hhp : h ≤ p
    · simp [hhp]
      omega
    · simp [hhp]

theorem window_replicate_safe {n t p a m : Nat} (hp : 1 ≤ p) (hpn : p ≤ n)
    (ht : t + 1 ≤ n + 1 - p) :
    windowOK n t (List.replicate a p) (List.replicate m p) := by
  induction m generalizing a with
  | zero => trivial
  | succ m ih =>
    rw [List.replicate_succ]
    change hall n (p :: (List.replicate a p).take t) ∧
      windowOK n t (p :: List.replicate a p) (List.replicate m p)
    rw [List.take_replicate,← List.replicate_succ,← List.replicate_succ]
    exact ⟨(hall_replicate hp hpn).mpr (by omega),ih⟩

theorem window_replicate_bound {n s p a m : Nat} (hp : 1 ≤ p) (hpn : p ≤ n)
    (hm : 1 ≤ m) (hh : windowOK n s (List.replicate a p) (List.replicate m p)) :
    1 + min s (a+m-1) ≤ n+1-p := by
  induction m generalizing a with
  | zero => omega
  | succ m ih =>
    rw [List.replicate_succ] at hh
    change hall n (p :: (List.replicate a p).take s) ∧
      windowOK n s (p :: List.replicate a p) (List.replicate m p) at hh
    rw [List.take_replicate,← List.replicate_succ,← List.replicate_succ] at hh
    cases m with
    | zero =>
      have hb := (hall_replicate hp hpn).mp hh.1
      simpa [Nat.add_comm] using hb
    | succ m =>
      have hb := ih (a := a+1) (by omega) hh.2
      simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hb

theorem strict_witness {n t s m : Nat} (hnt : t < n) (hts : t < s)
    (hm : t + 2 ≤ m) :
    accepts n t (List.replicate m (n-t)) = true ∧
    accepts n s (List.replicate m (n-t)) = false := by
  have hp : ∀ p ∈ List.replicate m (n-t), 1 ≤ p := by
    intro p h
    have he := (List.mem_replicate.mp h).2
    omega
  constructor
  · apply (accepts_iff_window hp).mpr
    exact window_replicate_safe (a := 0) (by omega) (by omega) (by omega)
  · cases he : accepts n s (List.replicate m (n-t)) with
    | false => rfl
    | true =>
      have hw : windowOK n s (List.replicate 0 (n-t)) (List.replicate m (n-t)) :=
        (accepts_iff_window hp).mp he
      have hb := window_replicate_bound (a := 0) (by omega) (by omega) (by omega) hw
      omega

example : accepts 2 1 [1,1,2] = true := by decide
example : ordinaryTrace 2 1 [] [1,1,2] = none := by decide

#print axioms insert_correct
#print axioms accepts_iff_window
#print axioms nested
#print axioms trace_agrees
#print axioms ordinary_included
#print axioms strict_witness

/-! ## Minimality among sequential legal relocations -/

def frontierStep (q : Queue) (f : Nat) : Nat :=
  match q with
  | [] => f
  | c::cs => max (if c.1 ≤ f then c.2 else f) (frontierStep cs f)

theorem frontier_ge (q : Queue) (f : Nat) : f ≤ frontierStep q f := by
  induction q with
  | nil => exact Nat.le_refl f
  | cons c cs ih => exact Nat.le_trans ih (Nat.le_max_right ..)

theorem frontier_car {q : Queue} {f : Nat} {c : Car} (hc : c ∈ q) (hp : c.1 ≤ f) :
    c.2 ≤ frontierStep q f := by
  induction q with
  | nil => simp at hc
  | cons d ds ih =>
    rcases List.mem_cons.mp hc with rfl | hc'
    · simpa [frontierStep,hp] using (Nat.le_max_left c.2 (frontierStep ds f))
    · exact Nat.le_trans (ih hc') (Nat.le_max_right ..)

theorem frontier_le {q : Queue} {f F : Nat} (hf : f ≤ F)
    (hc : ∀ c ∈ q, c.1 ≤ f → c.2 ≤ F) : frontierStep q f ≤ F := by
  induction q with
  | nil => exact hf
  | cons d ds ih =>
    simp only [frontierStep,Nat.max_le]
    constructor
    · split
      · exact hc d (by simp) (by assumption)
      · exact hf
    · exact ih (fun c hm => hc c (by simp [hm]))

theorem frontier_mono {q : Queue} {f F : Nat} (h : f ≤ F) : frontierStep q f ≤ frontierStep q F :=
  frontier_le (Nat.le_trans h (frontier_ge q F)) (fun _ hc hp => frontier_car hc (Nat.le_trans hp h))

def sameAbove (q q0 : Queue) (f : Nat) : Prop :=
  ∀ c : Car, f < c.2 → (c ∈ q ↔ c ∈ q0)

def vacanciesBounded (n : Nat) (q : Queue) (f : Nat) : Prop :=
  ∀ x ∈ free n q, x ≤ f

theorem frontier_same {q q0 : Queue} {f : Nat} (h : sameAbove q q0 f) :
    frontierStep q f = frontierStep q0 f := by
  apply Nat.le_antisymm
  · apply frontier_le (frontier_ge q0 f)
    intro c hc hp
    by_cases hfc : f < c.2
    · exact frontier_car ((h c hfc).mp hc) hp
    · exact Nat.le_trans (by omega) (frontier_ge q0 f)
  · apply frontier_le (frontier_ge q f)
    intro c hc hp
    by_cases hfc : f < c.2
    · exact frontier_car ((h c hfc).mpr hc) hp
    · exact Nat.le_trans (by omega) (frontier_ge q f)

theorem frontier_max {q : Queue} {f g : Nat} (h : (eligible q f).max? = some g) :
    frontierStep q f = g := by
  obtain ⟨hm,hmax⟩ := List.max?_eq_some_iff.mp h
  obtain ⟨c,hc,hcg,hcp,hfg⟩ := (eligible_mem q f g).mp hm
  apply Nat.le_antisymm
  · apply frontier_le (by omega)
    intro d hd hdp
    by_cases hfd : f < d.2
    · exact hmax d.2 ((eligible_mem q f d.2).mpr ⟨d,hd,rfl,hdp,hfd⟩)
    · omega
  · rw [← hcg]
    exact frontier_car hc hcp

theorem above_relocate {q : Queue} {f g F : Nat} (hf : f ≤ F) (hg : g ≤ F) :
    sameAbove (relocate q f g) q F := by
  intro c hc
  constructor
  · intro hm
    obtain ⟨d,hd,he⟩ := List.mem_map.mp hm
    by_cases hdg : d.2 = g
    · simp [hdg] at he
      have he' := congrArg Prod.snd he
      simp at he'
      omega
    · simp [hdg] at he
      simpa [← he] using hd
  · intro hm
    have hcg : c.2 ≠ g := by omega
    exact List.mem_map.mpr ⟨c,hm,by simp [hcg]⟩

theorem free_after {n f g x : Nat} {q : Queue} (hx : x ∈ free n (relocate q f g)) :
    x ∈ free n q ∨ x = g := by
  obtain ⟨hx1,hxn,hxne⟩ := (free_mem n (relocate q f g) x).mp hx
  by_cases hxg : x = g
  · exact Or.inr hxg
  · left
    apply (free_mem n q x).mpr ⟨hx1,hxn,?_⟩
    intro hm
    apply hxne
    rw [relocate_sites]
    exact List.mem_map.mpr ⟨x,hm,by simp [hxg]⟩

/-- A legal move to any vacancy, in either direction. -/
def legalMove (n : Nat) (q : Queue) (f g : Nat) : Prop :=
  f ∈ free n q ∧ ∃ c ∈ q, c.2 = g ∧ c.1 ≤ f

theorem frontier_one_move {n F f g : Nat} {q q0 : Queue}
    (ha : sameAbove q q0 F) (hb : vacanciesBounded n q F) (hm : legalMove n q f g) :
    sameAbove (relocate q f g) q0 (frontierStep q0 F) ∧
    vacanciesBounded n (relocate q f g) (frontierStep q0 F) := by
  obtain ⟨hf,c,hc,hcg,hcp⟩ := hm
  have hfF := hb f hf
  have hF := frontier_ge q0 F
  have hgF : g ≤ frontierStep q0 F := by
    by_cases h : F < g
    · have horig := (ha c (by omega)).mp hc
      rw [← hcg]
      exact frontier_car horig (Nat.le_trans hcp hfF)
    · omega
  have hfa : f ≤ frontierStep q0 F := by omega
  constructor
  · intro d hd
    exact (above_relocate hfa hgF d hd).trans (ha d (by omega))
  · intro x hx
    rcases free_after hx with hx | rfl
    · exact Nat.le_trans (hb x hx) hF
    · exact hgF

def iterateFrontier (q : Queue) (f : Nat) : Nat → Nat
  | 0 => f
  | k+1 => frontierStep q (iterateFrontier q f k)

theorem iterate_le {q : Queue} {f i j : Nat} (h : i ≤ j) :
    iterateFrontier q f i ≤ iterateFrontier q f j := by
  induction j with
  | zero =>
    have hi : i = 0 := by omega
    simp [hi]
  | succ j ih =>
    by_cases h' : i ≤ j
    · exact Nat.le_trans (ih h') (frontier_ge ..)
    · have he : i = j+1 := by omega
      simp [he]

theorem iterate_succ_start (q : Queue) (f k : Nat) :
    iterateFrontier q (frontierStep q f) k = iterateFrontier q f (k+1) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [iterateFrontier,ih]

/-- All legal sequences of k individual moves; no greedy restriction. -/
inductive Moves (n : Nat) : Queue → Nat → Queue → Prop where
  | nil (q : Queue) : Moves n q 0 q
  | cons {q q' : Queue} {f g k : Nat} : legalMove n q f g →
      Moves n (relocate q f g) k q' → Moves n q (k+1) q'

theorem all_moves_bound {n f k : Nat} {q q0 q' : Queue}
    (ha : sameAbove q q0 f) (hb : vacanciesBounded n q f)
    (h : Moves n q k q') :
    sameAbove q' q0 (iterateFrontier q0 f k) ∧
    vacanciesBounded n q' (iterateFrontier q0 f k) := by
  induction h generalizing f with
  | nil => exact ⟨ha,hb⟩
  | cons hm hs ih =>
    obtain ⟨ha',hb'⟩ := frontier_one_move ha hb hm
    simpa only [iterate_succ_start] using ih ha' hb'

theorem greedy_max_after {n f g : Nat} {q : Queue} (hv : valid n q)
    (hf : (free n q).max? = some f) (hg : (eligible q f).max? = some g) :
    (free n (relocate q f g)).max? = some g := by
  obtain ⟨hfm,hfmax⟩ := List.max?_eq_some_iff.mp hf
  obtain ⟨hgm,_⟩ := List.max?_eq_some_iff.mp hg
  obtain ⟨c,hc,hcg,hcp,hfg⟩ := (eligible_mem q f g).mp hgm
  apply List.max?_eq_some_iff.mpr
  constructor
  · exact relocate_frees hv hgm
  · intro x hx
    rcases free_after hx with hx | rfl
    · exact Nat.le_trans (hfmax x hx) (by omega)
    · exact Nat.le_refl _

/-- The length of the actual greedy repair path, if insertion succeeds. -/
def repairCount (n p : Nat) (fuel : Nat) (q : Queue) : Option Nat :=
  match fuel with
  | 0 => none
  | k+1 =>
    match first n p q with
    | some _ => some 0
    | none =>
      match (free n q).max? with
      | none => none
      | some f =>
        match (eligible q f).max? with
        | none => none
        | some g => (repairCount n p k (relocate q f g)).map (fun r => r+1)

theorem count_success {n p fuel : Nat} {q : Queue} :
    (repairCount n p fuel q).isSome = (insertRepair n p fuel q).isSome := by
  induction fuel generalizing q with
  | zero => rfl
  | succ fuel ih =>
    cases hx : first n p q with
    | some x => simp [repairCount,insertRepair,hx]
    | none =>
      cases hf : (free n q).max? with
      | none => simp [repairCount,insertRepair,hx,hf]
      | some f =>
        cases hg : (eligible q f).max? with
        | none => simp [repairCount,insertRepair,hx,hf,hg]
        | some g =>
          cases hz : repairCount n p fuel (relocate q f g) <;>
            simp [repairCount,insertRepair,hx,hf,hg,← ih (q := relocate q f g),hz]

/-- The greedy path first reaches the threshold exactly at its move count. -/
theorem greedy_first_reach {n p fuel k f : Nat} {q q0 : Queue}
    (hv : valid n q) (ha : sameAbove q q0 f) (hf : (free n q).max? = some f)
    (hk : repairCount n p fuel q = some k) :
    p ≤ iterateFrontier q0 f k ∧
    ∀ j, j < k → iterateFrontier q0 f j < p := by
  induction fuel generalizing q f k with
  | zero => simp [repairCount] at hk
  | succ fuel ih =>
    cases hx : first n p q with
    | some x =>
      simp [repairCount,hx] at hk
      subst k
      have hs := first_sound hx
      exact ⟨Nat.le_trans hs.2 ((List.max?_eq_some_iff.mp hf).2 x hs.1),by omega⟩
    | none =>
      cases hg : (eligible q f).max? with
      | none => simp [repairCount,hx,hf,hg] at hk
      | some g =>
        cases hr : repairCount n p fuel (relocate q f g) with
        | none => simp [repairCount,hx,hf,hg,hr] at hk
        | some r =>
          simp [repairCount,hx,hf,hg,hr] at hk
          subst k
          obtain ⟨hfm,hfmax⟩ := List.max?_eq_some_iff.mp hf
          have hgm := (List.max?_eq_some_iff.mp hg).1
          obtain ⟨c,hc,hcg,hcp,hfg⟩ := (eligible_mem q f g).mp hgm
          have hstep : frontierStep q0 f = g := (frontier_same ha).symm.trans (frontier_max hg)
          have hag : sameAbove (relocate q f g) q0 g := by
            intro d hd
            exact (above_relocate (by omega) (Nat.le_refl g) d hd).trans (ha d (by omega))
          have hv' := relocate_valid hv hfm hgm
          have hf' := greedy_max_after hv hf hg
          obtain ⟨hreach,hbefore⟩ := ih hv' hag hf' hr
          constructor
          · rw [← iterate_succ_start,hstep]
            exact hreach
          · intro j hj
            cases j with
            | zero => exact first_none_lt hx hfm
            | succ j =>
              rw [← iterate_succ_start,hstep]
              exact hbefore j (by omega)

theorem greedy_minimal {n p fuel k f j : Nat} {q out : Queue}
    (hv : valid n q) (hf : (free n q).max? = some f)
    (hk : repairCount n p fuel q = some k)
    (hm : Moves n q j out) (hp : ∃ x ∈ free n out, p ≤ x) : k ≤ j := by
  have ha : sameAbove q q f := fun _ _ => Iff.rfl
  obtain ⟨_,hbound⟩ := all_moves_bound ha (List.max?_eq_some_iff.mp hf).2 hm
  obtain ⟨x,hx,hpx⟩ := hp
  have hreach := Nat.le_trans hpx (hbound x hx)
  obtain ⟨_,hbefore⟩ := greedy_first_reach hv ha hf hk
  by_cases h : k ≤ j
  · exact h
  · have hlt : j < k := by omega
    have hb := hbefore j hlt
    omega

#print axioms count_success
#print axioms greedy_first_reach
#print axioms greedy_minimal

end MeteredRelocation
