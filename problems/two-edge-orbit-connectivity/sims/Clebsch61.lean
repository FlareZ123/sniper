import Std

/-!
The explicit sixteen-vertex base graph for Agent 61's degree-37 example.

Vertices are the even-weight five-bit vectors.  Adjacency means that the
binary difference has weight four.  The declarations certify this base
graph and actual affine automorphisms; the subsequent join construction
and its vertex connectivity remain the separate mathematical argument.
-/

namespace Clebsch61

set_option maxRecDepth 200000
set_option maxHeartbeats 0

def weight (bits n : Nat) : Nat :=
  (List.range bits).foldl (fun k i => if n.testBit i then k + 1 else k) 0

/-- The first four coordinates are the input label; the last is its parity. -/
def encode (v : Nat) : Nat := v + 16 * (weight 4 v % 2)

def adjB (u v : Nat) : Bool :=
  decide (weight 5 (encode u ^^^ encode v) = 4)

def degree (u : Nat) : Nat :=
  (List.range 16).foldl (fun k v => if adjB u v then k + 1 else k) 0

/-- Swap the i-th and fourth coordinates, where coordinates are 0,...,4. -/
def swapCoordinate (i x : Nat) : Nat :=
  if x.testBit i == x.testBit 4 then x else x ^^^ (1 <<< i) ^^^ 16

/-- Translation by a, followed by the coordinate interchange i <-> 4. -/
def image (a i v : Nat) : Nat :=
  swapCoordinate i (encode a ^^^ encode v) % 16

/-- The actual inverse, in the reverse order. -/
def inverseImage (a i v : Nat) : Nat :=
  (encode a ^^^ swapCoordinate i (encode v)) % 16

theorem encoding_exact :
    (∀ v : Fin 16, encode v.val < 32 ∧ weight 5 (encode v.val) % 2 = 0 ∧
      encode v.val % 16 = v.val) ∧
    (∀ x : Fin 32, weight 5 x.val % 2 = 0 ↔
      ∃ v : Fin 16, encode v.val = x.val) := by
  decide +kernel

theorem coordinate_swaps_are_bijections :
    ∀ (i : Fin 5) (x : Fin 32),
      swapCoordinate i.val x.val < 32 ∧
      swapCoordinate i.val (swapCoordinate i.val x.val) = x.val ∧
      weight 5 (swapCoordinate i.val x.val) = weight 5 x.val := by
  decide +kernel

theorem coordinate_swaps_preserve_difference :
    ∀ (i : Fin 5) (x y : Fin 32),
      swapCoordinate i.val (x.val ^^^ y.val) =
        (swapCoordinate i.val x.val ^^^ swapCoordinate i.val y.val) := by
  decide +kernel

theorem affine_action_fidelity :
    ∀ (a : Fin 16) (i : Fin 5) (v : Fin 16),
      encode (image a.val i.val v.val) =
        swapCoordinate i.val (encode a.val ^^^ encode v.val) := by
  decide +kernel

theorem image_bounded (a : Fin 16) (i : Fin 5) (v : Fin 16) :
    image a.val i.val v.val < 16 := by
  exact Nat.mod_lt _ (by decide)

theorem inverse_image_bounded (a : Fin 16) (i : Fin 5) (v : Fin 16) :
    inverseImage a.val i.val v.val < 16 := by
  exact Nat.mod_lt _ (by decide)

theorem affine_actions_are_bijections :
    ∀ (a : Fin 16) (i : Fin 5) (v : Fin 16),
      inverseImage a.val i.val (image a.val i.val v.val) = v.val ∧
      image a.val i.val (inverseImage a.val i.val v.val) = v.val := by
  decide +kernel

theorem affine_actions_preserve_adjacency :
    ∀ (a : Fin 16) (i : Fin 5) (u v : Fin 16),
      adjB (image a.val i.val u.val) (image a.val i.val v.val) =
        adjB u.val v.val := by
  decide +kernel

theorem simple_undirected :
    (∀ u : Fin 16, adjB u.val u.val = false) ∧
    (∀ u v : Fin 16, adjB u.val v.val = adjB v.val u.val) := by
  decide +kernel

theorem regular_degree_five : ∀ u : Fin 16, degree u.val = 5 := by
  decide +kernel

theorem triangle_free :
    ∀ u v w : Fin 16, adjB u.val v.val = true →
      adjB v.val w.val = true → adjB w.val u.val = false := by
  decide +kernel

/-- An explicit path of length at most two between every pair. -/
theorem connected_by_paths_of_length_two :
    ∀ u v : Fin 16, u = v ∨ adjB u.val v.val = true ∨
      ∃ w : Fin 16, adjB u.val w.val = true ∧ adjB w.val v.val = true := by
  decide +kernel

theorem translations_reach_every_vertex :
    ∀ u v : Fin 16, ∃ a : Fin 16, image a.val 4 u.val = v.val := by
  decide +kernel

/-- Translating the first endpoint to zero and one actual coordinate
interchange sends any ordered edge to the fixed ordered edge (0,15). -/
theorem ordered_edge_to_standard :
    ∀ u v : Fin 16, adjB u.val v.val = true →
      ∃ i : Fin 5, image u.val i.val u.val = 0 ∧ image u.val i.val v.val = 15 := by
  decide +kernel

structure GraphAut where
  toFun : Fin 16 → Fin 16
  invFun : Fin 16 → Fin 16
  leftInv : ∀ v, invFun (toFun v) = v
  rightInv : ∀ v, toFun (invFun v) = v
  adjacency : ∀ u v, adjB (toFun u).val (toFun v).val = adjB u.val v.val

def affineAut (a : Fin 16) (i : Fin 5) : GraphAut where
  toFun v := ⟨image a.val i.val v.val, image_bounded a i v⟩
  invFun v := ⟨inverseImage a.val i.val v.val, inverse_image_bounded a i v⟩
  leftInv v := by
    apply Fin.ext
    exact (affine_actions_are_bijections a i v).1
  rightInv v := by
    apply Fin.ext
    exact (affine_actions_are_bijections a i v).2
  adjacency u v := affine_actions_preserve_adjacency a i u v

def inverseAut (g : GraphAut) : GraphAut where
  toFun := g.invFun
  invFun := g.toFun
  leftInv := g.rightInv
  rightInv := g.leftInv
  adjacency u v := by
    have h := g.adjacency (g.invFun u) (g.invFun v)
    simpa only [g.rightInv] using h.symm

def composeAut (g h : GraphAut) : GraphAut where
  toFun v := g.toFun (h.toFun v)
  invFun v := h.invFun (g.invFun v)
  leftInv v := by simp only [g.leftInv, h.leftInv]
  rightInv v := by simp only [h.rightInv, g.rightInv]
  adjacency u v :=
    (g.adjacency (h.toFun u) (h.toFun v)).trans (h.adjacency u v)

theorem vertex_transitive :
    ∀ u v : Fin 16, ∃ g : GraphAut, g.toFun u = v := by
  intro u v
  obtain ⟨a, ha⟩ := translations_reach_every_vertex u v
  refine ⟨affineAut a ⟨4, by decide⟩, ?_⟩
  apply Fin.ext
  exact ha

theorem ordered_edge_transitive :
    ∀ u v x y : Fin 16, adjB u.val v.val = true → adjB x.val y.val = true →
      ∃ g : GraphAut, g.toFun u = x ∧ g.toFun v = y := by
  intro u v x y huv hxy
  obtain ⟨i, hi₀, hi₁₅⟩ := ordered_edge_to_standard u v huv
  obtain ⟨j, hj₀, hj₁₅⟩ := ordered_edge_to_standard x y hxy
  let g := composeAut (inverseAut (affineAut x j)) (affineAut u i)
  refine ⟨g, ?_, ?_⟩
  · apply Fin.ext
    change inverseImage x.val j.val (image u.val i.val u.val) = x.val
    rw [hi₀, ← hj₀]
    exact (affine_actions_are_bijections x j x).1
  · apply Fin.ext
    change inverseImage x.val j.val (image u.val i.val v.val) = y.val
    rw [hi₁₅, ← hj₁₅]
    exact (affine_actions_are_bijections x j y).1

theorem clebsch_base_graph_certificate :
    ((∀ u : Fin 16, adjB u.val u.val = false) ∧
      (∀ u v : Fin 16, adjB u.val v.val = adjB v.val u.val)) ∧
    (∀ u : Fin 16, degree u.val = 5) ∧
    (∀ u v w : Fin 16, adjB u.val v.val = true →
      adjB v.val w.val = true → adjB w.val u.val = false) ∧
    (∀ u v : Fin 16, u = v ∨ adjB u.val v.val = true ∨
      ∃ w : Fin 16, adjB u.val w.val = true ∧ adjB w.val v.val = true) ∧
    (∀ u v : Fin 16, ∃ g : GraphAut, g.toFun u = v) ∧
    (∀ u v x y : Fin 16, adjB u.val v.val = true → adjB x.val y.val = true →
      ∃ g : GraphAut, g.toFun u = x ∧ g.toFun v = y) := by
  exact ⟨simple_undirected, regular_degree_five, triangle_free,
    connected_by_paths_of_length_two, vertex_transitive, ordered_edge_transitive⟩

#print axioms encoding_exact
#print axioms coordinate_swaps_are_bijections
#print axioms coordinate_swaps_preserve_difference
#print axioms affine_action_fidelity
#print axioms affine_actions_are_bijections
#print axioms affine_actions_preserve_adjacency
#print axioms regular_degree_five
#print axioms triangle_free
#print axioms connected_by_paths_of_length_two
#print axioms ordered_edge_transitive
#print axioms clebsch_base_graph_certificate

end Clebsch61
