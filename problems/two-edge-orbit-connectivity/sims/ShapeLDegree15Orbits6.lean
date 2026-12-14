import Std

/-!
Agent 6, 14 December 2026. Literal construction from Section 5 of
`even-degree-frontier-and-degree15-agent6.md`.

Five copies of K_8 × K_3 and eight hubs give 128 vertices, all of degree 15.
The graph remains connected after any at most seven vertex deletions, while
removing the eight hubs disconnects it. The path relation below is the actual
reflexive/transitive closure of surviving graph edges. No orbit classification,
full-automorphism assertion, or lower bound for all shape-(L) graphs is claimed.
Lean 4.36.0-rc2, standard library only. No native_decide or added axioms.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ShapeLDegree15Construction6

inductive Vertex where
  | hub : Fin 8 → Vertex
  | point : Fin 5 → Fin 8 → Fin 3 → Vertex
  deriving DecidableEq, Repr

open Vertex

def vertices : List Vertex :=
  (List.finRange 8).map hub ++ (List.finRange 5).flatMap (fun b =>
    (List.finRange 8).flatMap (fun i => (List.finRange 3).map (point b i)))

theorem vertices_complete (v : Vertex) : v ∈ vertices := by
  cases v <;> simp [vertices]

theorem vertices_nodup : vertices.Nodup := by decide

theorem vertex_count : vertices.length = 128 := by decide

def Adj : Vertex → Vertex → Prop
  | hub _, hub _ => False
  | hub i, point _ j _ => i = j
  | point _ i _, hub j => i = j
  | point b i y, point c j z => b = c ∧ i ≠ j ∧ y ≠ z

instance (u v : Vertex) : Decidable (Adj u v) := by
  cases u <;> cases v <;> unfold Adj <;> infer_instance

theorem adj_symm {u v : Vertex} (h : Adj u v) : Adj v u := by
  cases u <;> cases v <;> simp only [Adj] at * <;> grind

theorem adj_irrefl (v : Vertex) : ¬ Adj v v := by
  cases v <;> simp [Adj]

def degree (v : Vertex) : Nat := (vertices.filter (fun w => decide (Adj v w))).length

private theorem hub_degree_all : ∀ i : Fin 8, degree (hub i) = 15 := by decide
private theorem point_degree_all :
    ∀ b : Fin 5, ∀ i : Fin 8, ∀ y : Fin 3, degree (point b i y) = 15 := by decide

theorem degree_fifteen (v : Vertex) : degree v = 15 := by
  cases v with
  | hub i => exact hub_degree_all i
  | point b i y => exact point_degree_all b i y

/-- A path in the induced graph after deletion, including length-zero paths. -/
inductive PathAvoid (deleted : List Vertex) : Vertex → Vertex → Prop where
  | refl (v : Vertex) (hv : v ∉ deleted) : PathAvoid deleted v v
  | edge {u v : Vertex} (hu : u ∉ deleted) (hv : v ∉ deleted)
      (h : Adj u v) : PathAvoid deleted u v
  | trans {u v w : Vertex} : PathAvoid deleted u v → PathAvoid deleted v w →
      PathAvoid deleted u w

theorem PathAvoid.symm {s : List Vertex} {u v : Vertex}
    (h : PathAvoid s u v) : PathAvoid s v u := by
  induction h with
  | refl v hv => exact .refl v hv
  | edge hu hv h => exact .edge hv hu (adj_symm h)
  | trans h₁ h₂ ih₁ ih₂ => exact .trans ih₂ ih₁

private theorem nodup_length_subset {α : Type} [DecidableEq α]
    (l : List α) (h : l.Nodup) (s : List α)
    (hs : ∀ x, x ∈ l → x ∈ s) : l.length ≤ s.length := by
  induction l generalizing s with
  | nil => simp
  | cons a l ih =>
    have hp := List.nodup_cons.mp h
    have ha : a ∈ s := hs a (by simp)
    have he : ∀ x, x ∈ l → x ∈ s.erase a := by
      intro x hx
      have hne : x ≠ a := by intro e; subst x; exact hp.1 hx
      exact (List.mem_erase_of_ne hne).mpr (hs x (by simp [hx]))
    have hh := ih hp.2 (s.erase a) he
    have hl := List.length_erase_of_mem ha
    have hpos : 0 < s.length := by cases s with | nil => simp at ha | cons => simp
    simp only [List.length_cons]
    omega

private theorem eight_injective_members {α : Type} [DecidableEq α]
    (f : Fin 8 → α) (hf : ∀ i j, f i = f j → i = j)
    (s : List α) (hs : ∀ i, f i ∈ s) : 8 ≤ s.length := by
  have hn : ((List.finRange 8).map f).Nodup := by
    apply List.nodup_iff_pairwise_ne.mpr
    exact List.Pairwise.map f (fun i j h e => h (hf i j e))
      (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange 8))
  have he := nodup_length_subset ((List.finRange 8).map f) hn s (by
    intro x hx
    obtain ⟨i, hi, he⟩ := List.mem_map.mp hx
    subst x
    exact hs i)
  simpa using he

/-- Eight disjoint pairs cannot all be hit by a list of at most seven vertices. -/
theorem avoid_eight_pairs (s : List Vertex) (hs : s.length ≤ 7)
    (u v : Fin 8 → Vertex)
    (hd : ∀ i j, i ≠ j →
      u i ≠ u j ∧ u i ≠ v j ∧ v i ≠ u j ∧ v i ≠ v j) :
    ∃ i, u i ∉ s ∧ v i ∉ s := by
  classical
  apply Classical.byContradiction
  intro h
  have hh : ∀ i, u i ∈ s ∨ v i ∈ s := by
    intro i
    by_cases hi : u i ∈ s
    · exact Or.inl hi
    · exact Or.inr (Classical.byContradiction (fun hj => h ⟨i, hi, hj⟩))
  let f : Fin 8 → Vertex := fun i => if u i ∈ s then u i else v i
  have hf : ∀ i j, f i = f j → i = j := by
    intro i j he
    apply Classical.byContradiction
    intro hij
    have hh := hd i j hij
    by_cases hi : u i ∈ s <;> by_cases hj : u j ∈ s <;>
      simp only [f, hi, hj, ↓reduceIte] at he <;> grind
  have hm : ∀ i, f i ∈ s := by
    intro i
    have hh := hh i
    by_cases hi : u i ∈ s <;> simp [f, hi] <;> grind
  have hc := eight_injective_members f hf s hm
  omega

def nextColumn (y : Fin 3) : Fin 3 := ⟨(y.val + 1) % 3, Nat.mod_lt _ (by decide)⟩

private theorem nextColumn_ne : ∀ y : Fin 3, y ≠ nextColumn y := by decide

/-- The second vertex of a candidate route from a block vertex to hub k. -/
def spokeIntermediate (b : Fin 5) (i : Fin 8) (y : Fin 3) (k : Fin 8) : Vertex :=
  if k = i then hub k else point b k (nextColumn y)

private theorem spoke_pairs_disjoint (b : Fin 5) (i : Fin 8) (y : Fin 3) :
    ∀ k l : Fin 8, k ≠ l →
      hub k ≠ hub l ∧ hub k ≠ spokeIntermediate b i y l ∧
      spokeIntermediate b i y k ≠ hub l ∧
      spokeIntermediate b i y k ≠ spokeIntermediate b i y l := by
  intro k l hkl
  unfold spokeIntermediate
  split <;> split <;> simp_all

theorem point_reaches_surviving_hub (s : List Vertex) (hs : s.length ≤ 7)
    (b : Fin 5) (i : Fin 8) (y : Fin 3) (hv : point b i y ∉ s) :
    ∃ k : Fin 8, hub k ∉ s ∧ PathAvoid s (point b i y) (hub k) := by
  obtain ⟨k, hk, hm⟩ := avoid_eight_pairs s hs hub (spokeIntermediate b i y)
    (spoke_pairs_disjoint b i y)
  refine ⟨k, hk, ?_⟩
  by_cases hki : k = i
  · subst k
    exact .edge hv hk (by simp [Adj])
  · have hm' : point b k (nextColumn y) ∉ s := by
      simpa [spokeIntermediate, hki] using hm
    exact .trans (.edge hv hm' (by simp [Adj, Ne.symm hki, nextColumn_ne y]))
      (.edge hm' hk (by simp [Adj]))

def routeBlock (q : Fin 8) : Fin 5 := ⟨q.val / 3, by omega⟩
def routeColumn (q : Fin 8) : Fin 3 := ⟨q.val % 3, Nat.mod_lt _ (by decide)⟩
def routeFirst (i : Fin 8) (q : Fin 8) : Vertex := point (routeBlock q) i (routeColumn q)
def routeSecond (j : Fin 8) (q : Fin 8) : Vertex :=
  point (routeBlock q) j (nextColumn (routeColumn q))

private theorem hub_route_pairs_disjoint :
    ∀ i j : Fin 8, i ≠ j → ∀ k l : Fin 8, k ≠ l →
      routeFirst i k ≠ routeFirst i l ∧ routeFirst i k ≠ routeSecond j l ∧
      routeSecond j k ≠ routeFirst i l ∧ routeSecond j k ≠ routeSecond j l := by decide

theorem surviving_hubs_connected (s : List Vertex) (hs : s.length ≤ 7)
    (i j : Fin 8) (hi : hub i ∉ s) (hj : hub j ∉ s) :
    PathAvoid s (hub i) (hub j) := by
  by_cases hij : i = j
  · subst j
    exact .refl _ hi
  · obtain ⟨q, hq₁, hq₂⟩ := avoid_eight_pairs s hs (routeFirst i) (routeSecond j)
      (hub_route_pairs_disjoint i j hij)
    have e₁ : Adj (hub i) (routeFirst i q) := by simp [Adj, routeFirst]
    have e₂ : Adj (routeFirst i q) (routeSecond j q) := by
      simp [Adj, routeFirst, routeSecond, hij, nextColumn_ne]
    have e₃ : Adj (routeSecond j q) (hub j) := by simp [Adj, routeSecond]
    exact .trans (.edge hi hq₁ e₁) (.trans (.edge hq₁ hq₂ e₂) (.edge hq₂ hj e₃))

theorem vertex_reaches_surviving_hub (s : List Vertex) (hs : s.length ≤ 7)
    (v : Vertex) (hv : v ∉ s) :
    ∃ i : Fin 8, hub i ∉ s ∧ PathAvoid s v (hub i) := by
  cases v with
  | hub i => exact ⟨i, hv, .refl _ hv⟩
  | point b i y => exact point_reaches_surviving_hub s hs b i y hv

/-- The full universal mixed-deletion connectivity statement, with no case search
    over deletion sets and no restriction on which types of vertices are deleted. -/
theorem connected_after_seven_deletions (s : List Vertex) (hs : s.length ≤ 7)
    (u v : Vertex) (hu : u ∉ s) (hv : v ∉ s) : PathAvoid s u v := by
  obtain ⟨i, hi, hui⟩ := vertex_reaches_surviving_hub s hs u hu
  obtain ⟨j, hj, hvj⟩ := vertex_reaches_surviving_hub s hs v hv
  exact .trans hui (.trans (surviving_hubs_connected s hs i j hi hj) hvj.symm)

def hubCut : List Vertex := (List.finRange 8).map hub

theorem hubCut_card : hubCut.length = 8 ∧ hubCut.Nodup := by decide

def blockNumber : Vertex → Nat
  | hub _ => 5
  | point b _ _ => b.val

private theorem surviving_edge_same_block {u v : Vertex}
    (hu : u ∉ hubCut) (hv : v ∉ hubCut) (h : Adj u v) :
    blockNumber u = blockNumber v := by
  cases u <;> cases v <;> simp [hubCut, Adj, blockNumber] at * <;> grind

theorem hubCut_path_same_block {u v : Vertex} (h : PathAvoid hubCut u v) :
    blockNumber u = blockNumber v := by
  induction h with
  | refl v hv => rfl
  | edge hu hv h => exact surviving_edge_same_block hu hv h
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

/-- Two explicit surviving vertices lie in distinct components after the eight hubs
    are removed. Thus this same graph has connectivity exactly eight. -/
theorem hubCut_disconnects :
    point 0 0 0 ∉ hubCut ∧ point 1 0 0 ∉ hubCut ∧
      ¬ PathAvoid hubCut (point 0 0 0) (point 1 0 0) := by
  refine ⟨by decide, by decide, ?_⟩
  intro h
  have he := hubCut_path_same_block h
  simp [blockNumber] at he

/-- One complete certificate for the literal graph; the universal lower bound
    m_L(15) ≥ 8 and shape-(L) automorphism classification remain analytic. -/
theorem literal_construction_certificate :
    vertices.Nodup ∧ vertices.length = 128 ∧
    (∀ v, v ∈ vertices) ∧ (∀ v, degree v = 15) ∧
    (∀ s : List Vertex, s.length ≤ 7 → ∀ u v, u ∉ s → v ∉ s → PathAvoid s u v) ∧
    hubCut.length = 8 ∧ hubCut.Nodup ∧
    point 0 0 0 ∉ hubCut ∧ point 1 0 0 ∉ hubCut ∧
      ¬ PathAvoid hubCut (point 0 0 0) (point 1 0 0) :=
  ⟨vertices_nodup, vertex_count, vertices_complete, degree_fifteen,
   connected_after_seven_deletions, hubCut_card.1, hubCut_card.2,
   hubCut_disconnects.1, hubCut_disconnects.2.1, hubCut_disconnects.2.2⟩

#print axioms vertices_nodup
#print axioms degree_fifteen
#print axioms connected_after_seven_deletions
#print axioms hubCut_disconnects
#print axioms literal_construction_certificate

end ShapeLDegree15Construction6

/-! Standalone extension: the preceding construction source is copied unchanged.
The following coordinate permutations and triangle invariant prove the exact
two vertex-orbit and two unoriented edge-orbit statements for the full group. -/

namespace ShapeLDegree15Orbits6
open ShapeLDegree15Construction6
open Vertex

structure Permutation (α : Type) where
  f : α → α
  g : α → α
  gf : ∀ a, g (f a) = a
  fg : ∀ a, f (g a) = a

namespace Permutation

@[simp] theorem map_eq_iff {α : Type} (p : Permutation α) (a b : α) :
    p.f a = p.f b ↔ a = b := by
  constructor
  · intro h
    have he := congrArg p.g h
    simpa [p.gf] using he
  · intro h
    exact congrArg p.f h

def identity (α : Type) : Permutation α := ⟨id, id, fun _ => rfl, fun _ => rfl⟩

def compose {α : Type} (p q : Permutation α) : Permutation α where
  f := fun a => q.f (p.f a)
  g := fun a => p.g (q.g a)
  gf := by intro a; simp [q.gf, p.gf]
  fg := by intro a; simp [p.fg, q.fg]

def exchange {α : Type} [DecidableEq α] (a b x : α) : α :=
  if x = a then b else if x = b then a else x

@[simp] theorem exchange_left {α : Type} [DecidableEq α] (a b : α) :
    exchange a b a = b := by simp [exchange]

@[simp] theorem exchange_right {α : Type} [DecidableEq α] (a b : α) :
    exchange a b b = a := by by_cases h : a = b <;> simp_all [exchange]

theorem exchange_fixed {α : Type} [DecidableEq α] {a b x : α}
    (ha : x ≠ a) (hb : x ≠ b) : exchange a b x = x := by simp [exchange, ha, hb]

theorem exchange_involutive {α : Type} [DecidableEq α] (a b x : α) :
    exchange a b (exchange a b x) = x := by
  by_cases ha : x = a
  · subst x; simp
  · by_cases hb : x = b
    · subst x; simp
    · simp [exchange, ha, hb]

def swap {α : Type} [DecidableEq α] (a b : α) : Permutation α :=
  ⟨exchange a b, exchange a b, exchange_involutive a b, exchange_involutive a b⟩

theorem one_point {α : Type} [DecidableEq α] (a b : α) :
    ∃ p : Permutation α, p.f a = b := ⟨swap a b, exchange_left a b⟩

/-- An explicit permutation carrying any ordered distinct pair to another. -/
theorem two_points {α : Type} [DecidableEq α] (a b c d : α)
    (hab : a ≠ b) (hcd : c ≠ d) :
    ∃ p : Permutation α, p.f a = c ∧ p.f b = d := by
  let p := swap a c
  have ha : p.f a = c := exchange_left a c
  have hb : c ≠ p.f b := by
    intro h
    have he : p.f a = p.f b := ha.trans h
    exact hab ((map_eq_iff p a b).mp he)
  let q := swap (p.f b) d
  refine ⟨compose p q, ?_, ?_⟩
  · change exchange (p.f b) d (p.f a) = c
    rw [ha]
    exact exchange_fixed hb hcd
  · exact exchange_left (p.f b) d

end Permutation

/-- Full graph automorphism: an arbitrary invertible vertex map preserving
    adjacency in both directions. No restriction to coordinate maps is imposed. -/
structure Automorphism where
  f : Vertex → Vertex
  g : Vertex → Vertex
  gf : ∀ v, g (f v) = v
  fg : ∀ v, f (g v) = v
  adj_iff : ∀ u v, Adj (f u) (f v) ↔ Adj u v

def coordinateMap (B : Fin 5 → Fin 5) (I : Fin 8 → Fin 8) (Y : Fin 3 → Fin 3) :
    Vertex → Vertex
  | hub i => hub (I i)
  | point b i y => point (B b) (I i) (Y y)

def coordinateAutomorphism (B : Permutation (Fin 5)) (I : Permutation (Fin 8))
    (Y : Permutation (Fin 3)) : Automorphism where
  f := coordinateMap B.f I.f Y.f
  g := coordinateMap B.g I.g Y.g
  gf := by intro v; cases v <;> simp [coordinateMap, B.gf, I.gf, Y.gf]
  fg := by intro v; cases v <;> simp [coordinateMap, B.fg, I.fg, Y.fg]
  adj_iff := by intro u v; cases u <;> cases v <;> simp [coordinateMap, Adj]

def IsHub : Vertex → Prop
  | hub _ => True
  | point _ _ _ => False

def TriangleAt (v : Vertex) : Prop := ∃ u w, Adj v u ∧ Adj u w ∧ Adj w v

theorem hub_has_no_triangle (i : Fin 8) : ¬ TriangleAt (hub i) := by
  rintro ⟨u, w, hu, huw, hw⟩
  cases u <;> cases w <;> simp [Adj] at * <;> grind

def nextRow (i : Fin 8) : Fin 8 := ⟨(i.val + 1) % 8, Nat.mod_lt _ (by decide)⟩
def secondRow (i : Fin 8) : Fin 8 := ⟨(i.val + 2) % 8, Nat.mod_lt _ (by decide)⟩

private theorem triangle_coordinates : ∀ i : Fin 8, ∀ y : Fin 3,
    i ≠ nextRow i ∧ nextRow i ≠ secondRow i ∧ secondRow i ≠ i ∧
    y ≠ nextColumn y ∧ nextColumn y ≠ nextColumn (nextColumn y) ∧
      nextColumn (nextColumn y) ≠ y := by decide

theorem point_has_triangle (b : Fin 5) (i : Fin 8) (y : Fin 3) :
    TriangleAt (point b i y) := by
  have h := triangle_coordinates i y
  refine ⟨point b (nextRow i) (nextColumn y),
    point b (secondRow i) (nextColumn (nextColumn y)), ?_, ?_, ?_⟩ <;>
    simp [Adj] <;> grind

theorem triangle_iff_not_hub (v : Vertex) : TriangleAt v ↔ ¬ IsHub v := by
  cases v with
  | hub i => simp [IsHub, hub_has_no_triangle]
  | point b i y => simp [IsHub, point_has_triangle]

theorem Automorphism.triangle_iff (A : Automorphism) (v : Vertex) :
    TriangleAt (A.f v) ↔ TriangleAt v := by
  constructor
  · rintro ⟨u, w, hu, huw, hw⟩
    refine ⟨A.g u, A.g w, ?_, ?_, ?_⟩
    · apply (A.adj_iff _ _).mp
      simpa [A.fg] using hu
    · apply (A.adj_iff _ _).mp
      simpa [A.fg] using huw
    · apply (A.adj_iff _ _).mp
      simpa [A.fg] using hw
  · rintro ⟨u, w, hu, huw, hw⟩
    exact ⟨A.f u, A.f w, (A.adj_iff _ _).mpr hu,
      (A.adj_iff _ _).mpr huw, (A.adj_iff _ _).mpr hw⟩

/-- Every automorphism of the graph preserves the hub/product-vertex distinction. -/
theorem Automorphism.hub_iff (A : Automorphism) (v : Vertex) :
    IsHub (A.f v) ↔ IsHub v := by
  have h := A.triangle_iff v
  rw [triangle_iff_not_hub, triangle_iff_not_hub] at h
  cases v <;> cases he : A.f _ <;> simp [IsHub, he] at * <;> grind

theorem spokes_transitive (b c : Fin 5) (i j : Fin 8) (y z : Fin 3) :
    ∃ A : Automorphism, A.f (hub i) = hub j ∧
      A.f (point b i y) = point c j z := by
  refine ⟨coordinateAutomorphism (Permutation.swap b c) (Permutation.swap i j)
    (Permutation.swap y z), ?_, ?_⟩ <;>
    simp [coordinateAutomorphism, coordinateMap, Permutation.swap]

theorem hubs_transitive (i j : Fin 8) : ∃ A : Automorphism, A.f (hub i) = hub j := by
  obtain ⟨A, h, _⟩ := spokes_transitive 0 0 i j 0 0
  exact ⟨A, h⟩

theorem points_transitive (b c : Fin 5) (i j : Fin 8) (y z : Fin 3) :
    ∃ A : Automorphism, A.f (point b i y) = point c j z := by
  obtain ⟨A, _, h⟩ := spokes_transitive b c i j y z
  exact ⟨A, h⟩

/-- Exactly the two vertex orbits under the full automorphism group. -/
theorem full_vertex_orbits (u v : Vertex) :
    (∃ A : Automorphism, A.f u = v) ↔ (IsHub u ↔ IsHub v) := by
  constructor
  · rintro ⟨A, h⟩
    have he := A.hub_iff u
    simpa [h] using he.symm
  · intro h
    cases u with
    | hub i =>
      cases v with
      | hub j => exact hubs_transitive i j
      | point b j y => simp [IsHub] at h
    | point b i y =>
      cases v with
      | hub j => simp [IsHub] at h
      | point c j z => exact points_transitive b c i j y z

theorem internal_edges_transitive (b c : Fin 5) (i j k l : Fin 8)
    (y z p q : Fin 3) (hij : i ≠ j) (hkl : k ≠ l) (hyz : y ≠ z) (hpq : p ≠ q) :
    ∃ A : Automorphism,
      A.f (point b i y) = point c k p ∧ A.f (point b j z) = point c l q := by
  obtain ⟨I, hi, hj⟩ := Permutation.two_points i j k l hij hkl
  obtain ⟨Y, hy, hz⟩ := Permutation.two_points y z p q hyz hpq
  refine ⟨coordinateAutomorphism (Permutation.swap b c) I Y, ?_, ?_⟩ <;>
    simp [coordinateAutomorphism, coordinateMap, Permutation.swap, hi, hj, hy, hz]

/-- Whether an edge belongs to the hub/product-vertex type. -/
def SpokeType (u v : Vertex) : Prop := IsHub u ∨ IsHub v

theorem Automorphism.spokeType_iff (A : Automorphism) (u v : Vertex) :
    SpokeType (A.f u) (A.f v) ↔ SpokeType u v := by
  simp [SpokeType, A.hub_iff]

def SameEdgeOrbit (u v x y : Vertex) : Prop :=
  ∃ A : Automorphism, (A.f u = x ∧ A.f v = y) ∨ (A.f u = y ∧ A.f v = x)

/-- Exactly the two unoriented edge orbits under the full automorphism group. -/
theorem full_edge_orbits (u v x y : Vertex) (huv : Adj u v) (hxy : Adj x y) :
    SameEdgeOrbit u v x y ↔ (SpokeType u v ↔ SpokeType x y) := by
  constructor
  · rintro ⟨A, h | h⟩
    · have he := A.spokeType_iff u v
      simpa [h.1, h.2] using he.symm
    · have he := A.spokeType_iff u v
      simpa [h.1, h.2, SpokeType, or_comm] using he.symm
  · intro ht
    cases u with
    | hub i =>
      cases v with
      | hub j => simp [Adj] at huv
      | point b j z =>
        have hij : i = j := huv
        subst j
        cases x with
        | hub k =>
          cases y with
          | hub l => simp [Adj] at hxy
          | point c l q =>
            have hkl : k = l := hxy
            subst l
            obtain ⟨A, hA, hB⟩ := spokes_transitive b c i k z q
            exact ⟨A, Or.inl ⟨hA, hB⟩⟩
        | point c k p =>
          cases y with
          | hub l =>
            have hkl : k = l := hxy
            subst l
            obtain ⟨A, hA, hB⟩ := spokes_transitive b c i k z p
            exact ⟨A, Or.inr ⟨hA, hB⟩⟩
          | point d l q => simp [SpokeType, IsHub] at ht
    | point b i z =>
      cases v with
      | hub j =>
        have hij : i = j := huv
        subst j
        cases x with
        | hub k =>
          cases y with
          | hub l => simp [Adj] at hxy
          | point c l q =>
            have hkl : k = l := hxy
            subst l
            obtain ⟨A, hA, hB⟩ := spokes_transitive b c i k z q
            exact ⟨A, Or.inr ⟨hB, hA⟩⟩
        | point c k p =>
          cases y with
          | hub l =>
            have hkl : k = l := hxy
            subst l
            obtain ⟨A, hA, hB⟩ := spokes_transitive b c i k z p
            exact ⟨A, Or.inl ⟨hB, hA⟩⟩
          | point d l q => simp [SpokeType, IsHub] at ht
      | point d j w =>
        have h := huv
        change b = d ∧ i ≠ j ∧ z ≠ w at h
        rcases h with ⟨hbd, hij, hzw⟩
        subst d
        cases x with
        | hub k => simp [SpokeType, IsHub] at ht
        | point c k p =>
          cases y with
          | hub l => simp [SpokeType, IsHub] at ht
          | point d l q =>
            have h := hxy
            change c = d ∧ k ≠ l ∧ p ≠ q at h
            rcases h with ⟨hcd, hkl, hpq⟩
            subst d
            obtain ⟨A, hA, hB⟩ := internal_edges_transitive b c i j k l z w p q
              hij hkl hzw hpq
            exact ⟨A, Or.inl ⟨hA, hB⟩⟩

theorem hubs_independent (u v : Vertex) (hu : IsHub u) (hv : IsHub v) : ¬ Adj u v := by
  cases u <;> cases v <;> simp [IsHub, Adj] at *

/-- Both vertex and edge classes actually occur; the orbit classifications above
    therefore assert two orbits, rather than at most two empty-or-nonempty classes. -/
theorem classes_nonempty :
    IsHub (hub 0) ∧ ¬ IsHub (point 0 0 0) ∧
    Adj (hub 0) (point 0 0 0) ∧ SpokeType (hub 0) (point 0 0 0) ∧
    Adj (point 0 0 0) (point 0 1 1) ∧ ¬ SpokeType (point 0 0 0) (point 0 1 1) := by simp [IsHub, Adj, SpokeType]

/-- Complete source-faithful certificate for this 128-vertex construction:
    simple undirected, 15-regular, vertex connectivity exactly eight, exactly two
    full-group vertex orbits and two full-group unoriented edge orbits, with
    the hub orbit independent. This is the upper-bound construction only; the
    universal lower bound over other shape-(L) graphs is not asserted here. -/
theorem shapeL_degree15_connectivity8 :
    vertices.Nodup ∧ vertices.length = 128 ∧ (∀ v, v ∈ vertices) ∧
    (∀ v, degree v = 15) ∧ (∀ v, ¬ Adj v v) ∧
    (∀ u v, Adj u v → Adj v u) ∧
    (∀ s : List Vertex, s.length ≤ 7 → ∀ u v, u ∉ s → v ∉ s → PathAvoid s u v) ∧
    hubCut.length = 8 ∧ hubCut.Nodup ∧
    point 0 0 0 ∉ hubCut ∧ point 1 0 0 ∉ hubCut ∧
    ¬ PathAvoid hubCut (point 0 0 0) (point 1 0 0) ∧
    (∀ u v, (∃ A : Automorphism, A.f u = v) ↔ (IsHub u ↔ IsHub v)) ∧
    (∀ u v x y, Adj u v → Adj x y →
      (SameEdgeOrbit u v x y ↔ (SpokeType u v ↔ SpokeType x y))) ∧
    (∀ u v, IsHub u → IsHub v → ¬ Adj u v) ∧
    (∃ u v, IsHub u ∧ ¬ IsHub v) ∧
    (∃ u v, Adj u v ∧ SpokeType u v) ∧
    (∃ u v, Adj u v ∧ ¬ SpokeType u v) := by
  refine ⟨vertices_nodup, vertex_count, vertices_complete, degree_fifteen,
    adj_irrefl, (fun _ _ h => adj_symm h), connected_after_seven_deletions,
    hubCut_card.1, hubCut_card.2, hubCut_disconnects.1, hubCut_disconnects.2.1,
    hubCut_disconnects.2.2, full_vertex_orbits, full_edge_orbits,
    hubs_independent, ?_, ?_, ?_⟩
  · exact ⟨hub 0, point 0 0 0, classes_nonempty.1, classes_nonempty.2.1⟩
  · exact ⟨hub 0, point 0 0 0, classes_nonempty.2.2.1, classes_nonempty.2.2.2.1⟩
  · exact ⟨point 0 0 0, point 0 1 1, classes_nonempty.2.2.2.2.1,
      classes_nonempty.2.2.2.2.2⟩

#print axioms shapeL_degree15_connectivity8

#print axioms Automorphism.hub_iff
#print axioms full_vertex_orbits
#print axioms full_edge_orbits
#print axioms hubs_independent
#print axioms classes_nonempty

end ShapeLDegree15Orbits6
