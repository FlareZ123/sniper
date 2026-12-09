import Std

namespace LettericityFrontier66

/-- A directed path from a specified source, all of whose vertices
    satisfy the supplied retention predicate. -/
inductive Trace {V : Type} (arc : V → V → Prop) (source kept : V → Prop) : V → Prop
  | base {v : V} : source v → kept v → Trace arc source kept v
  | step {u v : V} : Trace arc source kept u → arc u v → kept v → Trace arc source kept v

/-- The selected vertex of each class is the first reachable vertex
    of that class under a topological numbering. -/
def isFrontier {V L : Type} (label : V → L) (frontier : L → Option V) (v : V) : Prop :=
  frontier (label v) = some v

/-- Multi-source frontier lemma. An arc relation respects a strict
    topological numbering, and arcs from any letter class to a different
    class are monotone in their source: an earlier vertex of the source
    letter can precede every target the later vertex can precede.

    If the first reachable vertex of every reachable class is retained,
    each such vertex is reachable from a source using only retained
    frontier vertices. The abstract `reach` predicate requires only a
    predecessor witness for reachable non-sources, and a valid minimum
    choice for each reachable class. This avoids any hidden finite-search
    assumption; application to a finite acyclic precedence graph supplies
    these hypotheses from actual reachability. -/
theorem frontierTrace {V L : Type} (label : V → L) (rank : V → Nat)
    (arc : V → V → Prop) (source reach : V → Prop) (frontier : L → Option V)
    (hforward : ∀ u v, arc u v → rank u < rank v)
    (hmono : ∀ u' u v, label u' = label u → label u ≠ label v →
        rank u' ≤ rank u → arc u v → arc u' v)
    (hvalid : ∀ l v, frontier l = some v → label v = l ∧ reach v)
    (hmin : ∀ v, reach v → ∃ f, frontier (label v) = some f ∧ rank f ≤ rank v)
    (hpred : ∀ v, reach v → ¬ source v → ∃ u, reach u ∧ arc u v)
    {v : V} (hv : isFrontier label frontier v) :
    Trace arc source (isFrontier label frontier) v := by
  have bounded : ∀ n : Nat, ∀ v : V, rank v ≤ n → isFrontier label frontier v →
      Trace arc source (isFrontier label frontier) v := by
    intro n
    induction n with
    | zero =>
      intro v hr hf
      by_cases hs : source v
      · exact Trace.base hs hf
      · have hv' := (hvalid (label v) v hf).2
        obtain ⟨u, _, hu⟩ := hpred v hv' hs
        have hlt := hforward u v hu
        omega
    | succ n ih =>
      intro v hr hf
      by_cases hs : source v
      · exact Trace.base hs hf
      · have hv' := (hvalid (label v) v hf).2
        obtain ⟨u, hur, huv⟩ := hpred v hv' hs
        have hlu := hforward u v huv
        obtain ⟨f, hff, hfu⟩ := hmin u hur
        have hfl : label f = label u := (hvalid (label u) f hff).1
        have hdiff : label u ≠ label v := by
          intro heq
          rw [heq] at hff
          have he : f = v := Option.some.inj (hff.symm.trans hf)
          rw [he] at hfu
          omega
        have hfv : arc f v := hmono f u v hfl hdiff hfu huv
        have hf' : isFrontier label frontier f := by
          unfold isFrontier
          rwa [hfl]
        exact Trace.step (ih f (by omega) hf') hfv hf
  exact bounded (rank v) v (Nat.le_refl _) hv

/-- Every originally reachable target can be reached via a retained
    frontier of its own class, followed by at most one class-order arc.
    `hclass` says that the order arcs within a class are complete;
    `hinj` is the ordinary injectivity of topological positions. -/
theorem targetTrace {V L : Type} (label : V → L) (rank : V → Nat)
    (arc : V → V → Prop) (source reach : V → Prop) (frontier : L → Option V)
    (hforward : ∀ u v, arc u v → rank u < rank v)
    (hmono : ∀ u' u v, label u' = label u → label u ≠ label v →
        rank u' ≤ rank u → arc u v → arc u' v)
    (hvalid : ∀ l v, frontier l = some v → label v = l ∧ reach v)
    (hmin : ∀ v, reach v → ∃ f, frontier (label v) = some f ∧ rank f ≤ rank v)
    (hpred : ∀ v, reach v → ¬ source v → ∃ u, reach u ∧ arc u v)
    (hclass : ∀ u v, label u = label v → rank u < rank v → arc u v)
    (hinj : ∀ u v, rank u = rank v → u = v)
    {target : V} (ht : reach target) :
    Trace arc source (fun v => isFrontier label frontier v ∨ v = target) target := by
  obtain ⟨f, hf, hft⟩ := hmin target ht
  have hfl : label f = label target := (hvalid (label target) f hf).1
  have hf' : isFrontier label frontier f := by unfold isFrontier; rwa [hfl]
  have traceF := frontierTrace label rank arc source reach frontier
      hforward hmono hvalid hmin hpred hf'
  have liftTrace : ∀ {v : V}, Trace arc source (isFrontier label frontier) v →
      Trace arc source (fun v => isFrontier label frontier v ∨ v = target) v := by
    intro v h
    induction h with
    | base hs hk => exact Trace.base hs (Or.inl hk)
    | step _ ha hk ih => exact Trace.step ih ha (Or.inl hk)
  by_cases h : rank f = rank target
  · have he := hinj f target h
    subst f
    exact liftTrace traceF
  · exact Trace.step (liftTrace traceF) (hclass f target hfl (by omega)) (Or.inr rfl)

/-- Any trace of retained vertices with increasing position along
    its arcs has an initial source at or before the final target.
    This is exactly what is needed to substitute a multi-source
    frontier path when compressing a cross-component cycle. -/
theorem traceSourcePosition {V : Type} {arc : V → V → Prop} {source kept : V → Prop}
    (pos : V → Nat) (h : ∀ u v, kept u → kept v → arc u v → pos u < pos v)
    {v : V} (tr : Trace arc source kept v) :
    kept v ∧ ∃ s, source s ∧ kept s ∧ pos s ≤ pos v := by
  induction tr with
  | base hs hk => exact ⟨hk, _, hs, hk, Nat.le_refl _⟩
  | @step u v _ huv hv ih =>
    obtain ⟨hu, s, hss, hsk, hle⟩ := ih
    have hl := h u v hu hv huv
    exact ⟨hv, s, hss, hsk, by omega⟩

/-- If every possible retained source in a trace is after an entry
    vertex, then its retained target is strictly after that entry. -/
theorem entryToTarget {V : Type} {arc : V → V → Prop} {source kept : V → Prop}
    (pos : V → Nat) (h : ∀ u v, kept u → kept v → arc u v → pos u < pos v)
    (entry : V) (hentry : ∀ s, source s → kept s → pos entry < pos s)
    {v : V} (tr : Trace arc source kept v) : pos entry < pos v := by
  obtain ⟨_, s, hs, hk, hle⟩ := traceSourcePosition pos h tr
  have hlt := hentry s hs hk
  omega

/-- The global interface accounting for k labels: at most k²+k
    interface vertices, 2k² frontier vertices (both orientations),
    one extra row-order witness per structural vertex, and at most
    4k(k-1) orientation witnesses. -/
theorem quadraticBudget (k interface front structural orderWitness orientation total : Nat)
    (hi : interface ≤ k*k+k) (hf : front ≤ 2*(k*k))
    (hs : structural ≤ interface+front) (hw : orderWitness ≤ structural)
    (ho : orientation + 4*k ≤ 4*(k*k)) (ht : total ≤ structural+orderWitness+orientation) :
    total + 2*k ≤ 10*(k*k) := by omega

#print axioms frontierTrace
#print axioms targetTrace
#print axioms traceSourcePosition
#print axioms entryToTarget
#print axioms quadraticBudget

end LettericityFrontier66
