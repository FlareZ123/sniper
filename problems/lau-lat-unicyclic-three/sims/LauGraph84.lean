import LauUnicyclic47

namespace LauGraph84
open LauUnicyclic47

abbrev Vertex := Fin 12
abbrev Edge := Fin 12
abbrev LabelIndex := Fin 24

-- A literal simple graph: triangle 0,1,2 and three leaves at each hub.
def ends (e : Edge) : Vertex × Vertex :=
  #[(0,1),(1,2),(2,0),(0,3),(0,4),(0,5),(1,6),(1,7),(1,8),(2,9),(2,10),(2,11)][e.val]!

def Adj (u v : Vertex) : Prop := ∃ e : Edge,
  ((ends e).1 = u ∧ (ends e).2 = v) ∨ ((ends e).1 = v ∧ (ends e).2 = u)

instance (u v : Vertex) : Decidable (Adj u v) := by unfold Adj; infer_instance

def vi (v : Vertex) : LabelIndex := if v.val < 3 then ⟨v.val, by omega⟩ else ⟨v.val+12, by omega⟩
def ei (e : Edge) : LabelIndex := ⟨e.val+3, by omega⟩

-- All vertex/edge indices are distinct and jointly exhaust the 24 objects.
theorem index_partition :
  (∀ u v : Vertex, vi u = vi v → u = v) ∧
  (∀ e g : Edge, ei e = ei g → e = g) ∧
  (∀ v : Vertex, ∀ e : Edge, vi v ≠ ei e) ∧
  (∀ i : LabelIndex, (∃ v : Vertex, vi v = i) ∨ ∃ e : Edge, ei e = i) := by decide

theorem simple_edges :
  (∀ e : Edge, (ends e).1 ≠ (ends e).2) ∧
  (∀ e g : Edge, ((ends e = ends g) ∨ ((ends e).1 = (ends g).2 ∧ (ends e).2 = (ends g).1)) → e = g) := by decide

theorem connected_to_zero : ∀ v : Vertex, v = 0 ∨ Adj v 0 ∨ ∃ u : Vertex, Adj v u ∧ Adj u 0 := by decide

theorem core_triangle : Adj 0 1 ∧ Adj 1 2 ∧ Adj 2 0 := by decide

theorem leaves_degree_one : ∀ v : Vertex, 3 ≤ v.val →
  ∃ u : Vertex, Adj v u ∧ (∀ w : Vertex, Adj v w → w = u) := by decide

def ordinaryColor (v : Vertex) : Fin 3 :=
  if v.val = 0 then 0 else if v.val = 1 then 1 else if v.val = 2 then 2
  else if v.val ≤ 5 then 1 else 0

theorem ordinary_tripartite : ∀ u v : Vertex, Adj u v → ordinaryColor u ≠ ordinaryColor v := by decide

-- The exact vertex weight, calculated from the endpoint table, not a separately
-- stipulated table of weights.
def incidence (v : Vertex) : List LabelIndex := vi v ::
  ((List.finRange 12).filter (fun e => (ends e).1 == v || (ends e).2 == v)).map ei

def weight (f : LabelIndex → Nat) (v : Vertex) : Nat := ((incidence v).map f).sum

def TotalLabeling (f : LabelIndex → Nat) : Prop :=
  (∀ i j, f i = f j → i = j) ∧ (∀ i, 1 ≤ f i ∧ f i ≤ 24) ∧
  (∀ j : LabelIndex, ∃ i : LabelIndex, f i = j.val + 1)

def Proper (f : LabelIndex → Nat) : Prop := ∀ u v : Vertex, Adj u v → weight f u ≠ weight f v

def AtMostThree (f : LabelIndex → Nat) : Prop := ∃ x y z : Nat,
  ∀ v : Vertex, weight f v = x ∨ weight f v = y ∨ weight f v = z

theorem w0 (f : LabelIndex → Nat) : weight f 0 = A f := by
  have h : incidence 0 = [0,3,5,6,7,8] := by decide
  rw [weight, h]; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; unfold A; omega

theorem w1 (f : LabelIndex → Nat) : weight f 1 = B f := by
  have h : incidence 1 = [1,3,4,9,10,11] := by decide
  rw [weight, h]; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; unfold B; omega

theorem w2 (f : LabelIndex → Nat) : weight f 2 = C f := by
  have h : incidence 2 = [2,4,5,12,13,14] := by decide
  rw [weight, h]; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; unfold C; omega

-- All nine leaf incidences and adjacent hubs are independently determined from
-- the graph endpoints.  These checks ensure that A47's lower-bound theorem
-- applies to every labeling in the literal source model.
theorem leaf_incidence : ∀ j : Fin 9,
  incidence ⟨3+j.val, by omega⟩ = [⟨15+j.val, by omega⟩,⟨6+j.val, by omega⟩] := by decide

theorem leaf_hub (j : Fin 3) :
  Adj ⟨3+j.val, by omega⟩ 0 ∧ Adj ⟨6+j.val, by omega⟩ 1 ∧ Adj ⟨9+j.val, by omega⟩ 2 := by
  exact (by decide : ∀ j : Fin 3, Adj ⟨3+j.val, by omega⟩ 0 ∧ Adj ⟨6+j.val, by omega⟩ 1 ∧ Adj ⟨9+j.val, by omega⟩ 2) j

theorem leaf_weight (f : LabelIndex → Nat) (j : Fin 9) :
  weight f ⟨3+j.val, by omega⟩ = f ⟨6+j.val, by omega⟩ + f ⟨15+j.val, by omega⟩ := by
  rw [weight, leaf_incidence j]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  omega

theorem triple_exhaustion {a b c x y z w : Nat}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : a = x ∨ a = y ∨ a = z) (hb : b = x ∨ b = y ∨ b = z)
    (hc : c = x ∨ c = y ∨ c = z) (hw : w = x ∨ w = y ∨ w = z) :
    w = a ∨ w = b ∨ w = c := by omega

theorem actual_leaf_condition (f : LabelIndex → Nat) (hp : Proper f) (ht : AtMostThree f) : LeafCondition f := by
  obtain ⟨x,y,z,h⟩ := ht
  have hab := hp 0 1 core_triangle.1
  have hbc := hp 1 2 core_triangle.2.1
  have hca := hp 2 0 core_triangle.2.2
  have hall (v : Vertex) : weight f v = A f ∨ weight f v = B f ∨ weight f v = C f := by
    have hv := triple_exhaustion hab (Ne.symm hca) hbc (h 0) (h 1) (h 2) (h v)
    simpa only [w0,w1,w2] using hv
  constructor
  · intro j
    let v : Vertex := ⟨3+j.val, by omega⟩
    have hne := hp v 0 (leaf_hub j).1
    have hmem := hall v
    have he : weight f v = f ⟨6+j.val, by omega⟩ + f ⟨15+j.val, by omega⟩ :=
      leaf_weight f ⟨j.val, by omega⟩
    rw [w0] at hne
    rw [he] at hne hmem
    omega
  constructor
  · intro j
    let v : Vertex := ⟨6+j.val, by omega⟩
    have hne := hp v 1 (leaf_hub j).2.1
    have hmem := hall v
    have he : weight f v = f ⟨9+j.val, by omega⟩ + f ⟨18+j.val, by omega⟩ := by
      simpa only [v, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using leaf_weight f ⟨3+j.val, by omega⟩
    rw [w1] at hne
    rw [he] at hne hmem
    omega
  · intro j
    let v : Vertex := ⟨9+j.val, by omega⟩
    have hne := hp v 2 (leaf_hub j).2.2
    have hmem := hall v
    have he : weight f v = f ⟨12+j.val, by omega⟩ + f ⟨21+j.val, by omega⟩ := by
      simpa only [v, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using leaf_weight f ⟨6+j.val, by omega⟩
    rw [w2] at hne
    rw [he] at hne hmem
    omega

theorem no_actual_three (f : LabelIndex → Nat) (hf : TotalLabeling f) (hp : Proper f) : ¬ AtMostThree f := by
  intro ht
  exact no_three_weights f hf.1 (fun i => (hf.2.1 i).1) (fun i => (hf.2.1 i).2) (actual_leaf_condition f hp ht)

def witness (i : LabelIndex) : Nat :=
  #[10,11,12,13,14,15,1,2,3,4,5,6,7,8,9,24,23,22,21,20,19,18,17,16][i.val]!

theorem witness_labeling : TotalLabeling witness := by unfold TotalLabeling; decide
theorem witness_proper : Proper witness := by unfold Proper; decide
theorem witness_four :
  (∀ v : Vertex, weight witness v = 25 ∨ weight witness v = 44 ∨ weight witness v = 53 ∨ weight witness v = 65) ∧
  weight witness 3 = 25 ∧ weight witness 0 = 44 ∧ weight witness 1 = 53 ∧ weight witness 2 = 65 := by decide

-- Exact source-model negation of the claimed three-weight labeling, together
-- with an explicit four-weight total labeling on the same graph.
theorem exact_counterexample :
    (¬ ∃ f : LabelIndex → Nat, TotalLabeling f ∧ Proper f ∧ AtMostThree f) ∧
    (TotalLabeling witness ∧ Proper witness ∧
      ∀ v : Vertex, weight witness v = 25 ∨ weight witness v = 44 ∨ weight witness v = 53 ∨ weight witness v = 65) := by
  exact ⟨fun ⟨f,hf,hp,ht⟩ => no_actual_three f hf hp ht,
    witness_labeling, witness_proper, witness_four.1⟩

#print axioms index_partition
#print axioms simple_edges
#print axioms connected_to_zero
#print axioms core_triangle
#print axioms leaves_degree_one
#print axioms ordinary_tripartite
#print axioms leaf_incidence
#print axioms actual_leaf_condition
#print axioms no_actual_three
#print axioms witness_labeling
#print axioms witness_proper
#print axioms witness_four
#print axioms exact_counterexample

end LauGraph84
