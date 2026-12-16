import MedicoMinimum62

namespace ClauseFilters62
open MedicoMinimum62 (MetricCertificate Walk exact_shortest)

def Median {n : Nat} (d : Fin n → Fin n → Nat) (r a b m : Fin n) : Prop :=
  d r m + d m a = d r a ∧ d r m + d m b = d r b ∧ d a m + d m b = d a b

def Root {n : Nat} (d : Fin n → Fin n → Nat) (r : Fin n) : Prop :=
  ∀ a b : Fin n, ∃ m : Fin n, Median d r a b m ∧ ∀ z : Fin n, Median d r a b z → z = m

def Gate {n : Nat} (d : Fin n → Fin n → Nat) (S : List Nat) (x g : Fin n) : Prop :=
  g.val ∈ S ∧ ∀ y : Fin n, y.val ∈ S → d x y = d x g + d g y

def hdist4 (a b : Nat) : Nat := ((List.range 4).filter (fun i => a.testBit i != b.testBit i)).length

namespace ordinary

def face : List Nat := [0, 1, 2, 3]
def roots : List Nat := [0, 1, 2]
def edges : List (Nat × Nat) := [(0,1), (0,2), (0,4), (1,3), (1,5), (1,8), (1,9), (2,3), (2,6), (4,5), (4,6), (5,7), (7,8), (7,9)]
def adj (x y : Fin 10) : Prop := edges.any (fun e => (e.1 == x.val && e.2 == y.val) || (e.1 == y.val && e.2 == x.val)) = true
def table : Array Nat := #[0, 1, 1, 2, 1, 2, 2, 3, 2, 2, 1, 0, 2, 1, 2, 1, 3, 2, 1, 1, 1, 2, 0, 1, 2, 3, 1, 4, 3, 3, 2, 1, 1, 0, 3, 2, 2, 3, 2, 2, 1, 2, 2, 3, 0, 1, 1, 2, 3, 3, 2, 1, 3, 2, 1, 0, 2, 1, 2, 2, 2, 3, 1, 2, 1, 2, 0, 3, 4, 4, 3, 2, 4, 3, 2, 1, 3, 0, 1, 1, 2, 1, 3, 2, 3, 2, 4, 1, 0, 2, 2, 1, 3, 2, 3, 2, 4, 1, 2, 0]
def d (x y : Fin 10) : Nat := table[10*x.val+y.val]!

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem zero : ∀ x y, d x y = 0 ↔ x = y := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem triangle : ∀ x y z, d x z ≤ d x y + d y z := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem edge : ∀ x y, adj x y ↔ d x y = 1 := by
  unfold adj
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem step : ∀ x y, x ≠ y → ∃ z, adj x z ∧ d z y + 1 = d x y := by
  unfold adj
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem symmetry : ∀ x y, d x y = d y x := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem root_exact : ∀ r, Root d r ↔ r.val ∈ roots := by
  unfold Root Median
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem face_gated : ∀ x, ∃ g, Gate d face x g := by
  unfold Gate
  decide

theorem shortest (x y : Fin 10) : Walk adj x y (d x y) ∧ ∀ k, Walk adj x y k → d x y ≤ k :=
  exact_shortest ⟨zero, triangle, edge, step⟩ x y

end ordinary

namespace partialSquare

def face : List Nat := [0, 2, 7, 8]
def roots : List Nat := [0, 2, 8]
def labels : Array Nat := #[0, 1, 2, 3, 4, 5, 6, 8, 10, 11, 14]
def adj (x y : Fin 11) : Prop := hdist4 labels[x.val]! labels[y.val]! = 1
def table : Array Nat := #[0, 1, 1, 2, 1, 2, 2, 1, 2, 3, 3, 1, 0, 2, 1, 2, 1, 3, 2, 3, 2, 4, 1, 2, 0, 1, 2, 3, 1, 2, 1, 2, 2, 2, 1, 1, 0, 3, 2, 2, 3, 2, 1, 3, 1, 2, 2, 3, 0, 1, 1, 2, 3, 4, 2, 2, 1, 3, 2, 1, 0, 2, 3, 4, 3, 3, 2, 3, 1, 2, 1, 2, 0, 3, 2, 3, 1, 1, 2, 2, 3, 2, 3, 3, 0, 1, 2, 2, 2, 3, 1, 2, 3, 4, 2, 1, 0, 1, 1, 3, 2, 2, 1, 4, 3, 3, 2, 1, 0, 2, 3, 4, 2, 3, 2, 3, 1, 2, 1, 2, 0]
def d (x y : Fin 11) : Nat := table[11*x.val+y.val]!

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem zero : ∀ x y, d x y = 0 ↔ x = y := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem triangle : ∀ x y z, d x z ≤ d x y + d y z := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem edge : ∀ x y, adj x y ↔ d x y = 1 := by
  unfold adj
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem step : ∀ x y, x ≠ y → ∃ z, adj x z ∧ d z y + 1 = d x y := by
  unfold adj
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem symmetry : ∀ x y, d x y = d y x := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem root_exact : ∀ r, Root d r ↔ r.val ∈ roots := by
  unfold Root Median
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem face_gated : ∀ x, ∃ g, Gate d face x g := by
  unfold Gate
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem hamming_exact : ∀ x y, d x y = hdist4 labels[x.val]! labels[y.val]! := by decide

theorem shortest (x y : Fin 11) : Walk adj x y (d x y) ∧ ∀ k, Walk adj x y k → d x y ≤ k :=
  exact_shortest ⟨zero, triangle, edge, step⟩ x y

end partialSquare

namespace partialEdge

def face : List Nat := [0, 1]
def roots : List Nat := [1, 2]
def labels : Array Nat := #[0, 1, 2, 3, 4, 5, 6, 9, 10, 11]
def adj (x y : Fin 10) : Prop := hdist4 labels[x.val]! labels[y.val]! = 1
def table : Array Nat := #[0, 1, 1, 2, 1, 2, 2, 2, 2, 3, 1, 0, 2, 1, 2, 1, 3, 1, 3, 2, 1, 2, 0, 1, 2, 3, 1, 3, 1, 2, 2, 1, 1, 0, 3, 2, 2, 2, 2, 1, 1, 2, 2, 3, 0, 1, 1, 3, 3, 4, 2, 1, 3, 2, 1, 0, 2, 2, 4, 3, 2, 3, 1, 2, 1, 2, 0, 4, 2, 3, 2, 1, 3, 2, 3, 2, 4, 0, 2, 1, 2, 3, 1, 2, 3, 4, 2, 2, 0, 1, 3, 2, 2, 1, 4, 3, 3, 1, 1, 0]
def d (x y : Fin 10) : Nat := table[10*x.val+y.val]!

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem zero : ∀ x y, d x y = 0 ↔ x = y := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem triangle : ∀ x y z, d x z ≤ d x y + d y z := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem edge : ∀ x y, adj x y ↔ d x y = 1 := by
  unfold adj
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem step : ∀ x y, x ≠ y → ∃ z, adj x z ∧ d z y + 1 = d x y := by
  unfold adj
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem symmetry : ∀ x y, d x y = d y x := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem root_exact : ∀ r, Root d r ↔ r.val ∈ roots := by
  unfold Root Median
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem face_gated : ∀ x, ∃ g, Gate d face x g := by
  unfold Gate
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem hamming_exact : ∀ x y, d x y = hdist4 labels[x.val]! labels[y.val]! := by decide

theorem shortest (x y : Fin 10) : Walk adj x y (d x y) ∧ ∀ k, Walk adj x y k → d x y ≤ k :=
  exact_shortest ⟨zero, triangle, edge, step⟩ x y

-- The accepted endpoint 1 is medico; the rejected endpoint 0 is not.
-- The only other medico, 2, gates to 0.
theorem edge_filter : Root d 1 ∧ ¬ Root d 0 ∧ Root d 2 ∧ Gate d face 1 1 ∧ Gate d face 2 0 := by
  have h1 := (root_exact 1).2 (by decide)
  have h2 := (root_exact 2).2 (by decide)
  have h0 : ¬ Root d 0 := fun h => (by decide : ¬ (0 : Nat) ∈ roots) ((root_exact 0).1 h)
  refine ⟨h1,h0,h2,?_,?_⟩ <;> unfold Gate <;> decide

end partialEdge

#print axioms ordinary.zero
#print axioms ordinary.triangle
#print axioms ordinary.edge
#print axioms ordinary.step
#print axioms ordinary.symmetry
#print axioms ordinary.root_exact
#print axioms ordinary.face_gated
#print axioms ordinary.shortest
#print axioms partialSquare.zero
#print axioms partialSquare.triangle
#print axioms partialSquare.edge
#print axioms partialSquare.step
#print axioms partialSquare.symmetry
#print axioms partialSquare.root_exact
#print axioms partialSquare.face_gated
#print axioms partialSquare.hamming_exact
#print axioms partialSquare.shortest
#print axioms partialEdge.zero
#print axioms partialEdge.triangle
#print axioms partialEdge.edge
#print axioms partialEdge.step
#print axioms partialEdge.symmetry
#print axioms partialEdge.root_exact
#print axioms partialEdge.face_gated
#print axioms partialEdge.hamming_exact
#print axioms partialEdge.shortest
#print axioms partialEdge.edge_filter
end ClauseFilters62
