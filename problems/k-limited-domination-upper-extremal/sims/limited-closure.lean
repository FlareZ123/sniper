import Std

namespace LimitedClosure

universe u
variable {V : Type u}
abbrev VertexSet (V : Type u) := V → Prop
abbrev Adj (V : Type u) := V → V → Prop

def Subset (S T : VertexSet V) : Prop := ∀ v, S v → T v

def AtLeast (r : Nat) (S : VertexSet V) : Prop :=
  ∃ f : Fin r → V, Function.Injective f ∧ ∀ i, S (f i)

def HasRNeighbors (A : Adj V) (r : Nat) (S : VertexSet V) (v : V) : Prop :=
  AtLeast r (fun w => S w ∧ A v w)

def Closed (A : Adj V) (r : Nat) (S : VertexSet V) : Prop :=
  ∀ v, HasRNeighbors A r S v → S v

def NoInterior (A : Adj V) (S : VertexSet V) : Prop :=
  ∀ v, S v → ∃ w, ¬ S w ∧ A v w

def HasInterior (A : Adj V) (S : VertexSet V) : Prop :=
  ∃ v, S v ∧ ∀ w, A v w → S w

def Feasible (A : Adj V) (r : Nat) (S : VertexSet V) : Prop :=
  Closed A r S ∧ NoInterior A S

def Closure (A : Adj V) (r : Nat) (S : VertexSet V) : VertexSet V :=
  fun v => ∀ T : VertexSet V, Closed A r T → Subset S T → T v

def Seed {t : Nat} (f : Fin t → V) : VertexSet V := fun v => ∃ i, f i = v

theorem seed_subset {S : VertexSet V} {t : Nat} {f : Fin t → V}
    (h : ∀ i, S (f i)) : Subset (Seed f) S := by
  intro v hv
  obtain ⟨i, hi⟩ := hv
  rw [← hi]
  exact h i

theorem extensive (A : Adj V) (r : Nat) (S : VertexSet V) : Subset S (Closure A r S) := by
  intro v hv T _ hST
  exact hST v hv

theorem least (A : Adj V) (r : Nat) (S T : VertexSet V) (hT : Closed A r T)
    (hST : Subset S T) : Subset (Closure A r S) T := by
  intro v hv
  exact hv T hT hST

theorem closure_closed (A : Adj V) (r : Nat) (S : VertexSet V) : Closed A r (Closure A r S) := by
  intro v hv T hT hST
  apply hT v
  obtain ⟨f, hf, h⟩ := hv
  exact ⟨f, hf, fun i => ⟨(h i).1 T hT hST, (h i).2⟩⟩

theorem noInterior_down (A : Adj V) (S T : VertexSet V) (hST : Subset S T)
    (hT : NoInterior A T) : NoInterior A S := by
  intro v hv
  obtain ⟨w, hw, hA⟩ := hT v (hST v hv)
  exact ⟨w, fun hwS => hw (hST w hwS), hA⟩

theorem interior_iff_not_noInterior (A : Adj V) (S : VertexSet V) :
    HasInterior A S ↔ ¬ NoInterior A S := by
  constructor
  · intro h hno
    obtain ⟨v, hv, hA⟩ := h
    obtain ⟨w, hw, hvw⟩ := hno v hv
    exact hw (hA w hvw)
  · intro h
    classical
    apply Classical.byContradiction
    intro hn
    apply h
    intro v hv
    apply Classical.byContradiction
    intro hw
    apply hn
    refine ⟨v, hv, ?_⟩
    intro w hA
    apply Classical.byContradiction
    intro hws
    exact hw ⟨w, hws, hA⟩

theorem atLeast_seed_closure (A : Adj V) (r t : Nat) (f : Fin t → V)
    (hf : Function.Injective f) : AtLeast t (Closure A r (Seed f)) := by
  exact ⟨f, hf, fun i => extensive A r (Seed f) (f i) ⟨i, rfl⟩⟩

-- Exact decision theorem for a complement of size at least t.
-- For a simple graph, r=k+1 means that no vertex outside the complement
-- has k+1 distinct neighbors inside it. NoInterior is domination by the complement.
theorem feasible_large_iff_seed (A : Adj V) (r t : Nat) :
    (∃ W : VertexSet V, Feasible A r W ∧ AtLeast t W) ↔
    (∃ f : Fin t → V, Function.Injective f ∧ NoInterior A (Closure A r (Seed f))) := by
  constructor
  · intro h
    obtain ⟨W, ⟨hWclosed, hWno⟩, ⟨f, hf, hfW⟩⟩ := h
    exact ⟨f, hf, noInterior_down A _ W (least A r _ W hWclosed (seed_subset hfW)) hWno⟩
  · intro h
    obtain ⟨f, hf, hno⟩ := h
    exact ⟨Closure A r (Seed f), ⟨closure_closed A r _, hno⟩, atLeast_seed_closure A r t f hf⟩

-- Endpoint criterion: all t-seed closures have an interior vertex iff no
-- feasible complement has t vertices. Specialize t=r=k+1.
theorem endpoint_criterion (A : Adj V) (r t : Nat) :
    (¬ ∃ W : VertexSet V, Feasible A r W ∧ AtLeast t W) ↔
    (∀ f : Fin t → V, Function.Injective f → HasInterior A (Closure A r (Seed f))) := by
  constructor
  · intro h f hf
    apply (interior_iff_not_noInterior A _).2
    intro hno
    exact h ((feasible_large_iff_seed A r t).2 ⟨f, hf, hno⟩)
  · intro h hlarge
    obtain ⟨f, hf, hno⟩ := (feasible_large_iff_seed A r t).1 hlarge
    exact (interior_iff_not_noInterior A _).1 (h f hf) hno

#print axioms feasible_large_iff_seed
#print axioms endpoint_criterion
end LimitedClosure
