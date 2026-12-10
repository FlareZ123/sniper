import Std

/-! Independent cyclic-record fiber characterization.
    A scan word lists all vertices other than the marked plus root in decreasing cyclic
    order. Natural labels are their ranks; mark=true means a noncanonical record.
    The root is fixed at label `x`. The inequalities used by `Edges` are precisely
    the generating edges of the prescribed record-poset cut at the root, since the
    recursively retained threshold is the label of the previous marked vertex.
    `RootsBelow` is the canonical-root star on the other marked vertices. -/
namespace CyclicFiber85

structure Step where
  plus : Bool
  label : Nat
  deriving DecidableEq, Repr

structure Marked where
  step : Step
  record : Bool
  deriving DecidableEq, Repr

def strict (h : Nat) (s : Step) : Prop :=
  if s.plus then h < s.label else s.label < h

def decideRecord (h : Nat) (s : Step) : Bool :=
  if s.plus then decide (h < s.label) else decide (s.label < h)

def advance (h : Nat) (m : Marked) : Nat :=
  if m.record then m.step.label else h

def scan (h : Nat) : List Step → List Marked
  | [] => []
  | s :: ss =>
    let m : Marked := ⟨s, decideRecord h s⟩
    m :: scan (advance h m) ss

-- The nonrecord direction is the reverse of the record comparison.
def EdgeGood (h : Nat) (m : Marked) : Prop :=
  if m.record then strict h m.step
  else if m.step.plus then m.step.label < h else h < m.step.label

def Edges (h : Nat) : List Marked → Prop
  | [] => True
  | m :: ms => EdgeGood h m ∧ Edges (advance h m) ms

def Canonical (x : Nat) (ms : List Marked) : Prop :=
  ∀ m ∈ ms, m.step.plus = true → m.step.label < x

def RootsBelow (x : Nat) (ms : List Marked) : Prop :=
  ∀ m ∈ ms, m.record = true → m.step.label < x

def finish (h : Nat) : List Marked → Nat
  | [] => h
  | m :: ms => finish (advance h m) ms

def distinct (h : Nat) (ms : List Marked) : Prop :=
  (h :: ms.map (fun m => m.step.label)).Nodup

theorem distinct_head {h : Nat} {m : Marked} {ms : List Marked}
    (H : distinct h (m :: ms)) : h ≠ m.step.label := by
  intro e
  have hnot := (List.nodup_cons.mp H).1
  apply hnot
  simp [e]

theorem distinct_tail {h : Nat} {m : Marked} {ms : List Marked}
    (H : distinct h (m :: ms)) : distinct (advance h m) ms := by
  have hnot := (List.nodup_cons.mp H).1
  have hrest := (List.nodup_cons.mp H).2
  have hr := List.nodup_cons.mp hrest
  unfold distinct advance
  cases e : m.record
  · simp only [Bool.false_eq_true, ↓reduceIte]
    apply List.nodup_cons.mpr
    exact ⟨fun hm => hnot (List.mem_cons_of_mem _ hm), hr.2⟩
  · simp only [↓reduceIte]
    exact hrest

theorem edge_iff_decision {h : Nat} {m : Marked}
    (hne : h ≠ m.step.label) : EdgeGood h m ↔ decideRecord h m.step = m.record := by
  cases hm : m.record <;> cases hs : m.step.plus <;>
    simp [EdgeGood, strict, decideRecord, hm, hs] <;> omega

theorem scan_edges_iff (h : Nat) (ms : List Marked) (H : distinct h ms) :
    scan h (ms.map Marked.step) = ms ↔ Edges h ms := by
  induction ms generalizing h with
  | nil => simp [scan, Edges]
  | cons m ms ih =>
    have he := edge_iff_decision (distinct_head H)
    have ht := distinct_tail H
    constructor
    · intro hs
      simp only [List.map_cons, scan, List.cons.injEq] at hs
      have hd : decideRecord h m.step = m.record := congrArg Marked.record hs.1
      refine ⟨he.mpr hd, ?_⟩
      have hs' := hs.2
      rw [hs.1] at hs'
      exact (ih _ ht).mp hs'
    · intro heds
      have hd := he.mp heds.1
      have hc : (⟨m.step, decideRecord h m.step⟩ : Marked) = m := by
        cases m; simp_all
      simp only [List.map_cons, scan, hc, List.cons.injEq, true_and]
      exact (ih _ ht).mpr heds.2

theorem roots_of_canonical (x h : Nat) (ms : List Marked)
    (hh : h ≤ x) (can : Canonical x ms) (E : Edges h ms) : RootsBelow x ms := by
  induction ms generalizing h with
  | nil => simp [RootsBelow]
  | cons m ms ih =>
    have ht : m.record = true → m.step.label < x := by
      intro hm
      cases hs : m.step.plus
      · have ht := E.1
        simp [EdgeGood, strict, hm, hs] at ht
        omega
      · exact can m (List.mem_cons_self ..) hs
    have hb : advance h m ≤ x := by
      unfold advance
      split
      · have := ht (by assumption); omega
      · exact hh
    have htail := ih _ hb (fun z hz => can z (List.mem_cons_of_mem _ hz)) E.2
    intro z hz hrec
    rcases List.mem_cons.mp hz with rfl | hz
    · exact ht hrec
    · exact htail z hz hrec

theorem canonical_of_roots (x h : Nat) (ms : List Marked)
    (hh : h ≤ x) (R : RootsBelow x ms) (E : Edges h ms) : Canonical x ms := by
  induction ms generalizing h with
  | nil => simp [Canonical]
  | cons m ms ih =>
    have ht : m.step.plus = true → m.step.label < x := by
      intro hs
      cases hm : m.record
      · have ht := E.1
        simp [EdgeGood, hm, hs] at ht
        omega
      · exact R m (List.mem_cons_self ..) hm
    have hb : advance h m ≤ x := by
      unfold advance
      split
      · have := R m (List.mem_cons_self ..) (by assumption); omega
      · exact hh
    have htail := ih _ hb (fun z hz => R z (List.mem_cons_of_mem _ hz)) E.2
    intro z hz hs
    rcases List.mem_cons.mp hz with rfl | hz
    · exact ht hs
    · exact htail z hz hs

theorem finish_le (x h : Nat) (ms : List Marked)
    (hh : h ≤ x) (R : RootsBelow x ms) : finish h ms ≤ x := by
  induction ms generalizing h with
  | nil => exact hh
  | cons m ms ih =>
    apply ih
    · unfold advance
      split
      · have := R m (List.mem_cons_self ..) (by assumption); omega
      · exact hh
    · exact fun z hz => R z (List.mem_cons_of_mem _ hz)

theorem finish_lt (x h : Nat) (ms : List Marked)
    (hh : h < x) (R : RootsBelow x ms) : finish h ms < x := by
  induction ms generalizing h with
  | nil => exact hh
  | cons m ms ih =>
    apply ih
    · unfold advance
      split
      · exact R m (List.mem_cons_self ..) (by assumption)
      · exact hh
    · exact fun z hz => R z (List.mem_cons_of_mem _ hz)

theorem finish_lt_of_nonroot (x h : Nat) (ms : List Marked)
    (R : RootsBelow x ms) (has : ∃ m ∈ ms, m.record = true) : finish h ms < x := by
  induction ms generalizing h with
  | nil => simp at has
  | cons m ms ih =>
    cases hm : m.record
    · obtain ⟨z,hz,hrec⟩ := has
      rcases List.mem_cons.mp hz with rfl | hz
      · simp [hm] at hrec
      · simpa [finish,advance,hm] using ih h (fun z hz => R z (List.mem_cons_of_mem _ hz)) ⟨z,hz,hrec⟩
    · have hh := finish_lt x m.step.label ms (R m (List.mem_cons_self ..) hm) (fun z hz => R z (List.mem_cons_of_mem _ hz))
      simpa [finish,advance,hm] using hh

/-- Main equivalence for every fixed canonical plus root, every rank and
    every record set in a cyclic scan. Distinctness matches permutation ranks.
    The final inequality is the closing edge at the root when another record
    exists; for a singleton there is no closing self-edge. -/
theorem pointed_fiber (x : Nat) (ms : List Marked) (H : distinct x ms) :
    (scan x (ms.map Marked.step) = ms ∧ Canonical x ms) ↔
    (Edges x ms ∧ RootsBelow x ms ∧
      ((∃ m ∈ ms, m.record = true) → finish x ms < x)) := by
  constructor
  · rintro ⟨S,C⟩
    have E := (scan_edges_iff x ms H).mp S
    have R := roots_of_canonical x x ms (Nat.le_refl _) C E
    exact ⟨E,R,finish_lt_of_nonroot x x ms R⟩
  · rintro ⟨E,R,_⟩
    exact ⟨(scan_edges_iff x ms H).mpr E,canonical_of_roots x x ms (Nat.le_refl _) R E⟩

#print axioms pointed_fiber
end CyclicFiber85
