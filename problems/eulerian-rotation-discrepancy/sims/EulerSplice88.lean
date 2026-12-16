import Std

/-! Independent finite-list Euler tour bridge. Parallel edges and loops are allowed;
edge occurrences are preserved by List.Perm, not collapsed to a set. -/
namespace EulerSplice88
variable {V L : Type} [DecidableEq V]
structure Arc (V L : Type) where
  src : V
  dst : V
  label : L

def out (v : V) (es : List (Arc V L)) : Nat :=
  es.countP (fun e => decide (e.src = v))
def inc (v : V) (es : List (Arc V L)) : Nat :=
  es.countP (fun e => decide (e.dst = v))
def delta (v s : V) : Nat := if s = v then 1 else 0

@[simp] theorem out_nil (v : V) : out v ([] : List (Arc V L)) = 0 := rfl
@[simp] theorem inc_nil (v : V) : inc v ([] : List (Arc V L)) = 0 := rfl
@[simp] theorem out_cons (v : V) (e : Arc V L) (es : List (Arc V L)) :
    out v (e :: es) = out v es + delta v e.src := by
  simp [out, delta, List.countP_cons]
@[simp] theorem inc_cons (v : V) (e : Arc V L) (es : List (Arc V L)) :
    inc v (e :: es) = inc v es + delta v e.dst := by
  simp [inc, delta, List.countP_cons]
@[simp] theorem out_append (v : V) (a b : List (Arc V L)) :
    out v (a ++ b) = out v a + out v b := by simp [out, List.countP_append]
@[simp] theorem inc_append (v : V) (a b : List (Arc V L)) :
    inc v (a ++ b) = inc v a + inc v b := by simp [inc, List.countP_append]

theorem out_perm {a b : List (Arc V L)} (h : a.Perm b) (v : V) :
    out v a = out v b := h.countP_eq _
theorem inc_perm {a b : List (Arc V L)} (h : a.Perm b) (v : V) :
    inc v a = inc v b := h.countP_eq _

def Walk (s : V) (es : List (Arc V L)) (t : V) : Prop :=
  match es with
  | [] => s = t
  | e :: tail => e.src = s ∧ Walk e.dst tail t

def Balanced (es : List (Arc V L)) : Prop := ∀ v, out v es = inc v es

def Defect (es : List (Arc V L)) (s t : V) : Prop :=
  ∀ v, out v es + delta v s = inc v es + delta v t

omit [DecidableEq V] in
theorem walk_append {a b : List (Arc V L)} {s t u : V}
    (ha : Walk s a t) (hb : Walk t b u) : Walk s (a ++ b) u := by
  induction a generalizing s with
  | nil =>
    change s = t at ha
    subst s
    simpa using hb
  | cons e es ih =>
    change e.src = s ∧ Walk e.dst es t at ha
    exact ⟨ha.1, ih ha.2⟩

theorem walk_counts {es : List (Arc V L)} {s t : V}
    (h : Walk s es t) (v : V) :
    out v es + delta v t = inc v es + delta v s := by
  induction es generalizing s with
  | nil =>
    change s = t at h
    subst s
    simp
  | cons e es ih =>
    change e.src = s ∧ Walk e.dst es t at h
    have h' := ih h.2
    rw [out_cons, inc_cons, h.1]
    omega

theorem closed_balanced {es : List (Arc V L)} {s : V} (h : Walk s es s) :
    Balanced es := by
  intro v
  have := walk_counts h v
  omega

theorem pick_source {es : List (Arc V L)} {v : V} (h : 0 < out v es) :
    ∃ e rest, e.src = v ∧ es.Perm (e :: rest) := by
  induction es with
  | nil => simp at h
  | cons a as ih =>
    by_cases ha : a.src = v
    · exact ⟨a, as, ha, List.Perm.refl _⟩
    · have hp : 0 < out v as := by simpa [delta, ha] using h
      obtain ⟨e, rest, he, hperm⟩ := ih hp
      exact ⟨e, a :: rest, he, (hperm.cons a).trans (List.Perm.swap e a rest)⟩

theorem close_defect (es : List (Arc V L)) (s t : V) (h : Defect es s t) :
    ∃ trail rest, es.Perm (trail ++ rest) ∧ Walk t trail s := by
  by_cases hst : t = s
  · exact ⟨[], es, List.Perm.refl _, hst⟩
  · have hout : 0 < out t es := by
      have ht := h t
      simp [delta, Ne.symm hst] at ht
      omega
    obtain ⟨e, rest, he, hperm⟩ := pick_source hout
    have hr : Defect rest s e.dst := by
      intro v
      have hv := h v
      rw [out_perm hperm v, inc_perm hperm v, out_cons, inc_cons, he] at hv
      omega
    obtain ⟨trail, rem, hp, hw⟩ := close_defect rest s e.dst hr
    exact ⟨e :: trail, rem, hperm.trans (hp.cons e), ⟨he, hw⟩⟩
termination_by es.length
decreasing_by
  have hl := hperm.length_eq
  simp at hl
  omega

theorem extract_circuit (es : List (Arc V L)) (s : V) (hb : Balanced es)
    (hout : 0 < out s es) :
    ∃ trail rest, trail ≠ [] ∧ es.Perm (trail ++ rest) ∧
      Walk s trail s ∧ Balanced rest := by
  obtain ⟨e, rem, he, hp⟩ := pick_source hout
  have hd : Defect rem s e.dst := by
    intro v
    have hv := hb v
    rw [out_perm hp v, inc_perm hp v, out_cons, inc_cons, he] at hv
    omega
  obtain ⟨tail, rest, hp', hw⟩ := close_defect rem s e.dst hd
  have hperm : es.Perm ((e :: tail) ++ rest) := hp.trans (hp'.cons e)
  have hwalk : Walk s (e :: tail) s := ⟨he, hw⟩
  refine ⟨e :: tail, rest, by simp, hperm, hwalk, ?_⟩
  intro v
  have h1 := hb v
  have h2 := closed_balanced hwalk v
  rw [out_perm hperm v, inc_perm hperm v, out_append, inc_append] at h1
  omega


/-- The nonzero-degree vertices of the underlying multigraph lie in one
component. The cut formulation allows arbitrary predicates, and ignores isolated
vertices. It is equivalent to weak connectivity on the edge support. -/
def Connected (es : List (Arc V L)) : Prop :=
  ∀ p : V → Prop, (∀ e ∈ es, p e.src ↔ p e.dst) →
    ∀ a ∈ es, ∀ b ∈ es, p a.src → p b.src

def Occurs (v : V) (es : List (Arc V L)) : Prop := ∃ e ∈ es, e.src = v

theorem occurs_iff_out_pos {v : V} {es : List (Arc V L)} :
    Occurs v es ↔ 0 < out v es := by
  simp [Occurs, out, List.countP_pos_iff]

theorem incoming_iff_inc_pos {v : V} {es : List (Arc V L)} :
    (∃ e ∈ es, e.dst = v) ↔ 0 < inc v es := by
  simp [inc, List.countP_pos_iff]

theorem closed_both_endpoints {es : List (Arc V L)} {s : V}
    (h : Walk s es s) (e : Arc V L) (he : e ∈ es) :
    Occurs e.src es ∧ Occurs e.dst es := by
  have hi : 0 < inc e.dst es := incoming_iff_inc_pos.mp ⟨e, he, rfl⟩
  have ho : 0 < out e.dst es := by rw [closed_balanced h]; exact hi
  exact ⟨⟨e, he, rfl⟩, occurs_iff_out_pos.mpr ho⟩

theorem splice {trail extra : List (Arc V L)} {s t v : V}
    (hw : Walk s trail t) (hocc : Occurs v trail) (he : Walk v extra v) :
    ∃ merged, Walk s merged t ∧ (trail ++ extra).Perm merged := by
  induction trail generalizing s with
  | nil => simp [Occurs] at hocc
  | cons a as ih =>
    change a.src = s ∧ Walk a.dst as t at hw
    by_cases hv : a.src = v
    · have hvs : v = s := hv.symm.trans hw.1
      have he' : Walk s extra s := by simpa only [hvs] using he
      have hw' : Walk s (a :: as) t := hw
      exact ⟨extra ++ (a :: as), walk_append he' hw', List.perm_append_comm⟩
    · have ht : Occurs v as := by
        obtain ⟨e, hem, hev⟩ := hocc
        rcases List.mem_cons.mp hem with rfl | hem
        · exact False.elim (hv hev)
        · exact ⟨e, hem, hev⟩
      obtain ⟨merged, hm, hp⟩ := ih hw.2 ht
      exact ⟨a :: merged, ⟨hw.1, hm⟩, hp.cons a⟩

theorem shared_source {es trail rest : List (Arc V L)} {s : V}
    (hc : Connected es) (hp : es.Perm (trail ++ rest))
    (hw : Walk s trail s) (ht : trail ≠ []) (hr : rest ≠ [])
    (hb : Balanced rest) : ∃ v, Occurs v trail ∧ 0 < out v rest := by
  classical
  apply Classical.byContradiction
  intro hn
  have hno : ∀ v, Occurs v trail → ¬ 0 < out v rest := by
    intro v hv hpos
    exact hn ⟨v, hv, hpos⟩
  have hcut : ∀ e ∈ es, Occurs e.src trail ↔ Occurs e.dst trail := by
    intro e he
    rcases List.mem_append.mp (hp.mem_iff.mp he) with htr | hre
    · have both := closed_both_endpoints hw e htr
      exact ⟨fun _ => both.2, fun _ => both.1⟩
    · have hs : ¬ Occurs e.src trail := by
        intro h
        exact hno _ h (occurs_iff_out_pos.mp ⟨e, hre, rfl⟩)
      have ht' : ¬ Occurs e.dst trail := by
        intro h
        apply hno _ h
        rw [hb]
        exact incoming_iff_inc_pos.mp ⟨e, hre, rfl⟩
      exact ⟨fun h => False.elim (hs h), fun h => False.elim (ht' h)⟩
  obtain ⟨a, ta, rfl⟩ := List.ne_nil_iff_exists_cons.mp ht
  obtain ⟨b, rb, rfl⟩ := List.ne_nil_iff_exists_cons.mp hr
  have ha : a ∈ es := hp.mem_iff.mpr (List.mem_append.mpr (Or.inl (by simp)))
  have hb' : b ∈ es := hp.mem_iff.mpr (List.mem_append.mpr (Or.inr (by simp)))
  have haocc : Occurs a.src (a :: ta) := ⟨a, by simp, rfl⟩
  have hocc : Occurs b.src (a :: ta) := hc (fun v => Occurs v (a :: ta)) hcut a ha b hb' haocc
  exact hno _ hocc (occurs_iff_out_pos.mp ⟨b, by simp, rfl⟩)

/-- Extend an existing closed walk by successively splicing a nonempty
closed walk from the residual balanced edge multiset. The residual length
strictly decreases at each recursive call. -/
theorem complete_circuit (es trail rest : List (Arc V L)) (s : V)
    (hc : Connected es) (hp : es.Perm (trail ++ rest))
    (hw : Walk s trail s) (ht : trail ≠ []) (hb : Balanced rest) :
    ∃ tour, es.Perm tour ∧ Walk s tour s := by
  by_cases hr : rest = []
  · subst rest
    exact ⟨trail, by simpa using hp, hw⟩
  · obtain ⟨v, hv, hout⟩ := shared_source hc hp hw ht hr hb
    obtain ⟨extra, rem, hn, hperm, he, hb'⟩ := extract_circuit rest v hb hout
    obtain ⟨merged, hm, hmerge⟩ := splice hw hv he
    have hperm' : es.Perm (merged ++ rem) := by
      have h := hp.trans (hperm.append_left trail)
      rw [← List.append_assoc] at h
      exact h.trans (hmerge.append_right rem)
    have hmne : merged ≠ [] := by
      intro heq
      have hl := hmerge.length_eq
      rw [heq] at hl
      simp at hl
      exact ht hl.1
    exact complete_circuit es merged rem s hc hperm' hm hmne hb'
termination_by rest.length
decreasing_by
  have hl := hperm.length_eq
  rw [List.length_append] at hl
  have hn' : 0 < extra.length := by
    obtain ⟨e, tail, rfl⟩ := List.ne_nil_iff_exists_cons.mp hn
    simp
  omega

/-- The full Euler-tour bridge for a finite directed multigraph: if it is
balanced and its underlying nonisolated edge support is connected, there is
an ordering of every directed edge occurrence into a single closed tour.
For the empty graph the tour can be empty, based at any given vertex. -/
theorem euler_tour (es : List (Arc V L)) (s : V)
    (hc : Connected es) (hb : Balanced es) (hs : es = [] ∨ Occurs s es) :
    ∃ tour, es.Perm tour ∧ Walk s tour s := by
  rcases hs with rfl | hs
  · exact ⟨[], List.Perm.refl _, rfl⟩
  · obtain ⟨trail, rest, ht, hp, hw, hr⟩ :=
      extract_circuit es s hb (occurs_iff_out_pos.mp hs)
    exact complete_circuit es trail rest s hc hp hw ht hr

#print axioms walk_counts
#print axioms close_defect
#print axioms extract_circuit
#print axioms splice
#print axioms shared_source
#print axioms complete_circuit
#print axioms euler_tour
end EulerSplice88
