import Std

namespace ApexPriorTransfer85

-- A walk in the graph induced after deleting S. In undirected graphs this
-- is precisely membership in the connected component of the start vertex.
inductive Reach {V : Type} (adj : V → V → Prop) (S : List V) (a : V) : V → Prop
  | start : a ∉ S → Reach adj S a a
  | step {b c : V} : Reach adj S a b → c ∉ S → adj b c → Reach adj S a c

noncomputable def component {V : Type} (vs S : List V) (adj : V → V → Prop) (a : V) : List V :=
  @List.filter V (fun b => @decide (Reach adj S a b) (Classical.propDecidable _)) vs

theorem mem_component {V : Type} (vs S : List V) (adj : V → V → Prop) (a b : V) :
    b ∈ component vs S adj a ↔ b ∈ vs ∧ Reach adj S a b := by
  classical
  simp [component, List.mem_filter]

def balanced {V : Type} (vs S : List V) (adj : V → V → Prop) (bound : Nat) : Prop :=
  ∀ a ∈ vs, a ∉ S → (component vs S adj a).length ≤ bound

def baseDeletion {V : Type} (S : List (Option V)) : List V := S.filterMap id

theorem mem_baseDeletion {V : Type} (S : List (Option V)) (v : V) :
    v ∈ baseDeletion S ↔ some v ∈ S := by
  simp [baseDeletion, List.mem_filterMap]

theorem nodup_baseDeletion {V : Type} (S : List (Option V)) (h : S.Nodup) :
    (baseDeletion S).Nodup := by
  induction S with
  | nil => simp [baseDeletion]
  | cons a S ih =>
    have h' := List.nodup_cons.mp h
    cases a with
    | none => exact ih h'.2
    | some a =>
      change (a :: baseDeletion S).Nodup
      exact List.nodup_cons.mpr ⟨fun ha => h'.1 ((mem_baseDeletion S a).mp ha), ih h'.2⟩

theorem reach_mono {V : Type} (G : V → V → Prop) (H : Option V → Option V → Prop)
    (S : List (Option V)) (hEdge : ∀ a b, G a b → H (some a) (some b))
    {a b : V} (h : Reach G (baseDeletion S) a b) : Reach H S (some a) (some b) := by
  induction h with
  | start h => exact .start (fun h' => h ((mem_baseDeletion S a).mpr h'))
  | step h hc he ih => exact .step ih (fun h' => hc ((mem_baseDeletion S _).mpr h')) (hEdge _ _ he)

def apexVertices {V : Type} (vs : List V) : List (Option V) := none :: vs.map some

theorem component_le {V : Type} (vs : List V) (S : List (Option V))
    (G : V → V → Prop) (H : Option V → Option V → Prop)
    (hvs : vs.Nodup) (hEdge : ∀ a b, G a b → H (some a) (some b)) (a : V) :
    (component vs (baseDeletion S) G a).length ≤
      (component (apexVertices vs) S H (some a)).length := by
  let C := component vs (baseDeletion S) G a
  let D := component (apexVertices vs) S H (some a)
  have hC : C.Nodup := List.Nodup.sublist List.filter_sublist hvs
  have sub : C ⊆ baseDeletion D := by
    intro b hb
    have hb' := (mem_component _ _ _ _ _).mp hb
    apply (mem_baseDeletion D b).mpr
    apply (mem_component _ _ _ _ _).mpr
    exact ⟨by simp [apexVertices, hb'.1], reach_mono G H S hEdge hb'.2⟩
  exact Nat.le_trans (hC.length_le_of_subset sub) (List.length_filterMap_le id D)

theorem nonempty_of_balanced_connected {V : Type} (vs : List V) (S : List (Option V))
    (H : Option V → Option V → Prop) (hn : 1 ≤ vs.length)
    (hconn : ∀ b ∈ apexVertices vs, Reach H [] none b)
    (hbal : balanced (apexVertices vs) S H ((vs.length + 2 - S.length) / 2)) :
    1 ≤ S.length := by
  cases S with
  | cons a S => simp
  | nil =>
    have hC : component (apexVertices vs) [] H none = apexVertices vs := by
      classical
      unfold component
      apply List.filter_eq_self.mpr
      intro b hb
      simp [hconn b hb]
    have h := hbal none (by simp [apexVertices]) (by simp)
    rw [hC] at h
    simp [apexVertices] at h
    omega

-- The classical balanced separator hypothesis is about half the ORIGINAL
-- order. The new balanced hypothesis is about ceil(RESIDUAL order / 2).
-- For a connected one-vertex extension of an even-order graph, the old
-- lower bound transfers, even if the added vertex is not deleted.
theorem prior_transfer {V : Type} (vs : List V) (S : List (Option V))
    (G : V → V → Prop) (H : Option V → Option V → Prop) (m N : Nat)
    (hvs : vs.Nodup) (hS : S.Nodup) (hSsub : S ⊆ apexVertices vs)
    (hN : vs.length = 2*N) (hNpos : 1 ≤ N)
    (hEdge : ∀ a b, G a b → H (some a) (some b))
    (hconn : ∀ b ∈ apexVertices vs, Reach H [] none b)
    (oldLower : ∀ T : List V, T.Nodup → T ⊆ vs → balanced vs T G N → m ≤ T.length)
    (newBalanced : balanced (apexVertices vs) S H ((vs.length + 2 - S.length)/2)) :
    m ≤ S.length := by
  have hq := nonempty_of_balanced_connected vs S H (by omega) hconn newBalanced
  have hhalf : (vs.length + 2 - S.length)/2 ≤ N := by omega
  have hbase : balanced vs (baseDeletion S) G N := by
    intro a ha hnot
    have h₁ := component_le vs S G H hvs hEdge a
    have h₂ := newBalanced (some a) (by simp [apexVertices, ha])
      (fun h => hnot ((mem_baseDeletion S a).mpr h))
    exact Nat.le_trans h₁ (Nat.le_trans h₂ hhalf)
  have hsub : baseDeletion S ⊆ vs := by
    intro a ha
    have hh := hSsub ((mem_baseDeletion S a).mp ha)
    simpa [apexVertices] using hh
  exact Nat.le_trans (oldLower _ (nodup_baseDeletion S hS) hsub hbase)
    (List.length_filterMap_le id S)

theorem even_side_violation (k s r : Nat) (hk : 4 ≤ k)
    (hs : 2*k ≤ s) (hr : r ≤ k) : r + 3 < s := by omega

#print axioms reach_mono
#print axioms component_le
#print axioms nonempty_of_balanced_connected
#print axioms prior_transfer
#print axioms even_side_violation
end ApexPriorTransfer85
