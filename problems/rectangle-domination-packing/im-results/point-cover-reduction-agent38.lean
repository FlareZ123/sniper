import Std

namespace PointCover

def Packed {V : Type} (C : V → V → Prop) (A : List V) : Prop :=
  A.Pairwise (fun u v => ∀ w, C w u → C w v → False)

def PointPacked {P F : Type} (I : F → P → Prop) (A : List P) : Prop :=
  A.Pairwise (fun p q => p ≠ q ∧ ∀ f, I f p → I f q → False)

/-- Every graph packing maps, without loss of cardinality, to a point packing. -/
theorem pack_project {V P F : Type} (C : V → V → Prop) (I : F → P → Prop)
    (r : V → P) (ground : F → V) (target : P → V) (A : List V)
    (hg : ∀ f v, I f (r v) → C (ground f) v)
    (ht : ∀ v, C (target (r v)) v)
    (hA : Packed C A) : PointPacked I (A.map r) := by
  unfold PointPacked
  rw [List.pairwise_map]
  apply List.Pairwise.imp _ hA
  intro u v huv
  constructor
  · intro eq
    exact huv (target (r u)) (ht u) (eq ▸ ht v)
  · intro f hu hv
    exact huv (ground f) (hg f u hu) (hg f v hv)

/-- The selected target vertices realize every point packing. -/
theorem pack_lift {V P F : Type} (C : V → V → Prop) (I : F → P → Prop)
    (target : P → V) (A : List P)
    (hcommon : ∀ w p q, C w (target p) → C w (target q) →
      p = q ∨ ∃ f, I f p ∧ I f q)
    (hA : PointPacked I A) : Packed C (A.map target) := by
  unfold Packed
  rw [List.pairwise_map]
  apply List.Pairwise.imp _ hA
  intro p q hpq w hp hq
  rcases hcommon w p q hp hq with heq | ⟨f, hf, hg⟩
  · exact hpq.1 heq
  · exact hpq.2 f hf hg

/-- Covering the points by ground boxes dominates every graph vertex. -/
theorem cover_lift {V P F : Type} (C : V → V → Prop) (I : F → P → Prop)
    (r : V → P) (ground : F → V) (S : List F)
    (hg : ∀ f v, I f (r v) → C (ground f) v)
    (hS : ∀ p, ∃ f, f ∈ S ∧ I f p) :
    ∀ v, ∃ w, w ∈ S.map ground ∧ C w v := by
  intro v
  obtain ⟨f, hf, hi⟩ := hS (r v)
  exact ⟨ground f, List.mem_map.mpr ⟨f, hf, rfl⟩, hg f v hi⟩

/-- Projection and lifting preserve list length; packing lists are automatically
    duplicate-free because closed adjacency is reflexive (for graph vertices)
    or the defining predicate prohibits equality (for points). -/
theorem packed_nodup {V : Type} (C : V → V → Prop) (A : List V)
    (hrefl : ∀ v, C v v) (hA : Packed C A) : A.Nodup := by
  unfold Packed at hA
  exact List.Pairwise.imp (fun huv heq => by subst heq; exact huv _ (hrefl _) (hrefl _)) hA

theorem pointpacked_nodup {P F : Type} (I : F → P → Prop) (A : List P)
    (hA : PointPacked I A) : A.Nodup := by
  exact List.Pairwise.imp (fun h => h.1) hA

#print axioms pack_project
#print axioms pack_lift
#print axioms cover_lift
#print axioms packed_nodup
#print axioms pointpacked_nodup

end PointCover
