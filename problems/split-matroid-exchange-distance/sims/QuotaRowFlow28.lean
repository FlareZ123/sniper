import WeakQuotaCycles28

/-! Scheduling lemma for exact minimum-d row correction under weak disjoint
colour quotas. The actual row model is imported (Nodup lists, countP colour
counts, exclusive-label swaps). The network/max-flow construction and the
static-assignment sensitivity lemma are proved in the accompanying note. -/
namespace QuotaRowFlow28
open WeakQuotaCycles28

abbrev Move := Nat × Nat

def outN (C : Colour) (L : List Move) (c : Nat) : Nat :=
  L.countP (fun p => C p.1 == c)
def inN (C : Colour) (L : List Move) (c : Nat) : Nat :=
  L.countP (fun p => C p.2 == c)

def balanced (C : Colour) (B T : Row) (L : List Move) : Prop :=
  ∀ c, count C B c + inN C L c = count C T c + outN C L c

private theorem cp_pos {α : Type} (P : α → Bool) (L : List α) (a : α)
    (ha : a ∈ L) (hp : P a = true) : 0 < L.countP P := by
  induction L with
  | nil => simp at ha
  | cons b L ih =>
    rcases List.mem_cons.mp ha with h | h
    · subst b; simp [hp]
    · have hq := ih h
      simp [List.countP_cons]; split <;> omega

private theorem cp_zero {α : Type} (P : α → Bool) (L : List α)
    (hp : ∀ a ∈ L, P a = false) : L.countP P = 0 := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have h := hp a (by simp)
    have ht := ih (fun b hb => hp b (List.mem_cons_of_mem _ hb))
    simp [h, ht]

private theorem cp_full {α : Type} (P : α → Bool) (L : List α)
    (hp : ∀ a ∈ L, P a = true) : L.countP P = L.length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have h := hp a (by simp)
    have ht := ih (fun b hb => hp b (List.mem_cons_of_mem _ hb))
    simp [h, ht]

private theorem cp_two {α : Type} (C : α → Nat) (L : List α) (c d : Nat)
    (hcd : c ≠ d) (hp : ∀ a ∈ L, C a = c ∨ C a = d) :
    L.countP (fun a => C a == c) + L.countP (fun a => C a == d) = L.length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ht := ih (fun b hb => hp b (List.mem_cons_of_mem _ hb))
    rcases hp a (by simp) with h | h
    · simp [h,hcd]; omega
    · simp [h,Ne.symm hcd]; omega

private theorem colour_mem_of_two_tight (r : Nat) (U : Quota) (C : Colour)
    (B : Row) (hB : B.length = r) (hw : weak r U) (c d : Nat) (hcd : c ≠ d)
    (hc : tight U C B c) (hd : tight U C B d) (a : Nat) (ha : a ∈ B) :
    C a = c ∨ C a = d := by
  by_cases h1 : C a = c
  · exact Or.inl h1
  by_cases h2 : C a = d
  · exact Or.inr h2
  have hz := (two_tight r U C B hB hw c d hcd hc hd).2 (C a) h1 h2
  have hp := cp_pos (fun x => C x == C a) B a ha (by simp)
  unfold count at hz
  omega

private theorem blocked (r : Nat) (U : Quota) (C : Colour) (B : Row)
    (hB : feasible r U C B) (p : Move) (ha : p.1 ∈ B) (hb : p.2 ∉ B)
    (h : ¬ feasible r U C (replace B p.1 p.2)) :
    tight U C B (C p.2) ∧ C p.1 ≠ C p.2 := by
  have hh : ¬ (count C B (C p.2) < U (C p.2) ∨ C p.1 = C p.2) :=
    fun hh => h ((replace_feasible_iff r U C B p.1 p.2 hB ha hb).mpr hh)
  have hq := hB.2.2 (C p.2)
  simp only [not_or] at hh
  exact ⟨by unfold tight; omega,hh.2⟩

/-- A nonempty completely blocked list of designated moves necessarily has a
    double-tight final target. This checks the greedy non-locked case. -/
theorem deadlock_target_double_tight (r : Nat) (U : Quota) (C : Colour)
    (B T : Row) (L : List Move) (hw : weak r U)
    (hB : feasible r U C B) (hT : feasible r U C T)
    (hL : L ≠ []) (hmem : ∀ p ∈ L, p.1 ∈ B ∧ p.2 ∉ B)
    (hbal : balanced C B T L)
    (hbad : ∀ p ∈ L, ¬ feasible r U C (replace B p.1 p.2)) :
    ∃ c d, c ≠ d ∧ tight U C T c ∧ tight U C T d := by
  classical
  have hb : ∀ p ∈ L, tight U C B (C p.2) ∧ C p.1 ≠ C p.2 :=
    fun p hp => blocked r U C B hB p (hmem p hp).1 (hmem p hp).2 (hbad p hp)
  have he : ∃ p, p ∈ L := by
    cases L with
    | nil => contradiction
    | cons p ps => exact ⟨p,by simp⟩
  obtain ⟨p,hp⟩ := he
  let c := C p.2
  have htc : tight U C B c := (hb p hp).1
  have he2 : ∃ q ∈ L, C q.2 ≠ c := by
    apply Classical.byContradiction
    intro hn
    have hin : ∀ q ∈ L, C q.2 = c := by
      intro q hq
      apply Classical.byContradiction
      intro hq'
      exact hn ⟨q,hq,hq'⟩
    have hout : ∀ q ∈ L, C q.1 ≠ c := by
      intro q hq
      rw [← hin q hq]
      exact (hb q hq).2
    have hi := cp_pos (fun q : Move => C q.2 == c) L p hp (by simp [c])
    have ho := cp_zero (fun q : Move => C q.1 == c) L
      (fun q hq => by simp [hout q hq])
    have h := hbal c
    have hq := hT.2.2 c
    unfold tight at htc
    unfold inN outN at h
    omega
  obtain ⟨q,hq,hqc⟩ := he2
  let d := C q.2
  have hcd : c ≠ d := Ne.symm hqc
  have htd : tight U C B d := (hb q hq).1
  have hin : ∀ a ∈ L, C a.2 = c ∨ C a.2 = d := by
    intro a ha
    by_cases h1 : C a.2 = c
    · exact Or.inl h1
    by_cases h2 : C a.2 = d
    · exact Or.inr h2
    exact False.elim (no_three_tight r U C B hB.2.1 hw c d (C a.2)
      hcd (Ne.symm h1) (Ne.symm h2) htc htd (hb a ha).1)
  have hout : ∀ a ∈ L, C a.1 = c ∨ C a.1 = d :=
    fun a ha => colour_mem_of_two_tight r U C B hB.2.1 hw c d hcd htc htd a.1 (hmem a ha).1
  have hi := cp_two (fun a : Move => C a.2) L c d hcd hin
  have ho := cp_two (fun a : Move => C a.1) L c d hcd hout
  have h1 := hbal c
  have h2 := hbal d
  have hf1 := hT.2.2 c
  have hf2 := hT.2.2 d
  unfold tight at htc htd
  unfold inN outN at h1 h2
  exact ⟨c,d,hcd,by unfold tight; omega,by unfold tight; omega⟩

/-- Reserving one outside-pair outgoing element guarantees another feasible
    move whenever another designated move remains. Both target colours are
    saturated, and all incoming labels are actual members of that target. -/
theorem reserve_progress (r : Nat) (U : Quota) (C : Colour)
    (B T : Row) (L : List Move) (hw : weak r U)
    (hB : feasible r U C B) (hT : feasible r U C T)
    (c d : Nat) (hcd : c ≠ d) (hc : tight U C T c) (hd : tight U C T d)
    (v : Move) (hv : v ∈ L) (hvc : C v.1 ≠ c) (hvd : C v.1 ≠ d)
    (hother : ∃ p ∈ L, p ≠ v)
    (hmem : ∀ p ∈ L, p.1 ∈ B ∧ p.2 ∉ B ∧ p.2 ∈ T)
    (hbal : balanced C B T L) :
    ∃ p ∈ L, p ≠ v ∧ feasible r U C (replace B p.1 p.2) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hb : ∀ p ∈ L, p ≠ v → tight U C B (C p.2) ∧ C p.1 ≠ C p.2 := by
    intro p hp hne
    apply blocked r U C B hB p (hmem p hp).1 (hmem p hp).2.1
    intro h
    exact hn ⟨p,hp,hne,h⟩
  obtain ⟨p,hp,hpv⟩ := hother
  let e := C p.2
  have he : e = c ∨ e = d :=
    colour_mem_of_two_tight r U C T hT.2.1 hw c d hcd hc hd p.2 (hmem p hp).2.2
  have hte : tight U C B e := (hb p hp hpv).1
  have hnBoth : ¬ (tight U C B c ∧ tight U C B d) := by
    intro h
    have hh := colour_mem_of_two_tight r U C B hB.2.1 hw c d hcd h.1 h.2 v.1 (hmem v hv).1
    exact hh.elim hvc hvd
  have hin : ∀ q ∈ L, q ≠ v → C q.2 = e := by
    intro q hq hqv
    have hf := colour_mem_of_two_tight r U C T hT.2.1 hw c d hcd hc hd q.2 (hmem q hq).2.2
    have ht := (hb q hq hqv).1
    rcases he with he | he <;> rcases hf with hf | hf
    · exact hf.trans he.symm
    · exact False.elim (hnBoth ⟨he ▸ hte,hf ▸ ht⟩)
    · exact False.elim (hnBoth ⟨hf ▸ ht,he ▸ hte⟩)
    · exact hf.trans he.symm
  have hout : ∀ q ∈ L, C q.1 ≠ e := by
    intro q hq
    by_cases h : q = v
    · subst q
      rcases he with he | he
      · exact fun hz => hvc (hz.trans he)
      · exact fun hz => hvd (hz.trans he)
    · rw [← hin q hq h]
      exact (hb q hq h).2
  have hi := cp_pos (fun q : Move => C q.2 == e) L p hp (by simp [e])
  have ho := cp_zero (fun q : Move => C q.1 == e) L
    (fun q hq => by simp [hout q hq])
  have h := hbal e
  have hq := hT.2.2 e
  unfold tight at hte
  unfold inN outN at h
  omega

/-- A pivot already saturated on the target's two colours cannot make a
    colour-changing direct corrective move. -/
theorem locked_same_colour (r : Nat) (U : Quota) (C : Colour) (B T : Row)
    (hw : weak r U) (hB : feasible r U C B) (hT : feasible r U C T)
    (c d : Nat) (hcd : c ≠ d) (hBc : tight U C B c) (hBd : tight U C B d)
    (hTc : tight U C T c) (hTd : tight U C T d)
    (a b : Nat) (ha : a ∈ B) (hb : b ∉ B) (hbT : b ∈ T)
    (hmove : feasible r U C (replace B a b)) : C a = C b := by
  have h := (replace_feasible_iff r U C B a b hB ha hb).mp hmove
  rcases h with h | h
  · have hbcd := colour_mem_of_two_tight r U C T hT.2.1 hw c d hcd hTc hTd b hbT
    unfold tight at hBc hBd
    rcases hbcd with hc | hd
    · rw [hc] at h; omega
    · rw [hd] at h; omega
  · exact h

/-- Exact donor slack condition encoded by flow conservation through its
    colour node. This is the numerical part of the network construction. -/
theorem flow_slack_iff (n u a z : Nat) (h : n ≤ u) :
    (∃ o i : Nat, o ≤ u - n ∧ a+i=z+o) ↔ n+a≤u+z := by
  constructor
  · intro ⟨o,i,ho,hb⟩; omega
  · intro h'
    exact ⟨a-z,z-a,by omega,by omega⟩

/-- A single unrestricted exchange decreases the potential 3d-m by at most
    two under the four sensitivity cases proved in the manuscript. -/
theorem potential_step (d d' m m' : Nat)
    (h : (d = d'+1 ∧ m ≥ m'+1) ∨ (d=d' ∧ m'≤m+2) ∨
      (d'=d+1 ∧ m'≤m+3)) : 3*d+m'≤3*d'+m+2 := by
  rcases h with h | h | h <;> omega

/-- Complete literal pivot plan: distinct wrong and missing actual labels,
    exact coverage of the symmetric difference, and colour-count balance. -/
structure PlanOK (r : Nat) (U : Quota) (C : Colour) (B T : Row) (L : List Move) : Prop where
  feasibleRow : feasible r U C B
  nodup : L.Nodup
  distinct : ∀ p ∈ L, ∀ q ∈ L, p ≠ q → p.1 ≠ q.1 ∧ p.2 ≠ q.2
  members : ∀ p ∈ L, p.1 ∈ B ∧ p.1 ∉ T ∧ p.2 ∉ B ∧ p.2 ∈ T
  coverOut : ∀ a ∈ B, a ∉ T → ∃ p ∈ L, p.1 = a
  coverIn : ∀ a ∈ T, a ∉ B → ∃ p ∈ L, p.2 = a
  balance : balanced C B T L

/-- The selected move is removed exactly once; every intermediate row is
    feasible; the terminal row has exactly the target's actual membership. -/
inductive Execution (r : Nat) (U : Quota) (C : Colour) (T : Row) : Row → List Move → Prop where
  | done {B : Row} (h : ∀ a, a ∈ B ↔ a ∈ T) : Execution r U C T B []
  | next {B : Row} {L : List Move} (p : Move) (hp : p ∈ L)
      (ha : p.1 ∈ B) (hb : p.2 ∉ B)
      (h : feasible r U C (replace B p.1 p.2))
      (tail : Execution r U C T (replace B p.1 p.2) (L.erase p)) :
      Execution r U C T B L

private theorem cp_erase_move (P : Move → Bool) (L : List Move) (p : Move)
    (hp : p ∈ L) : (L.erase p).countP P + (if P p then 1 else 0) = L.countP P := by
  induction L with
  | nil => simp at hp
  | cons q L ih =>
    by_cases h : q = p
    · subst q; simp only [List.erase_cons_head,List.countP_cons]
    · have htail : p ∈ L := by simpa [Ne.symm h] using hp
      rw [List.erase_cons_tail (by simpa using h)]
      simp only [List.countP_cons]
      have hi := ih htail
      omega

private theorem mem_replace (B : Row) (p : Move) (hB : B.Nodup) (a : Nat) :
    a ∈ replace B p.1 p.2 ↔ a = p.2 ∨ (a ≠ p.1 ∧ a ∈ B) := by
  simp [replace,hB.mem_erase_iff]

private theorem plan_step (r : Nat) (U : Quota) (C : Colour) (B T : Row)
    (L : List Move) (hOK : PlanOK r U C B T L) (p : Move) (hp : p ∈ L)
    (h : feasible r U C (replace B p.1 p.2)) :
    PlanOK r U C (replace B p.1 p.2) T (L.erase p) := by
  classical
  have hB := hOK.feasibleRow.1
  have hm := hOK.members p hp
  have he : ∀ q, q ∈ L.erase p ↔ q ≠ p ∧ q ∈ L :=
    fun q => hOK.nodup.mem_erase_iff
  refine ⟨h,hOK.nodup.erase p,?_,?_,?_,?_,?_⟩
  · intro q hq t ht hne
    exact hOK.distinct q ((he q).mp hq).2 t ((he t).mp ht).2 hne
  · intro q hq
    have hq' := (he q).mp hq
    have hdist := hOK.distinct q hq'.2 p hp hq'.1
    have hqmem := hOK.members q hq'.2
    refine ⟨(mem_replace B p hB q.1).mpr (Or.inr ⟨hdist.1,hqmem.1⟩),
      hqmem.2.1,?_,hqmem.2.2.2⟩
    intro hqnew
    rcases (mem_replace B p hB q.2).mp hqnew with hqnew | hqnew
    · exact hdist.2 hqnew
    · exact hqmem.2.2.1 hqnew.2
  · intro a ha hat
    rcases (mem_replace B p hB a).mp ha with heq | haold
    · exact False.elim (hat (heq.symm ▸ hm.2.2.2))
    obtain ⟨q,hq,hqa⟩ := hOK.coverOut a haold.2 hat
    refine ⟨q,(he q).mpr ⟨?_,hq⟩,hqa⟩
    intro hqp
    subst q
    exact haold.1 hqa.symm
  · intro a ha hab
    have hab0 : a ∉ B := by
      intro h0
      apply hab
      apply (mem_replace B p hB a).mpr
      right
      refine ⟨?_,h0⟩
      intro h1
      exact hm.2.1 (h1 ▸ ha)
    obtain ⟨q,hq,hqa⟩ := hOK.coverIn a ha hab0
    refine ⟨q,(he q).mpr ⟨?_,hq⟩,hqa⟩
    intro hqp
    subst q
    exact hab ((mem_replace B p hB a).mpr (Or.inl hqa.symm))
  · intro c
    have hc := replace_count C B p.1 p.2 c hm.1
    have ho := cp_erase_move (fun q => C q.1 == c) L p hp
    have hi := cp_erase_move (fun q => C q.2 == c) L p hp
    have hbal := hOK.balance c
    simp only [outN,inN] at hbal ⊢
    simp only [ind] at hc
    by_cases h1 : C p.1 = c <;> by_cases h2 : C p.2 = c <;>
      simp [h1,h2] at hc ho hi <;> omega

/-- A plan can be scheduled if the target is not double tight, if an
    outside-pair outgoing element is reserved, or if all moves preserve
    colour (the locked case). -/
def ScheduleRule (U : Quota) (C : Colour) (T : Row) (L : List Move) : Prop :=
  (¬ ∃ c d, c ≠ d ∧ tight U C T c ∧ tight U C T d) ∨
  (∃ c d v, c ≠ d ∧ tight U C T c ∧ tight U C T d ∧ v ∈ L ∧
    C v.1 ≠ c ∧ C v.1 ≠ d) ∨
  (∀ p ∈ L, C p.1 = C p.2)

/-- A sole remaining planned move is feasible because its counts are the
    final target counts and presence/absence preserves set size. -/
private theorem sole_move (r : Nat) (U : Quota) (C : Colour) (B T : Row)
    (L : List Move) (hOK : PlanOK r U C B T L) (hT : feasible r U C T)
    (p : Move) (hp : p ∈ L) (hsole : ∀ q ∈ L, q = p) :
    feasible r U C (replace B p.1 p.2) := by
  have hm := hOK.members p hp
  have hB := hOK.feasibleRow
  have hL : L = [p] := by
    cases L with
    | nil => simp at hp
    | cons q qs =>
      have hq := hsole q (by simp)
      subst q
      have hnd := List.nodup_cons.mp hOK.nodup
      cases qs with
      | nil => rfl
      | cons q qs =>
        have hq := hsole q (by simp)
        subst q
        exact False.elim (hnd.1 (by simp))
  have hs := replace_shape B p.1 p.2 hB.1 hm.1 hm.2.2.1
  refine ⟨hs.1,hs.2.trans hB.2.1,?_⟩
  intro c
  have hc := replace_count C B p.1 p.2 c hm.1
  have hb := hOK.balance c
  have ht := hT.2.2 c
  simp [hL,inN,outN] at hb
  simp [ind] at hc
  by_cases h1 : C p.1 = c <;> by_cases h2 : C p.2 = c <;>
    simp [h1,h2] at hb hc <;> omega

private theorem select_move (r : Nat) (U : Quota) (C : Colour) (B T : Row)
    (L : List Move) (hw : weak r U) (hT : feasible r U C T)
    (hOK : PlanOK r U C B T L) (hne : L ≠ []) (hrule : ScheduleRule U C T L) :
    ∃ p ∈ L, feasible r U C (replace B p.1 p.2) ∧ ScheduleRule U C T (L.erase p) := by
  classical
  have hex : ∃ p, p ∈ L := by
    cases L with
    | nil => contradiction
    | cons p ps => exact ⟨p,by simp⟩
  have hmem : ∀ p ∈ L, p.1 ∈ B ∧ p.2 ∉ B :=
    fun p hp => ⟨(hOK.members p hp).1,(hOK.members p hp).2.2.1⟩
  rcases hrule with hnd | hres | hmono
  · have hh : ∃ p ∈ L, feasible r U C (replace B p.1 p.2) := by
      apply Classical.byContradiction
      intro hn
      apply hnd
      exact deadlock_target_double_tight r U C B T L hw hOK.feasibleRow hT hne hmem hOK.balance
        (fun p hp h => hn ⟨p,hp,h⟩)
    obtain ⟨p,hp,h⟩ := hh
    exact ⟨p,hp,h,Or.inl hnd⟩
  · obtain ⟨c,d,v,hcd,hc,hd,hv,hvc,hvd⟩ := hres
    by_cases hother : ∃ p ∈ L, p ≠ v
    · obtain ⟨p,hp,hpv,h⟩ := reserve_progress r U C B T L hw hOK.feasibleRow hT
        c d hcd hc hd v hv hvc hvd hother
        (fun q hq => ⟨(hmem q hq).1,(hmem q hq).2,(hOK.members q hq).2.2.2⟩) hOK.balance
      refine ⟨p,hp,h,Or.inr (Or.inl ⟨c,d,v,hcd,hc,hd,?_,hvc,hvd⟩)⟩
      exact hOK.nodup.mem_erase_iff.mpr ⟨hpv.symm,hv⟩
    · have hsole : ∀ p ∈ L, p = v := by
        intro p hp
        apply Classical.byContradiction
        intro hn
        exact hother ⟨p,hp,hn⟩
      refine ⟨v,hv,sole_move r U C B T L hOK hT v hv hsole,Or.inr (Or.inr ?_)⟩
      intro p hp
      have h := hOK.nodup.mem_erase_iff.mp hp
      exact False.elim (h.1 (hsole p h.2))
  · obtain ⟨p,hp⟩ := hex
    refine ⟨p,hp,(replace_feasible_iff r U C B p.1 p.2 hOK.feasibleRow
      (hmem p hp).1 (hmem p hp).2).mpr (Or.inr (hmono p hp)),Or.inr (Or.inr ?_)⟩
    intro q hq
    exact hmono q (List.erase_subset hq)

/-- Kernel-checked full ordering of the designated pivot swaps. The terminal
    target is literal set equality, and each original pair is consumed once.
    Donor assignment and its independent monotonicity remain the analytic
    flow part of the proof. -/
theorem schedule_plan (r : Nat) (U : Quota) (C : Colour) (T : Row)
    (hw : weak r U) (hT : feasible r U C T) (B : Row) (L : List Move)
    (hOK : PlanOK r U C B T L) (hrule : ScheduleRule U C T L) :
    Execution r U C T B L := by
  let P : Nat → Prop := fun n => ∀ B L, L.length = n →
    PlanOK r U C B T L → ScheduleRule U C T L → Execution r U C T B L
  have hs : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro B L hn hOK hrule
      by_cases hnil : L = []
      · subst L
        apply Execution.done
        intro a
        constructor
        · intro ha
          apply Classical.byContradiction
          intro ht
          obtain ⟨p,hp,_⟩ := hOK.coverOut a ha ht
          simp at hp
        · intro ha
          apply Classical.byContradiction
          intro hb
          obtain ⟨p,hp,_⟩ := hOK.coverIn a ha hb
          simp at hp
      · obtain ⟨p,hp,h,hr⟩ := select_move r U C B T L hw hT hOK hnil hrule
        have hl := List.length_erase_of_mem hp
        have hpos : 0 < L.length := List.length_pos_of_mem hp
        have hlt : (L.erase p).length < n := by omega
        have hp' := ih (L.erase p).length hlt (replace B p.1 p.2) (L.erase p) rfl
          (plan_step r U C B T L hOK p hp h) hr
        exact Execution.next p hp (hOK.members p hp).1 (hOK.members p hp).2.2.1 h hp'
  exact hs L.length B L rfl hOK hrule


#print axioms deadlock_target_double_tight
#print axioms reserve_progress
#print axioms locked_same_colour
#print axioms flow_slack_iff
#print axioms potential_step
#print axioms schedule_plan
end QuotaRowFlow28
