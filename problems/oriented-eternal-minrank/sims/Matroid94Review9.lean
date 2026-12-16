import Std

namespace Matroid94Review9

/-- A list presentation of bases of a finite matroid. `insert_exchange`
    is the insertion form of ordinary basis exchange. The predicate is
    invariant under equality of the underlying sets of nodup lists. -/
structure BaseSystem (V : Type) [DecidableEq V] (r : Nat) where
  Base : List V → Prop
  inhabited_base : ∃ B, Base B
  shape : ∀ B, Base B → B.Nodup ∧ B.length = r
  set_invariant : ∀ B C, B.Nodup → C.Nodup → B ⊆ C → C ⊆ B → Base B → Base C
  insert_exchange : ∀ B C u, Base B → Base C → u ∈ C → u ∉ B →
    ∃ v, v ∈ B ∧ v ∉ C ∧ Base (u :: B.erase v)

namespace BaseSystem

variable {V : Type} [DecidableEq V] {r : Nat} (M : BaseSystem V r)

/-- Independence is extendibility to a basis. For closure witnesses we
    need only a subset, not a particular enumeration. -/
def Independent (I : List V) : Prop := ∃ B, M.Base B ∧ I ⊆ B

/-- Membership in matroid closure of a set given by a predicate. This is
    the independent-witness characterization outside the set; the first
    disjunct supplies reflexivity, since independence ignores list repetition. -/
def Closure (S : V → Prop) (u : V) : Prop :=
  S u ∨ ∃ I : List V, M.Independent I ∧ (∀ v ∈ I, S v) ∧ ¬ M.Independent (u :: I)

/-- All distinct vertices which are not incoming neighbours. -/
def NonIn (arc : V → V → Prop) (u : V) : V → Prop :=
  fun v => v ≠ u ∧ ¬ arc v u

/-- The precise one-guard response rule, with no simultaneous moves. -/
def AllBasesClosed (arc : V → V → Prop) : Prop :=
  ∀ B, M.Base B → ∀ u, u ∉ B → ∃ v, v ∈ B ∧ arc v u ∧ M.Base (u :: B.erase v)

def LegalFamily (arc : V → V → Prop) (r : Nat) (W : List V → Prop) : Prop :=
  (∃ B, W B) ∧ ∀ B, W B → B.Nodup ∧ B.length = r ∧
    ∀ u, u ∉ B → ∃ v, v ∈ B ∧ arc v u ∧ W (u :: B.erase v)

theorem indep_down {I J : List V} (h : I ⊆ J) (hj : M.Independent J) :
    M.Independent I := by
  obtain ⟨B,hB,hsub⟩ := hj
  exact ⟨B,hB,fun _ hv => hsub (h hv)⟩

/-- If closure is avoided, every basis has a legal basis-exchange reply.
    Instead of invoking the fundamental-circuit theorem, use the standard
    insertion axiom on a basis containing the attacked vertex and all
    current guards which are not incoming neighbours. -/
theorem compatible_closed (arc : V → V → Prop)
    (hc : ∀ u, ¬ M.Closure (NonIn arc u) u) : M.AllBasesClosed arc := by
  classical
  intro B hB u hu
  let I := B.filter (fun v => decide (¬ arc v u))
  have hIB : I ⊆ B := fun _ hv => (List.mem_filter.mp hv).1
  have hI : M.Independent I := ⟨B,hB,hIB⟩
  have hS : ∀ v ∈ I, NonIn arc u v := by
    intro v hv
    have hb := hIB hv
    have hna : ¬ arc v u := of_decide_eq_true (List.mem_filter.mp hv).2
    exact ⟨fun he => hu (he ▸ hb),hna⟩
  have hUI : M.Independent (u :: I) := by
    apply Classical.byContradiction
    intro hn
    exact hc u (Or.inr ⟨I,hI,hS,hn⟩)
  obtain ⟨C,hC,hUIC⟩ := hUI
  have huC : u ∈ C := hUIC (by simp)
  obtain ⟨v,hvB,hvC,hnew⟩ := M.insert_exchange B C u hB hC huC hu
  have hav : arc v u := by
    apply Classical.byContradiction
    intro hn
    have hvI : v ∈ I := List.mem_filter.mpr ⟨hvB,decide_eq_true hn⟩
    exact hvC (hUIC (List.mem_cons_of_mem u hvI))
  exact ⟨v,hvB,hav,hnew⟩

/-- Conversely, a closure witness is a trap in the basis game: extend
    the independent witness to a basis, and attack the dependent element. -/
theorem closed_compatible (arc : V → V → Prop) (hw : M.AllBasesClosed arc) :
    ∀ u, ¬ M.Closure (NonIn arc u) u := by
  intro u hc
  rcases hc with hself | hc
  · exact hself.1 rfl
  obtain ⟨I,⟨B,hB,hIB⟩,hS,hdep⟩ := hc
  have hu : u ∉ B := by
    intro h
    apply hdep
    refine ⟨B,hB,?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact h
    · exact hIB hx
  obtain ⟨v,hv,hav,hnew⟩ := hw B hB u hu
  have hvI : v ∉ I := fun h => (hS v h).2 hav
  apply hdep
  refine ⟨u :: B.erase v,hnew,?_⟩
  intro x hx
  rcases List.mem_cons.mp hx with rfl | hx
  · simp
  · have hne : x ≠ v := fun h => hvI (h ▸ hx)
    exact List.mem_cons_of_mem u ((List.mem_erase_of_ne hne).mpr (hIB hx))

/-- Exact general matroid criterion, not restricted to representable matroids. -/
theorem all_bases_iff (arc : V → V → Prop) :
    M.AllBasesClosed arc ↔ ∀ u, ¬ M.Closure (NonIn arc u) u :=
  ⟨M.closed_compatible arc,M.compatible_closed arc⟩

/-- The closure criterion supplies a nonempty legal family of placements
    of exactly r distinct guards. -/
theorem compatible_winning (arc : V → V → Prop)
    (hc : ∀ u, ¬ M.Closure (NonIn arc u) u) :
    LegalFamily arc r M.Base := by
  refine ⟨M.inhabited_base,?_⟩
  intro B hB
  exact ⟨(M.shape B hB).1,(M.shape B hB).2,M.compatible_closed arc hc B hB⟩

#print axioms all_bases_iff
#print axioms compatible_winning
end BaseSystem
end Matroid94Review9
