import GraphModel73
import Bound

namespace SpiderGraph73
open SpiderTen35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Separate constructors keep actual edge and vertex objects disjoint. -/
inductive Object where
  | hub
  | edge (i j : Nat)
  | vertex (i j : Nat)
  deriving DecidableEq, Repr

def ValidObject (k : Nat) : Object → Prop
  | .hub => True
  | .edge i j => i < k ∧ j < 10
  | .vertex i j => i < k ∧ j < 10

def rowObjects (i : Nat) : List Object :=
  (List.range 10).map (.edge i) ++ (List.range 10).map (.vertex i)

def objects (k : Nat) : List Object := .hub :: (List.range k).flatMap rowObjects

def objectLabel (h : Nat) (rs : List (List Nat)) : Object → Nat
  | .hub => h
  | .edge i j => edge (rs.getD i []) j
  | .vertex i j => vertex (rs.getD i []) j

def objectLeg : Object → Option Nat
  | .hub => none
  | .edge i _ => some i
  | .vertex i _ => some i

theorem mem_row_object_leg {i : Nat} {x : Object} (hx : x ∈ rowObjects i) :
    objectLeg x = some i := by
  rcases List.mem_append.mp hx with hx | hx
  · obtain ⟨j, _, rfl⟩ := List.mem_map.mp hx
    rfl
  · obtain ⟨j, _, rfl⟩ := List.mem_map.mp hx
    rfl

theorem row_objects_nodup (i : Nat) : (rowObjects i).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨?_, ?_, ?_⟩
  · apply List.pairwise_map.mpr
    exact List.nodup_range.imp (by intro a b hne he; injection he with _ heq; exact hne heq)
  · apply List.pairwise_map.mpr
    exact List.nodup_range.imp (by intro a b hne he; injection he with _ heq; exact hne heq)
  · intro a ha b hb he
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp ha
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hb
    cases he

theorem objects_nodup (k : Nat) : (objects k).Nodup := by
  apply List.nodup_cons.mpr
  constructor
  · intro hm
    obtain ⟨i, _, hi⟩ := List.mem_flatMap.mp hm
    have hbad := mem_row_object_leg hi
    cases hbad
  · apply List.pairwise_flatMap.mpr
    refine ⟨fun i _ => row_objects_nodup i, ?_⟩
    apply List.nodup_range.imp
    intro i j hne x hx y hy he
    have hix := mem_row_object_leg hx
    have hjy := mem_row_object_leg hy
    have hsome : some i = some j := hix.symm.trans ((congrArg objectLeg he).trans hjy)
    exact hne (Option.some.inj hsome)

theorem mem_objects_iff_valid (k : Nat) (x : Object) :
    x ∈ objects k ↔ ValidObject k x := by
  cases x <;> simp [objects, rowObjects, ValidObject, List.mem_flatMap]

theorem objects_length (k : Nat) : (objects k).length = 20*k+1 := by
  have hc : ∀ xs : List Nat, (xs.map (fun _ => 20)).sum = xs.length * 20 := by
    intro xs
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]
  simp [objects, rowObjects, List.length_flatMap, hc, Nat.mul_comm]

theorem rows_of_indices (rs : List (List Nat)) :
    (List.range rs.length).map (fun i => rs.getD i []) = rs := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  simp only [List.getElem_map, List.getElem_range]
  simp [List.getD, List.getElem?_eq_getElem hj]

theorem row_labels_enumerated (r : List Nat) (hr : r.length = 20) :
    (List.range 10).map (edge r) ++ (List.range 10).map (vertex r) = r := by
  obtain ⟨a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,rfl⟩ :=
    row_shape r hr
  rfl

theorem row_object_labels (h : Nat) (rs : List (List Nat)) (i : Nat)
    (hr : (rs.getD i []).length = 20) :
    (rowObjects i).map (objectLabel h rs) = rs.getD i [] := by
  simp only [rowObjects, List.map_append, List.map_map]
  exact row_labels_enumerated _ hr

/-- The literal flat permutation is exactly the label list on all actual
graph objects, each enumerated once by `objects_nodup` and no object omitted
by `mem_objects_iff_valid`. -/
theorem object_labels_eq_flat {k h : Nat} {rs : List (List Nat)}
    (hl : rs.length = k) (hshape : ∀ r ∈ rs, r.length = 20) :
    (objects k).map (objectLabel h rs) = flatLabels h rs := by
  have hm : (List.range k).map (fun i => (rowObjects i).map (objectLabel h rs)) = rs := by
    calc
      _ = (List.range k).map (fun i => rs.getD i []) := by
        apply List.map_congr_left
        intro i hi
        apply row_object_labels
        apply hshape
        exact row_getD_mem (by have := List.mem_range.mp hi; omega)
      _ = rs := by rw [← hl]; exact rows_of_indices rs
  have hf := congrArg List.flatten hm
  have hc := congrArg (List.cons h) hf
  simpa only [objects, List.map_cons, List.map_flatMap, objectLabel, flatLabels,
    List.flatten_eq_flatMap, List.flatMap_map, id_eq] using hc

def SourceTotalLabeling (k h : Nat) (rs : List (List Nat)) : Prop :=
  rs.length = k ∧ (∀ r ∈ rs, r.length = 20) ∧ (objects k).Nodup ∧
  ((objects k).map (objectLabel h rs)).Perm (targetLabels k)

theorem total_labeling_iff_actual_object_bijection (k h : Nat) (rs : List (List Nat)) :
    TotalLabeling k h rs ↔ SourceTotalLabeling k h rs := by
  constructor
  · rintro ⟨hl, hs, hp⟩
    refine ⟨hl, hs, objects_nodup k, ?_⟩
    rw [object_labels_eq_flat hl hs]
    exact hp
  · rintro ⟨hl, hs, _, hp⟩
    refine ⟨hl, hs, ?_⟩
    rw [object_labels_eq_flat hl hs] at hp
    exact hp

/-- Edge `(i,j)` joins depth `j` to depth `j+1`; depth zero is the hub. -/
def endpoints (i j : Nat) : Vertex × Vertex :=
  if j = 0 then (.hub, .leg i 0) else (.leg i (j-1), .leg i j)

theorem endpoints_are_adjacent {k i j : Nat} (hi : i < k) (hj : j < 10) :
    Adjacent k (endpoints i j).1 (endpoints i j).2 := by
  cases j with
  | zero => exact Adjacent.root hi
  | succ j =>
    simpa [endpoints] using (Adjacent.next hi (by omega : j+1 < 10))

def vertexObject : Vertex → Object
  | .hub => .hub
  | .leg i j => .vertex i j

def incidentEdges (k : Nat) : Vertex → List Object
  | .hub => (List.range k).map (fun i => .edge i 0)
  | .leg i j => .edge i j :: (if j+1 < 10 then [.edge i (j+1)] else [])

/-- The graph weight definition equals own-label plus the actual edge list.
In particular there is no outgoing edge after depth ten. -/
theorem weight_eq_own_plus_incident {k h : Nat} {rs : List (List Nat)}
    (hl : rs.length = k) (v : Vertex) :
    weight h rs v = objectLabel h rs (vertexObject v) +
      ((incidentEdges k v).map (objectLabel h rs)).sum := by
  cases v with
  | hub =>
    have hm : (List.range k).map (fun i => edge (rs.getD i []) 0) =
        rs.map (fun r => edge r 0) := by
      have hr := congrArg (List.map (fun r => edge r 0)) (rows_of_indices rs)
      simpa only [List.map_map, Function.comp_def, hl] using hr
    simp only [weight, hubWeight, vertexObject, incidentEdges, List.map_map,
      Function.comp_def, objectLabel, hm]
  | leg i j =>
    simp only [weight, vertexObject, incidentEdges, objectLabel, List.map_cons, List.sum_cons, wt]
    by_cases hj : j+1 < 10
    · simp [hj, objectLabel, Nat.add_assoc]
    · simp [hj]

/-- The displayed incident edge list is exactly incidence by endpoints. -/
theorem edge_mem_incident_iff {k i j : Nat} (hi : i < k) (hj : j < 10)
    (v : Vertex) (hv : Valid k v) :
    Object.edge i j ∈ incidentEdges k v ↔
      v = (endpoints i j).1 ∨ v = (endpoints i j).2 := by
  cases v with
  | hub =>
    cases j with
    | zero => simp [incidentEdges, endpoints, hi]
    | succ j => simp [incidentEdges, endpoints]
  | leg a b =>
    obtain ⟨ha, hb⟩ := hv
    cases j with
    | zero =>
      by_cases h : b+1 < 10 <;> simp [incidentEdges, endpoints, h, eq_comm]
    | succ j =>
      by_cases h : b+1 < 10
      · simp only [incidentEdges, h, ↓reduceIte, List.mem_cons, List.not_mem_nil,
          or_false, Object.edge.injEq, endpoints, Nat.succ_ne_zero, ↓reduceIte,
          Nat.add_sub_cancel, Vertex.leg.injEq]
        omega
      · simp only [incidentEdges, h, ↓reduceIte, List.mem_cons, List.not_mem_nil,
          or_false, Object.edge.injEq, endpoints, Nat.succ_ne_zero, ↓reduceIte,
          Nat.add_sub_cancel, Vertex.leg.injEq]
        omega

def EndpointAdjacent (k : Nat) (u v : Vertex) : Prop :=
  ∃ i j, i < k ∧ j < 10 ∧
    ((u = (endpoints i j).1 ∧ v = (endpoints i j).2) ∨
     (v = (endpoints i j).1 ∧ u = (endpoints i j).2))

theorem adjacent_symm {k : Nat} {u v : Vertex} (h : Adjacent k u v) :
    Adjacent k v u := by
  cases h with
  | root hi => exact Adjacent.rootRev hi
  | rootRev hi => exact Adjacent.root hi
  | next hi hj => exact Adjacent.prev hi hj
  | prev hi hj => exact Adjacent.next hi hj

theorem adjacency_iff_actual_edge (k : Nat) (u v : Vertex) :
    Adjacent k u v ↔ EndpointAdjacent k u v := by
  constructor
  · intro h
    cases h with
    | root hi => exact ⟨_, 0, hi, by decide, Or.inl ⟨rfl,rfl⟩⟩
    | rootRev hi => exact ⟨_, 0, hi, by decide, Or.inr ⟨rfl,rfl⟩⟩
    | @next i j hi hj =>
      refine ⟨i, j+1, hi, hj, Or.inl ?_⟩
      simp [endpoints]
    | @prev i j hi hj =>
      refine ⟨i, j+1, hi, hj, Or.inr ?_⟩
      simp [endpoints]
  · rintro ⟨i,j,hi,hj,he⟩
    rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact endpoints_are_adjacent hi hj
    · exact adjacent_symm (endpoints_are_adjacent hi hj)

theorem incident_edges_valid {k : Nat} (v : Vertex) (hv : Valid k v)
    (x : Object) (hx : x ∈ incidentEdges k v) : ValidObject k x := by
  cases v with
  | hub =>
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
    exact ⟨List.mem_range.mp hi, by decide⟩
  | leg i j =>
    obtain ⟨hi,hj⟩ := hv
    simp only [incidentEdges, List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ⟨hi,hj⟩
    · split at hx
      · have he : x = Object.edge i (j+1) := by simpa using hx
        subst x
        exact ⟨hi, by assumption⟩
      · simp at hx

#print axioms edge_mem_incident_iff
#print axioms adjacency_iff_actual_edge
#print axioms incident_edges_valid
#print axioms objects_nodup
#print axioms mem_objects_iff_valid
#print axioms total_labeling_iff_actual_object_bijection
#print axioms endpoints_are_adjacent
#print axioms weight_eq_own_plus_incident
end SpiderGraph73
