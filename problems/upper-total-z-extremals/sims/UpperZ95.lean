import Std

/-! Independent formal reconstruction of the mixed-diagonal stopping criterion.
The row relation `allowed` is open adjacency (except a genuine compressed
clique token may witness itself). `cover` is closed coverage. A trace stores
both chosen rows and their new witnesses; rows/witnesses need not be assumed
distinct, because legal traces force distinctness. -/
namespace UpperZ95

universe u v
variable {R : Type u} {W : Type v}

def Trace (cover allowed : R → W → Prop) : List (R × W) → Prop
  | [] => True
  | p :: ps => allowed p.1 p.2 ∧
      (∀ q ∈ ps, ¬cover p.1 q.2) ∧ Trace cover allowed ps

def Stopping (cover allowed : R → W → Prop) (s : List W) : Prop :=
  ∀ r w, w ∈ s → allowed r w → ∃ x ∈ s, x ≠ w ∧ cover r x

def NoStop (cover allowed : R → W → Prop) (ws : List W) : Prop :=
  ∀ s : List W, s ⊆ ws → Stopping cover allowed s → s = []

def Peelable (cover allowed : R → W → Prop) (ws : List W) : Prop :=
  ∃ ps : List (R × W), Trace cover allowed ps ∧ (ps.map Prod.snd).Perm ws

theorem trace_allowed {cover allowed : R → W → Prop} {ps : List (R × W)}
    (h : Trace cover allowed ps) : ∀ p ∈ ps, allowed p.1 p.2 := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact h.1
    · exact ih h.2.2 q hq

theorem trace_witnesses_nodup {cover allowed : R → W → Prop}
    (ha : ∀ r w, allowed r w → cover r w) {ps : List (R × W)}
    (h : Trace cover allowed ps) : (ps.map Prod.snd).Nodup := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2.2⟩
    intro hm
    obtain ⟨q,hq,he⟩ := List.mem_map.mp hm
    exact h.2.1 q hq (he.symm ▸ ha p.1 p.2 h.1)

theorem trace_rows_nodup {cover allowed : R → W → Prop}
    (ha : ∀ r w, allowed r w → cover r w) {ps : List (R × W)}
    (h : Trace cover allowed ps) : (ps.map Prod.fst).Nodup := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih h.2.2⟩
    intro hm
    obtain ⟨q,hq,he⟩ := List.mem_map.mp hm
    exact h.2.1 q hq (he ▸ ha q.1 q.2 (trace_allowed h.2.2 q hq))

theorem trace_prefix {cover allowed : R → W → Prop} {ps : List (R × W)}
    (h : Trace cover allowed ps) (n : Nat) : Trace cover allowed (ps.take n) := by
  induction ps generalizing n with
  | nil => simp [Trace]
  | cons p ps ih =>
    cases n with
    | zero => simp [Trace]
    | succ n =>
      simp only [List.take_succ_cons, Trace]
      exact ⟨h.1, fun q hq => h.2.1 q (List.mem_of_mem_take hq), ih h.2.2 n⟩

theorem trace_noStop {cover allowed : R → W → Prop} {ps : List (R × W)}
    (h : Trace cover allowed ps) : NoStop cover allowed (ps.map Prod.snd) := by
  induction ps with
  | nil =>
    intro s hs _
    cases s with
    | nil => rfl
    | cons w ws => have := hs (List.mem_cons_self (a := w) (l := ws)); simp at this
  | cons p ps ih =>
    intro s hs hstop
    have notin : p.2 ∉ s := by
      intro hp
      obtain ⟨x,hx,hne,hcov⟩ := hstop p.1 p.2 hp h.1
      have hm := hs hx
      simp only [List.map_cons, List.mem_cons] at hm
      rcases hm with he | hm
      · exact hne he
      · obtain ⟨q,hq,he⟩ := List.mem_map.mp hm
        exact h.2.1 q hq (he.symm ▸ hcov)
    apply ih h.2.2 s _ hstop
    intro w hw
    have hm := hs hw
    simp only [List.map_cons, List.mem_cons] at hm
    rcases hm with he | hm
    · exact False.elim (notin (he ▸ hw))
    · exact hm

theorem noStop_of_peelable {cover allowed : R → W → Prop} {ws : List W}
    (hp : Peelable cover allowed ws) : NoStop cover allowed ws := by
  obtain ⟨ps,htrace,hperm⟩ := hp
  intro s hsub hstop
  exact trace_noStop htrace s (fun w hw => hperm.mem_iff.mpr (hsub hw)) hstop

theorem peelable_of_noStop {cover allowed : R → W → Prop} (ws : List W)
    (hnd : ws.Nodup) (hn : NoStop cover allowed ws) : Peelable cover allowed ws := by
  classical
  induction hnlen : ws.length using Nat.strongRecOn generalizing ws with
  | ind n ih =>
    by_cases hempty : ws = []
    · subst ws
      exact ⟨[], trivial, List.Perm.refl []⟩
    · have hnotstop : ¬Stopping cover allowed ws := by
        intro h
        exact hempty (hn ws (fun _ hw => hw) h)
      simp only [Stopping, Classical.not_forall, not_exists] at hnotstop
      obtain ⟨r,w,hw,haw,honly⟩ := hnotstop
      have hsmaller : (ws.erase w).length < n := by
        rw [List.length_erase_of_mem hw, hnlen]
        have hpos : 0 < ws.length := List.length_pos_iff.mpr hempty
        omega
      have hno : NoStop cover allowed (ws.erase w) := by
        intro s hs hstop
        exact hn s (fun x hx => List.mem_of_mem_erase (hs hx)) hstop
      obtain ⟨ps,htr,hperm⟩ := ih (ws.erase w).length hsmaller (ws.erase w)
        (hnd.erase w) hno rfl
      refine ⟨(r,w)::ps, ⟨haw, ?_, htr⟩, ?_⟩
      · intro p hp hcov
        have hm : p.2 ∈ ws.erase w := hperm.mem_iff.mp (List.mem_map.mpr ⟨p,hp,rfl⟩)
        obtain ⟨hne,hmem⟩ := hnd.mem_erase_iff.mp hm
        exact honly p.2 ⟨hmem,hne,hcov⟩
      · simpa only [List.map_cons] using (hperm.cons w).trans (List.perm_cons_erase hw).symm

theorem peelable_iff_noStop {cover allowed : R → W → Prop} (ws : List W)
    (hnd : ws.Nodup) : Peelable cover allowed ws ↔ NoStop cover allowed ws :=
  ⟨noStop_of_peelable, peelable_of_noStop ws hnd⟩

def Bounded (cover allowed : R → W → Prop) (l : Nat) : Prop :=
  ∀ ps : List (R × W), Trace cover allowed ps → ps.length ≤ l

def StopTest (cover allowed : R → W → Prop) (l : Nat) : Prop :=
  ∀ ws : List W, ws.Nodup → ws.length = l+1 →
    ∃ s : List W, s ≠ [] ∧ s ⊆ ws ∧ Stopping cover allowed s

theorem bound_iff_stopTest {cover allowed : R → W → Prop}
    (ha : ∀ r w, allowed r w → cover r w) (l : Nat) :
    Bounded cover allowed l ↔ StopTest cover allowed l := by
  classical
  constructor
  · intro hb ws hnd hlen
    apply Classical.byContradiction
    intro hn
    have hno : NoStop cover allowed ws := by
      intro s hs hstop
      apply Classical.byContradiction
      intro he
      exact hn ⟨s,he,hs,hstop⟩
    obtain ⟨ps,htr,hperm⟩ := peelable_of_noStop ws hnd hno
    have hl := hb ps htr
    have hm := hperm.length_eq
    simp only [List.length_map] at hm
    omega
  · intro hs ps htr
    apply Classical.byContradiction
    intro hb
    let qs := ps.take (l+1)
    have hqtr : Trace cover allowed qs := trace_prefix htr (l+1)
    have hqnd := trace_witnesses_nodup ha hqtr
    have hql : (qs.map Prod.snd).length = l+1 := by
      simp only [qs, List.length_map, List.length_take]
      omega
    obtain ⟨s,hne,hsub,hstop⟩ := hs (qs.map Prod.snd) hqnd hql
    exact hne (trace_noStop hqtr s hsub hstop)

#print axioms trace_witnesses_nodup
#print axioms trace_rows_nodup
#print axioms trace_noStop
#print axioms peelable_iff_noStop
#print axioms bound_iff_stopTest

section GraphQuotient
variable {H : Type v} {l : Nat}

abbrev Q (l : Nat) (H : Type v) := Sum (Fin l) H
abbrev V (sizes : Fin l → Nat) (H : Type v) :=
  Sum (Sigma fun i : Fin l => Fin (sizes i + 2)) H

def project {sizes : Fin l → Nat} : V sizes H → Q l H
  | .inl a => .inl a.1
  | .inr h => .inr h

def adj (labels : H → Fin l → Prop) (E : H → H → Prop)
    {sizes : Fin l → Nat} : V sizes H → V sizes H → Prop
  | .inl a, .inl b => a.1 = b.1 ∧ a ≠ b
  | .inl a, .inr h => labels h a.1
  | .inr h, .inl a => labels h a.1
  | .inr h, .inr k => E h k

def closed (labels : H → Fin l → Prop) (E : H → H → Prop)
    {sizes : Fin l → Nat} (a b : V sizes H) : Prop := a = b ∨ adj labels E a b

def qCover (labels : H → Fin l → Prop) (E : H → H → Prop) : Q l H → Q l H → Prop
  | .inl i, .inl j => i = j
  | .inl i, .inr h => labels h i
  | .inr h, .inl i => labels h i
  | .inr h, .inr k => h = k ∨ E h k

def qAllow (labels : H → Fin l → Prop) (E : H → H → Prop) : Q l H → Q l H → Prop
  | .inl i, .inl j => i = j
  | .inl i, .inr h => labels h i
  | .inr h, .inl i => labels h i
  | .inr h, .inr k => E h k

variable (labels : H → Fin l → Prop) (E : H → H → Prop)

theorem qAllow_cover (a b : Q l H) : qAllow labels E a b → qCover labels E a b := by
  cases a <;> cases b <;> simp [qAllow,qCover]
  exact Or.inr

theorem closed_project {sizes : Fin l → Nat} (a b : V sizes H) :
    closed labels E a b ↔ qCover labels E (project a) (project b) := by
  cases a with
  | inl a =>
    cases b with
    | inl b =>
      simp only [closed, adj, project, qCover, Sum.inl.injEq]
      constructor
      · rintro (rfl | h); exact rfl; exact h.1
      · intro h
        by_cases hab : a = b
        · exact Or.inl hab
        · exact Or.inr ⟨h,hab⟩
    | inr b => simp [closed,adj,project,qCover]
  | inr a => cases b <;> simp [closed,adj,project,qCover]

theorem adj_project {sizes : Fin l → Nat} (a b : V sizes H) :
    adj labels E a b → qAllow labels E (project a) (project b) := by
  cases a <;> cases b <;> simp [adj,project,qAllow]
  exact fun h _ => h

def vertex0 (sizes : Fin l → Nat) (i : Fin l) : V sizes H :=
  .inl ⟨i,⟨0, by omega⟩⟩
def vertex1 (sizes : Fin l → Nat) (i : Fin l) : V sizes H :=
  .inl ⟨i,⟨1, by omega⟩⟩

theorem allowed_lift (sizes : Fin l → Nat) (a b : Q l H)
    (ha : qAllow labels E a b) : ∃ x y : V sizes H,
      project x = a ∧ project y = b ∧ adj labels E x y := by
  cases a with
  | inl i =>
    cases b with
    | inl j =>
      have he : i = j := ha
      subst j
      refine ⟨vertex0 sizes i,vertex1 sizes i,rfl,rfl,?_,?_⟩
      · rfl
      · intro he
        have hv : (0 : Nat) = 1 := congrArg (fun z : Sigma fun i : Fin l => Fin (sizes i+2) => z.2.val) he
        omega
    | inr h => exact ⟨vertex0 sizes i,.inr h,rfl,rfl,ha⟩
  | inr h =>
    cases b with
    | inl i => exact ⟨.inr h,vertex0 sizes i,rfl,rfl,ha⟩
    | inr k => exact ⟨.inr h,.inr k,rfl,rfl,ha⟩

def pairProject {sizes : Fin l → Nat} (p : V sizes H × V sizes H) : Q l H × Q l H :=
  (project p.1, project p.2)

theorem trace_project {sizes : Fin l → Nat} {ps : List (V sizes H × V sizes H)}
    (h : Trace (closed labels E) (adj labels E) ps) :
    Trace (qCover labels E) (qAllow labels E) (ps.map pairProject) := by
  induction ps with
  | nil => trivial
  | cons p ps ih =>
    refine ⟨adj_project labels E p.1 p.2 h.1,?_,ih h.2.2⟩
    intro q hq hcov
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
    exact h.2.1 r hr ((closed_project labels E p.1 r.2).mpr hcov)

theorem trace_lift (sizes : Fin l → Nat) {qs : List (Q l H × Q l H)}
    (h : Trace (qCover labels E) (qAllow labels E) qs) :
    ∃ ps : List (V sizes H × V sizes H), Trace (closed labels E) (adj labels E) ps ∧
      ps.map pairProject = qs := by
  induction qs with
  | nil => exact ⟨[], trivial, rfl⟩
  | cons q qs ih =>
    obtain ⟨x,y,hx,hy,hxy⟩ := allowed_lift labels E sizes q.1 q.2 h.1
    obtain ⟨ps,hps,hm⟩ := ih h.2.2
    refine ⟨(x,y)::ps,⟨hxy,?_,hps⟩,?_⟩
    · intro p hp hcov
      have hmemb : pairProject p ∈ qs := hm ▸ List.mem_map.mpr ⟨p,hp,rfl⟩
      have hh := (closed_project labels E x p.2).mp hcov
      exact h.2.1 (pairProject p) hmemb (hx ▸ hh)
    · simp [pairProject,hx,hy,hm]

theorem graph_bound_iff_quotient (sizes : Fin l → Nat) (k : Nat) :
    Bounded (closed labels E (sizes:=sizes)) (adj labels E) k ↔
    Bounded (qCover labels E) (qAllow labels E) k := by
  constructor
  · intro hb qs hqs
    obtain ⟨ps,hps,hm⟩ := trace_lift labels E sizes hqs
    have hl := hb ps hps
    have he := congrArg List.length hm
    simp only [List.length_map] at he
    omega
  · intro hb ps hps
    have hh := hb (ps.map pairProject) (trace_project labels E hps)
    simpa only [List.length_map] using hh

-- The three local conditions, written in set-membership rather than counting form.
def LocalStop (s : List (Q l H)) : Prop :=
  (∀ i, Sum.inl i ∈ s → ∃ h, Sum.inr h ∈ s ∧ labels h i) ∧
  (∀ i h, Sum.inl i ∉ s → Sum.inr h ∈ s → labels h i →
    ∃ k, Sum.inr k ∈ s ∧ k ≠ h ∧ labels k i) ∧
  (∀ h, Sum.inr h ∉ s → ∀ w ∈ s, qAllow labels E (.inr h) w →
    ∃ x ∈ s, x ≠ w ∧ qAllow labels E (.inr h) x)

theorem stopping_iff_local (hirr : ∀ h, ¬E h h) (s : List (Q l H)) :
    Stopping (qCover labels E) (qAllow labels E) s ↔ LocalStop labels E s := by
  constructor
  · intro hs
    refine ⟨?_,?_,?_⟩
    · intro i hi
      obtain ⟨x,hx,hne,hcov⟩ := hs (.inl i) (.inl i) hi rfl
      cases x with
      | inl j => exact False.elim (hne (congrArg Sum.inl (Eq.symm hcov)))
      | inr h => exact ⟨h,hx,hcov⟩
    · intro i h hi hh hl
      obtain ⟨x,hx,hne,hcov⟩ := hs (.inl i) (.inr h) hh hl
      cases x with
      | inl j => exact False.elim (hi (congrArg Sum.inl (Eq.symm hcov) ▸ hx))
      | inr k => exact ⟨k,hx,fun he => hne (congrArg Sum.inr he),hcov⟩
    · intro h hh w hw ha
      obtain ⟨x,hx,hne,hcov⟩ := hs (.inr h) w hw ha
      refine ⟨x,hx,hne,?_⟩
      cases x with
      | inl i => exact hcov
      | inr k =>
        rcases hcov with he | he
        · exact False.elim (hh (he ▸ hx))
        · exact he
  · intro hs r w hw ha
    cases r with
    | inl i =>
      cases w with
      | inl j =>
        have he : i = j := ha
        subst j
        obtain ⟨h,hh,hl⟩ := hs.1 i hw
        exact ⟨.inr h,hh,by simp,hl⟩
      | inr h =>
        by_cases hi : Sum.inl i ∈ s
        · exact ⟨.inl i,hi,by simp,rfl⟩
        · obtain ⟨k,hk,hne,hl⟩ := hs.2.1 i h hi hw ha
          exact ⟨.inr k,hk,fun he => hne (Sum.inr.inj he),hl⟩
    | inr h =>
      by_cases hh : Sum.inr h ∈ s
      · refine ⟨.inr h,hh,?_,Or.inl rfl⟩
        intro he
        subst w
        exact hirr h ha
      · obtain ⟨x,hx,hne,hax⟩ := hs.2.2 h hh w hw ha
        exact ⟨x,hx,hne,qAllow_cover labels E (.inr h) x hax⟩

theorem graph_bound_iff_localTest (sizes : Fin l → Nat) (hirr : ∀ h, ¬E h h) (k : Nat) :
    Bounded (closed labels E (sizes:=sizes)) (adj labels E) k ↔
    (∀ ws : List (Q l H), ws.Nodup → ws.length = k+1 →
      ∃ s : List (Q l H), s ≠ [] ∧ s ⊆ ws ∧ LocalStop labels E s) := by
  rw [graph_bound_iff_quotient labels E sizes k, bound_iff_stopTest (qAllow_cover labels E) k]
  constructor
  · intro hs ws hn hl
    obtain ⟨s,hne,hsub,hs⟩ := hs ws hn hl
    exact ⟨s,hne,hsub,(stopping_iff_local labels E hirr s).mp hs⟩
  · intro hs ws hn hl
    obtain ⟨s,hne,hsub,hs⟩ := hs ws hn hl
    exact ⟨s,hne,hsub,(stopping_iff_local labels E hirr s).mpr hs⟩

#print axioms closed_project
#print axioms allowed_lift
#print axioms graph_bound_iff_quotient
#print axioms stopping_iff_local
#print axioms graph_bound_iff_localTest

end GraphQuotient
end UpperZ95
