import GraphModel73
import ObjectColumnsSix73

namespace SixGraph73
open SpiderSix6
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def objectLabel (h : Nat) (rs : List Leg) : Object → Nat
  | .hub => h
  | .edge i j => edge (rs.getD i zeroLeg) j
  | .vertex i j => vertex (rs.getD i zeroLeg) j

theorem rows_of_indices (rs : List Leg) :
    (List.range rs.length).map (fun i => rs.getD i zeroLeg) = rs := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  simp only [List.getElem_map, List.getElem_range]
  simp [List.getD, List.getElem?_eq_getElem hj]

theorem object_labels_eq_original {k h : Nat} {rs : List Leg}
    (hl : rs.length = k) :
    (objects k).map (objectLabel h rs) = labels h rs := by
  have hm (f : Leg → Nat) : (List.range k).map (fun i => f (rs.getD i zeroLeg)) = rs.map f := by
    have hr := congrArg (List.map f) (rows_of_indices rs)
    simpa only [List.map_map, Function.comp_def, hl] using hr
  simp [objects, weightedSlots, columnObject, objectLabel, edge, vertex,
    List.map_map, Function.comp_def, labels, p5, p4, p3, p2, p1, p0, List.append_assoc]
  simp only [List.getD] at hm
  rw [hm Leg.e1, hm Leg.v5, hm Leg.v3, hm Leg.e3, hm Leg.e5, hm Leg.v1,
    hm Leg.v2, hm Leg.e2, hm Leg.e4, hm Leg.e6, hm Leg.v4, hm Leg.v6]

def SourceTotalLabeling (k h : Nat) (rs : List Leg) : Prop :=
  rs.length = k ∧ (objects k).Nodup ∧
  ((objects k).map (objectLabel h rs)).Perm (List.range' 1 (12*k+1))

theorem total_labeling_iff_actual_object_bijection (k h : Nat) (rs : List Leg) :
    TotalLabeling k h rs ↔ SourceTotalLabeling k h rs := by
  constructor
  · rintro ⟨hl,hp⟩
    refine ⟨hl,objects_nodup k,?_⟩
    rw [object_labels_eq_original hl]
    exact hp
  · rintro ⟨hl,_,hp⟩
    refine ⟨hl,?_⟩
    rw [object_labels_eq_original hl] at hp
    exact hp

/-- Edge `(i,j)` joins depth `j` to depth `j+1`; depth zero is the hub. -/
def endpoints (i j : Nat) : Vertex × Vertex :=
  if j = 0 then (.hub, .leg i 0) else (.leg i (j-1), .leg i j)

theorem endpoints_are_adjacent {k i j : Nat} (hi : i < k) (hj : j < 6) :
    Adjacent k (endpoints i j).1 (endpoints i j).2 := by
  cases j with
  | zero => exact Adjacent.root hi
  | succ j =>
    simpa [endpoints] using (Adjacent.next hi (by omega : j+1 < 6))

def vertexObject : Vertex → Object
  | .hub => .hub
  | .leg i j => .vertex i j

def incidentEdges (k : Nat) : Vertex → List Object
  | .hub => (List.range k).map (fun i => .edge i 0)
  | .leg i j => .edge i j :: (if j+1 < 6 then [.edge i (j+1)] else [])

/-- The graph weight definition equals own-label plus the actual edge list.
In particular there is no outgoing edge after depth six. -/
theorem weight_eq_own_plus_incident {k h : Nat} {rs : List Leg}
    (hl : rs.length = k) (v : Vertex) :
    weight h rs v = objectLabel h rs (vertexObject v) +
      ((incidentEdges k v).map (objectLabel h rs)).sum := by
  cases v with
  | hub =>
    have hm : (List.range k).map (fun i => edge (rs.getD i zeroLeg) 0) =
        rs.map Leg.e1 := by
      have hr := congrArg (List.map Leg.e1) (rows_of_indices rs)
      simpa [List.map_map, Function.comp_def, hl, edge] using hr
    simp only [weight, hubWeight, vertexObject, incidentEdges, List.map_map,
      Function.comp_def, objectLabel, hm]
  | leg i j =>
    simp only [weight, vertexObject, incidentEdges, objectLabel, List.map_cons, List.sum_cons, wt]
    by_cases hj : j+1 < 6
    · simp [hj, objectLabel, Nat.add_assoc]
    · simp [hj]

/-- The displayed incident edge list is exactly incidence by endpoints. -/
theorem edge_mem_incident_iff {k i j : Nat} (hi : i < k) (hj : j < 6)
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
      by_cases h : b+1 < 6 <;> simp [incidentEdges, endpoints, h, eq_comm]
    | succ j =>
      by_cases h : b+1 < 6
      · simp only [incidentEdges, h, ↓reduceIte, List.mem_cons, List.not_mem_nil,
          or_false, Object.edge.injEq, endpoints, Nat.succ_ne_zero, ↓reduceIte,
          Nat.add_sub_cancel, Vertex.leg.injEq]
        omega
      · simp only [incidentEdges, h, ↓reduceIte, List.mem_cons, List.not_mem_nil,
          or_false, Object.edge.injEq, endpoints, Nat.succ_ne_zero, ↓reduceIte,
          Nat.add_sub_cancel, Vertex.leg.injEq]
        omega

def EndpointAdjacent (k : Nat) (u v : Vertex) : Prop :=
  ∃ i j, i < k ∧ j < 6 ∧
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

#print axioms total_labeling_iff_actual_object_bijection
#print axioms weight_eq_own_plus_incident
#print axioms edge_mem_incident_iff
#print axioms adjacency_iff_actual_edge
#print axioms incident_edges_valid
end SixGraph73
