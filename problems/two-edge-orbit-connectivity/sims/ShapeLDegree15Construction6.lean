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
