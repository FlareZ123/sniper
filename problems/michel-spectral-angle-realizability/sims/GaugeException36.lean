import Std
set_option linter.unusedSectionVars false

/- Abstract combinatorial core. root names the unique unused row of a
   component. good j i is the established phase equality on arc j -> i.
   The analytic row tests and phase arithmetic are in the manuscript. -/
namespace GaugeException36
variable {V : Type} [DecidableEq V]

def PredClosed (edge : V → V → Prop) (C : V → Prop) : Prop :=
  ∀ i j, C i → edge j i → C j

def Strong (edge : V → V → Prop) : Prop :=
  ∀ C : V → Prop, (∃ i, C i) → PredClosed edge C → ∀ i, C i

def Idem (root : V → V) : Prop := ∀ i, root (root i) = root i

def UsedOK (edge good : V → V → Prop) (root : V → V) : Prop :=
  ∀ i j, root i ≠ i → edge j i → root j = root i ∧ good j i

def join (root : V → V) (r s : V) : V → V :=
  fun i => if root i = r then s else root i

theorem initial_idem : Idem (fun i : V => i) := by
  intro i; rfl

theorem initial_used (edge good : V → V → Prop) :
    UsedOK edge good (fun i : V => i) := by
  intro i j h _; exact (h rfl).elim

-- A successful row-r merge joins its component to another unused root s.
theorem join_idem (root : V → V) (hr : Idem root) (r s : V)
    (hs : root s = s) (hne : s ≠ r) : Idem (join root r s) := by
  intro i
  unfold join
  by_cases hi : root i = r
  · simp [hi, hs, hne]
  · simp [hi, hr i]

theorem join_old_used (root : V → V) (r s i : V)
    (hs : root s = s) (hu : root i ≠ i) : join root r s i ≠ i := by
  unfold join
  split
  · intro h; subst i; exact hu hs
  · exact hu

theorem join_new_used (root : V → V) (r s : V)
    (hr : root r = r) (hne : s ≠ r) : join root r s r ≠ r := by
  simp [join, hr, hne]

theorem join_eq_preserved (root : V → V) (r s i j : V)
    (h : root j = root i) : join root r s j = join root r s i := by
  simp [join, h]

-- Idempotence means the root is itself an unused row, and it is unique.
theorem unique_unused (root : V → V) (hr : Idem root) (i : V) :
    ∃ r, root r = root i ∧ root r = r ∧
      ∀ s, root s = root i → root s = s → s = r := by
  refine ⟨root i, hr i, hr i, ?_⟩
  intro s h hs
  exact hs.symm.trans h

-- The merge is attributed to the old unused root r.  All older established
-- phase relations persist, and the new row's input equalities hold after it.
theorem join_used_ok (edge good good' : V → V → Prop) (root : V → V)
    (r s : V) (hu : UsedOK edge good root)
    (preserve : ∀ i j, root i = root j → good j i → good' j i)
    (newrow : ∀ j, edge j r → join root r s j = join root r s r ∧ good' j r)
    : UsedOK edge good' (join root r s) := by
  intro i j hused he
  by_cases hir : i = r
  · subst i; exact newrow j he
  · have oldused : root i ≠ i := by
      intro h
      apply hused
      simp [join, h, hir]
    obtain ⟨hroot, hgood⟩ := hu i j oldused he
    exact ⟨join_eq_preserved root r s i j hroot, preserve i j hroot.symm hgood⟩

-- When the equality fails at unused row r, all its predecessors are already
-- in r's component. Every other row in that component is used; hence the
-- component is predecessor closed. Strong connectivity makes it all of V.
theorem failure_component_all (edge good : V → V → Prop)
    (root : V → V) (hstrong : Strong edge) (hu : UsedOK edge good root)
    (r : V) (hr : root r = r)
    (hfail : ∀ j, edge j r → root j = r) : ∀ i, root i = r := by
  apply hstrong (fun i => root i = r) ⟨r, hr⟩
  intro i j hi he
  by_cases hir : i = r
  · subst i; exact hfail j he
  · have hused : root i ≠ i := by
      rw [hi]; exact Ne.symm hir
    exact (hu i j hused he).1.trans hi

theorem gauge_exception (edge good : V → V → Prop)
    (root : V → V) (hstrong : Strong edge) (hu : UsedOK edge good root)
    (r : V) (hr : root r = r)
    (hfail : ∀ j, edge j r → root j = r) :
    ∀ i j, i ≠ r → edge j i → good j i := by
  have hall := failure_component_all edge good root hstrong hu r hr hfail
  intro i j hne he
  have hused : root i ≠ i := by rw [hall i]; exact Ne.symm hne
  exact (hu i j hused he).2

-- Greatest-support peeling: every deletion is forced for every feasible
-- subset; this formalizes the preservation argument independently of a queue.
def Feasible (edge : V → V → Prop) (r : V) (S : V → Prop) : Prop :=
  (∀ i, i ≠ r → S i → ∃ j, S j ∧ edge j i) ∧
  (∀ i j, i ≠ r → ¬ S i → S j → edge j i →
      ∃ k, S k ∧ edge k i ∧ k ≠ j)

def remove (S : V → Prop) (v : V) : V → Prop := fun i => S i ∧ i ≠ v

theorem peel_no_predecessor (edge : V → V → Prop) (r v : V)
    (S T : V → Prop) (hT : Feasible edge r T) (sub : ∀ i, T i → S i)
    (hv : v ≠ r) (none : ∀ j, S j → ¬ edge j v) :
    ∀ i, T i → remove S v i := by
  intro i hi
  refine ⟨sub i hi, ?_⟩
  intro eq; subst i
  obtain ⟨j, hj, he⟩ := hT.1 v hv hi
  exact none j (sub j hj) he

theorem peel_unique_predecessor (edge : V → V → Prop) (r v j : V)
    (S T : V → Prop) (hT : Feasible edge r T) (sub : ∀ i, T i → S i)
    (hv : v ≠ r) (zero : ¬ S v) (he : edge j v)
    (unique : ∀ k, S k → edge k v → k = j) :
    ∀ i, T i → remove S j i := by
  intro i hi
  refine ⟨sub i hi, ?_⟩
  intro eq; subst i
  have zT : ¬ T v := fun h => zero (sub v h)
  obtain ⟨k, hk, hke, hne⟩ := hT.2 v j hv zT hi he
  exact hne (unique k (sub k hk) hke)

#print axioms initial_idem
#print axioms initial_used
#print axioms join_idem
#print axioms join_old_used
#print axioms join_new_used
#print axioms unique_unused
#print axioms join_used_ok
#print axioms gauge_exception
#print axioms peel_no_predecessor
#print axioms peel_unique_predecessor
end GaugeException36
