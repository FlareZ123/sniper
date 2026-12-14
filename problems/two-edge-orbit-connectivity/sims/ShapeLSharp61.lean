import Std

/-!
Local certificates for Agent 61's strengthened shape-L bound.

Part I excludes the numerical atom profile kappa = p + 1 and b >= 2,
except for p = t = 2.  It does not formalize atom theory or the subsequent
perfect-matching obstruction.

Part II is an explicit nine-vertex graph.  The finite connectivity statement
checks a bounded Boolean breadth-first search, together with the exact
adjacency-to-neighbor-mask correspondence.  It is not a general theorem
equating Boolean reachability with abstract graph connectivity.
-/

namespace ShapeLSharp61

/-! ## Part I: subtraction-free numerical inequality -/

theorem next_boundary_polynomial_ge_three (p t b : Nat)
    (hp : 3 ≤ p) (ht : p ≤ t) (hb : 2 ≤ b) (hbp : b ≤ p + 1) :
    (p + 1) * t + b * b < b * (p * t + 1) := by
  let s := b - 1
  have hs : 1 ≤ s := by dsimp [s]; omega
  have hbs : b = s + 1 := by dsimp [s]; omega
  have hthree : 3 * t ≤ p * t := Nat.mul_le_mul_right t hp
  have hbase : t + p + 3 ≤ p * t := by omega
  have hmass := Nat.mul_le_mul_right s hbase
  simp only [Nat.add_mul] at hmass
  have hts : t ≤ t * s := by
    have h := Nat.mul_le_mul_left t hs
    simpa only [Nat.mul_one] using h
  have hcap := Nat.mul_le_mul_right s hbp
  simp only [Nat.add_mul, Nat.one_mul] at hcap
  have hcore : t + b * s < (p * t) * s := by omega
  have hleft : (p + 1) * t = p * t + t := by
    simp only [Nat.add_mul, Nat.one_mul]
  have hsquare : b * b = b * s + b := by
    calc
      b * b = b * (s + 1) := congrArg (fun n : Nat => b * n) hbs
      _ = b * s + b := by simp only [Nat.mul_add, Nat.mul_one]
  have hright : b * (p * t + 1) = (p * t) * s + p * t + b := by
    calc
      b * (p * t + 1) = (p * t) * b + b := by
        simp only [Nat.mul_add, Nat.mul_one, Nat.mul_comm b (p * t)]
      _ = (p * t) * (s + 1) + b :=
        congrArg (fun n : Nat => (p * t) * n + b) hbs
      _ = (p * t) * s + p * t + b := by
        simp only [Nat.mul_add, Nat.mul_one]
  omega

theorem next_boundary_polynomial_two (t b : Nat)
    (ht : 3 ≤ t) (hb : 2 ≤ b) (hbp : b ≤ 3) :
    3 * t + b * b < b * (2 * t + 1) := by
  have hcases : b = 2 ∨ b = 3 := by omega
  rcases hcases with h | h
  · subst b
    omega
  · subst b
    omega

theorem next_boundary_product_ge_three (p t b : Nat)
    (hp : 3 ≤ p) (ht : p ≤ t) (hb : 2 ≤ b) (hbp : b ≤ p + 1) :
    (p + 1) * t < b * (p * t - b + 1) := by
  have hpoly := next_boundary_polynomial_ge_three p t b hp ht hb hbp
  have hthree : 3 * t ≤ p * t := Nat.mul_le_mul_right t hp
  have hbpt : b ≤ p * t := by omega
  have hsum : (p * t - b + 1) + b = p * t + 1 := by omega
  have heq : b * (p * t - b + 1) + b * b = b * (p * t + 1) := by
    calc
      b * (p * t - b + 1) + b * b = b * ((p * t - b + 1) + b) :=
        (Nat.mul_add b (p * t - b + 1) b).symm
      _ = b * (p * t + 1) := congrArg (fun n : Nat => b * n) hsum
  omega

theorem next_boundary_product_two (t b : Nat)
    (ht : 3 ≤ t) (hb : 2 ≤ b) (hbp : b ≤ 3) :
    3 * t < b * (2 * t - b + 1) := by
  have hpoly := next_boundary_polynomial_two t b ht hb hbp
  have hsum : (2 * t - b + 1) + b = 2 * t + 1 := by omega
  have heq : b * (2 * t - b + 1) + b * b = b * (2 * t + 1) := by
    calc
      b * (2 * t - b + 1) + b * b = b * ((2 * t - b + 1) + b) :=
        (Nat.mul_add b (2 * t - b + 1) b).symm
      _ = b * (2 * t + 1) := congrArg (fun n : Nat => b * n) hsum
  omega

theorem next_atom_profile_forces_one (p t a b r : Nat)
    (hp : 2 ≤ p) (ht : p ≤ t) (hexception : p ≠ 2 ∨ 3 ≤ t)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hbp : b ≤ p + 1)
    (hab : a * b = (p + 1) * t) (hdegree : r + b = p * t)
    (hr : r ≤ a - 1) :
    b = 1 := by
  by_cases h : b = 1
  · exact h
  · have hb₂ : 2 ≤ b := by omega
    have hpoly : (p + 1) * t + b * b < b * (p * t + 1) := by
      by_cases hp₂ : p = 2
      · subst p
        have ht₃ : 3 ≤ t := by omega
        exact next_boundary_polynomial_two t b ht₃ hb₂ hbp
      · have hp₃ : 3 ≤ p := by omega
        exact next_boundary_polynomial_ge_three p t b hp₃ ht hb₂ hbp
    have hr₁ : r + 1 ≤ a := by omega
    have hmul := Nat.mul_le_mul_right b hr₁
    have hsum : (r + 1) + b = p * t + 1 := by omega
    have heq : (r + 1) * b + b * b = b * (p * t + 1) := by
      calc
        (r + 1) * b + b * b = b * (r + 1) + b * b := by
          rw [Nat.mul_comm (r + 1) b]
        _ = b * ((r + 1) + b) := (Nat.mul_add b (r + 1) b).symm
        _ = b * (p * t + 1) := congrArg (fun n : Nat => b * n) hsum
    omega

/-! ## Part II: the degree-four nine-vertex example -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-- Vertices 0,...,5 are u_(copy,index), encoded by 3*copy+index.
Vertices 6,...,8 are the three independent hubs. -/
def adjB (u v : Nat) : Bool :=
  if u < 6 then
    if v < 6 then decide (u / 3 = v / 3 ∧ u ≠ v)
    else decide (v < 9 ∧ u % 3 ≠ v - 6)
  else
    if v < 6 then decide (u < 9 ∧ v % 3 ≠ u - 6)
    else false

def neighborMask : Nat → Nat
  | 0 => 390
  | 1 => 325
  | 2 => 195
  | 3 => 432
  | 4 => 360
  | 5 => 216
  | 6 => 54
  | 7 => 45
  | 8 => 27
  | _ => 0

def count9 (predicate : Nat → Bool) : Nat :=
  (List.range 9).foldl (fun n v => if predicate v then n + 1 else n) 0

def degree (v : Nat) : Nat := count9 (adjB v)

def deletedCount (mask : Nat) : Nat := count9 (mask.testBit ·)

def survivorMask (mask : Nat) : Nat := 511 ^^^ mask

def firstSurvivor (mask : Nat) : Nat :=
  ((List.range 9).find? (fun v => !(mask.testBit v))).getD 0

/-- Add the neighbors of all vertices represented in the bit mask. -/
def grow (reached : Nat) : Nat :=
  (List.range 9).foldl
    (fun acc v => if reached.testBit v then acc ||| neighborMask v else acc)
    reached

/-- Four rounds are enough for every deletion of at most two vertices.
The deleted vertices are removed at initialization and after every round. -/
def reach (deleted : Nat) : Nat → Nat
  | 0 => (1 <<< firstSurvivor deleted) &&& survivorMask deleted
  | n + 1 => grow (reach deleted n) &&& survivorMask deleted

def connectedAfter (deleted : Nat) : Bool :=
  reach deleted 4 == survivorMask deleted

def triangleCount (v : Nat) : Nat :=
  (List.range 9).foldl (fun total x => total + count9
    (fun y => decide (x < y) && adjB v x && adjB x y && adjB y v)) 0

def commonNeighbors (u v : Nat) : Nat :=
  count9 (fun w => adjB u w && adjB v w)

/-- The six permutations of the three coordinate labels. -/
def perm3 (s i : Nat) : Nat :=
  (([[0, 1, 2], [0, 2, 1], [1, 0, 2],
      [1, 2, 0], [2, 0, 1], [2, 1, 0]] : List (List Nat)).getD s []).getD i 0

/-- g=2*s+f combines permutation s with the optional copy interchange f. -/
def image (g v : Nat) : Nat :=
  if v < 6 then
    3 * ((v / 3 + g % 2) % 2) + perm3 (g / 2) (v % 3)
  else
    6 + perm3 (g / 2) (v - 6)

def inverseAction (g : Nat) : Nat :=
  let s := g / 2
  2 * (if s = 3 then 4 else if s = 4 then 3 else s) + g % 2

def internalEdge (u v : Nat) : Bool :=
  adjB u v && decide (u < 6 ∧ v < 6)

def crossEdge (u v : Nat) : Bool :=
  adjB u v && decide ((u < 6 ∧ 6 ≤ v) ∨ (v < 6 ∧ 6 ≤ u))

def mapsEdge (g u v x y : Nat) : Bool :=
  decide ((image g u = x ∧ image g v = y) ∨
    (image g u = y ∧ image g v = x))

theorem adjacency_is_simple_undirected :
    (∀ v : Fin 9, adjB v.val v.val = false) ∧
    (∀ u v : Fin 9, adjB u.val v.val = adjB v.val u.val) := by
  decide

theorem neighbor_mask_fidelity :
    ∀ u v : Fin 9, (neighborMask u.val).testBit v.val = adjB u.val v.val := by
  decide

theorem regular_degree_four : ∀ v : Fin 9, degree v.val = 4 := by
  decide

theorem deletion_at_most_two_connected :
    ∀ mask : Fin 512, deletedCount mask.val ≤ 2 → connectedAfter mask.val = true := by
  decide

theorem three_hubs_disconnect :
    deletedCount 448 = 3 ∧ survivorMask 448 = 63 ∧
    reach 448 4 = 7 ∧ connectedAfter 448 = false := by
  decide

theorem triangle_counts_separate_vertex_types :
    ∀ v : Fin 9, triangleCount v.val = (if v.val < 6 then 3 else 2) := by
  decide

theorem common_neighbor_counts_separate_edge_types :
    ∀ u v : Fin 9, adjB u.val v.val = true →
      commonNeighbors u.val v.val = (if u.val < 6 ∧ v.val < 6 then 2 else 1) := by
  decide

theorem actions_bounded :
    (∀ g : Fin 12, inverseAction g.val < 12) ∧
    (∀ (g : Fin 12) (v : Fin 9), image g.val v.val < 9) := by
  decide

theorem actions_are_bijections :
    ∀ (g : Fin 12) (v : Fin 9),
      image (inverseAction g.val) (image g.val v.val) = v.val ∧
      image g.val (image (inverseAction g.val) v.val) = v.val := by
  decide

theorem actions_preserve_adjacency :
    ∀ (g : Fin 12) (u v : Fin 9),
      adjB (image g.val u.val) (image g.val v.val) = adjB u.val v.val := by
  decide

theorem actions_preserve_vertex_types :
    ∀ (g : Fin 12) (v : Fin 9), (image g.val v.val < 6 ↔ v.val < 6) := by
  decide

theorem internal_vertices_transitive :
    ∀ u v : Fin 9, u.val < 6 → v.val < 6 →
      ∃ g : Fin 12, image g.val u.val = v.val := by
  decide

theorem hubs_transitive :
    ∀ u v : Fin 9, 6 ≤ u.val → 6 ≤ v.val →
      ∃ g : Fin 12, image g.val u.val = v.val := by
  decide

theorem internal_edges_transitive :
    ∀ u v x y : Fin 9, internalEdge u.val v.val = true →
      internalEdge x.val y.val = true →
      ∃ g : Fin 12, mapsEdge g.val u.val v.val x.val y.val = true := by
  decide

theorem cross_edges_transitive :
    ∀ u v x y : Fin 9, crossEdge u.val v.val = true →
      crossEdge x.val y.val = true →
      ∃ g : Fin 12, mapsEdge g.val u.val v.val x.val y.val = true := by
  decide

theorem two_edge_classes_exhaust :
    ∀ u v : Fin 9, adjB u.val v.val = true ↔
      internalEdge u.val v.val = true ∨ crossEdge u.val v.val = true := by
  decide

/-- A single named conclusion collecting the exact finite obligations.
Its reachability clause retains the explicitly documented Boolean scope. -/
theorem degree_four_witness_certificate :
    ((∀ v : Fin 9, adjB v.val v.val = false) ∧
      (∀ u v : Fin 9, adjB u.val v.val = adjB v.val u.val)) ∧
    (∀ u v : Fin 9, (neighborMask u.val).testBit v.val = adjB u.val v.val) ∧
    (∀ v : Fin 9, degree v.val = 4) ∧
    (∀ mask : Fin 512, deletedCount mask.val ≤ 2 → connectedAfter mask.val = true) ∧
    (deletedCount 448 = 3 ∧ survivorMask 448 = 63 ∧
      reach 448 4 = 7 ∧ connectedAfter 448 = false) ∧
    (∀ v : Fin 9, triangleCount v.val = (if v.val < 6 then 3 else 2)) ∧
    (∀ u v : Fin 9, adjB u.val v.val = true →
      commonNeighbors u.val v.val = (if u.val < 6 ∧ v.val < 6 then 2 else 1)) ∧
    ((∀ g : Fin 12, inverseAction g.val < 12) ∧
      (∀ (g : Fin 12) (v : Fin 9), image g.val v.val < 9)) ∧
    (∀ (g : Fin 12) (v : Fin 9),
      image (inverseAction g.val) (image g.val v.val) = v.val ∧
      image g.val (image (inverseAction g.val) v.val) = v.val) ∧
    (∀ (g : Fin 12) (u v : Fin 9),
      adjB (image g.val u.val) (image g.val v.val) = adjB u.val v.val) ∧
    (∀ (g : Fin 12) (v : Fin 9), (image g.val v.val < 6 ↔ v.val < 6)) ∧
    (∀ u v : Fin 9, u.val < 6 → v.val < 6 →
      ∃ g : Fin 12, image g.val u.val = v.val) ∧
    (∀ u v : Fin 9, 6 ≤ u.val → 6 ≤ v.val →
      ∃ g : Fin 12, image g.val u.val = v.val) ∧
    (∀ u v x y : Fin 9, internalEdge u.val v.val = true →
      internalEdge x.val y.val = true →
      ∃ g : Fin 12, mapsEdge g.val u.val v.val x.val y.val = true) ∧
    (∀ u v x y : Fin 9, crossEdge u.val v.val = true →
      crossEdge x.val y.val = true →
      ∃ g : Fin 12, mapsEdge g.val u.val v.val x.val y.val = true) ∧
    (∀ u v : Fin 9, adjB u.val v.val = true ↔
      internalEdge u.val v.val = true ∨ crossEdge u.val v.val = true) := by
  exact ⟨adjacency_is_simple_undirected, neighbor_mask_fidelity,
    regular_degree_four, deletion_at_most_two_connected,
    three_hubs_disconnect, triangle_counts_separate_vertex_types,
    common_neighbor_counts_separate_edge_types, actions_bounded,
    actions_are_bijections, actions_preserve_adjacency,
    actions_preserve_vertex_types, internal_vertices_transitive,
    hubs_transitive, internal_edges_transitive, cross_edges_transitive,
    two_edge_classes_exhaust⟩

#print axioms next_boundary_polynomial_ge_three
#print axioms next_boundary_polynomial_two
#print axioms next_boundary_product_ge_three
#print axioms next_boundary_product_two
#print axioms next_atom_profile_forces_one
#print axioms neighbor_mask_fidelity
#print axioms regular_degree_four
#print axioms deletion_at_most_two_connected
#print axioms three_hubs_disconnect
#print axioms triangle_counts_separate_vertex_types
#print axioms common_neighbor_counts_separate_edge_types
#print axioms actions_are_bijections
#print axioms actions_preserve_adjacency
#print axioms internal_edges_transitive
#print axioms cross_edges_transitive
#print axioms degree_four_witness_certificate

end ShapeLSharp61
