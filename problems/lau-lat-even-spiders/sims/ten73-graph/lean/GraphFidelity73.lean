import GraphObjects73
import WeightMinimum73

namespace SpiderGraph73
open SpiderTen35
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A source labeling is an arbitrary function on actual graph objects.
Only valid objects occur in the enumeration, exactly once. -/
def ActualTotalLabeling (k : Nat) (f : Object → Nat) : Prop :=
  ((objects k).map f).Perm (targetLabels k)

def actualWeight (k : Nat) (f : Object → Nat) (v : Vertex) : Nat :=
  f (vertexObject v) + ((incidentEdges k v).map f).sum

/-- Encode any object-labeling function into the certificate's row layout. -/
def rowsFromLabels (k : Nat) (f : Object → Nat) : List (List Nat) :=
  (List.range k).map (fun i => (rowObjects i).map f)

theorem rows_from_labels_length (k : Nat) (f : Object → Nat) :
    (rowsFromLabels k f).length = k := by simp [rowsFromLabels]

theorem rows_from_labels_shape (k : Nat) (f : Object → Nat) :
    ∀ r ∈ rowsFromLabels k f, r.length = 20 := by
  intro r hr
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hr
  simp [rowObjects]

theorem rows_from_labels_get {k i : Nat} (hi : i < k) (f : Object → Nat) :
    (rowsFromLabels k f).getD i [] = (rowObjects i).map f := by
  simp [rowsFromLabels, List.getD, hi]

theorem encode_object_label (k : Nat) (f : Object → Nat) (x : Object)
    (hx : ValidObject k x) :
    objectLabel (f .hub) (rowsFromLabels k f) x = f x := by
  cases x with
  | hub => rfl
  | edge i j =>
    obtain ⟨hi,hj⟩ := hx
    simp only [objectLabel, rows_from_labels_get hi]
    have hc : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [edge, rowObjects]
  | vertex i j =>
    obtain ⟨hi,hj⟩ := hx
    simp only [objectLabel, rows_from_labels_get hi]
    have hc : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [vertex, rowObjects]

theorem vertex_object_valid {k : Nat} {v : Vertex} (hv : Valid k v) :
    ValidObject k (vertexObject v) := by cases v <;> exact hv

theorem adjacent_valid {k : Nat} {u v : Vertex} (h : Adjacent k u v) :
    Valid k u ∧ Valid k v := by
  cases h with
  | root hi => exact ⟨True.intro,hi,by decide⟩
  | rootRev hi => exact ⟨⟨hi,by decide⟩,True.intro⟩
  | next hi hj => exact ⟨⟨hi,by omega⟩,hi,hj⟩
  | prev hi hj => exact ⟨⟨hi,hj⟩,hi,by omega⟩

theorem encode_weight (k : Nat) (f : Object → Nat) (v : Vertex) (hv : Valid k v) :
    weight (f .hub) (rowsFromLabels k f) v = actualWeight k f v := by
  rw [weight_eq_own_plus_incident (rows_from_labels_length k f)]
  rw [encode_object_label k f (vertexObject v) (vertex_object_valid hv)]
  unfold actualWeight
  congr 1
  congr 1
  apply List.map_congr_left
  intro x hx
  exact encode_object_label k f x (incident_edges_valid v hv x hx)

theorem encode_total_labeling (k : Nat) (f : Object → Nat) :
    TotalLabeling k (f .hub) (rowsFromLabels k f) ↔ ActualTotalLabeling k f := by
  have he : (objects k).map (objectLabel (f .hub) (rowsFromLabels k f)) =
      (objects k).map f := by
    apply List.map_congr_left
    intro x hx
    exact encode_object_label k f x ((mem_objects_iff_valid k x).mp hx)
  have hf := object_labels_eq_flat (h := f .hub) (rows_from_labels_length k f) (rows_from_labels_shape k f)
  constructor
  · intro ht
    have hp := ht.2.2
    rw [← hf, he] at hp
    exact hp
  · intro hf'
    refine ⟨rows_from_labels_length k f, rows_from_labels_shape k f, ?_⟩
    rw [← hf, he]
    exact hf'

/-- Exact image size for an arbitrary literal object labeling, with
properness stated using actual edge endpoints. -/
def ActualExactWeightCount (k : Nat) (f : Object → Nat) (n : Nat) : Prop :=
  ActualTotalLabeling k f ∧
  ∃ colors : List Nat, colors.length = n ∧ colors.Nodup ∧
    (∀ v, Valid k v → actualWeight k f v ∈ colors) ∧
    (∀ c ∈ colors, ∃ v, Valid k v ∧ actualWeight k f v = c) ∧
    (∀ u v, EndpointAdjacent k u v → actualWeight k f u ≠ actualWeight k f v)

def ActualHasWeightCount (k n : Nat) : Prop := ∃ f, ActualExactWeightCount k f n

/-- The source invariant: the minimum number of induced vertex weights over
all total-label bijections that are proper on every actual edge. -/
def ActualChromaticNumber (k n : Nat) : Prop :=
  ActualHasWeightCount k n ∧ ∀ m, ActualHasWeightCount k m → n ≤ m

theorem encode_exact_weight_count (k n : Nat) (f : Object → Nat) :
    ExactWeightCount k (f .hub) (rowsFromLabels k f) n ↔
      ActualExactWeightCount k f n := by
  constructor
  · rintro ⟨ht, colors, hlen, hnodup, hcover, hoccur, hproper⟩
    refine ⟨(encode_total_labeling k f).mp ht, colors, hlen, hnodup, ?_, ?_, ?_⟩
    · intro v hv
      simpa only [encode_weight k f v hv] using hcover v hv
    · intro c hc
      obtain ⟨v,hv,he⟩ := hoccur c hc
      exact ⟨v,hv, (encode_weight k f v hv).symm.trans he⟩
    · intro u v hadj
      have ha := (adjacency_iff_actual_edge k u v).mpr hadj
      obtain ⟨hu,hv⟩ := adjacent_valid ha
      simpa only [encode_weight k f u hu, encode_weight k f v hv] using hproper u v ha
  · rintro ⟨ht, colors, hlen, hnodup, hcover, hoccur, hproper⟩
    refine ⟨(encode_total_labeling k f).mpr ht, colors, hlen, hnodup, ?_, ?_, ?_⟩
    · intro v hv
      simpa only [encode_weight k f v hv] using hcover v hv
    · intro c hc
      obtain ⟨v,hv,he⟩ := hoccur c hc
      exact ⟨v,hv, (encode_weight k f v hv).trans he⟩
    · intro u v hadj
      have ha := (adjacency_iff_actual_edge k u v).mp hadj
      obtain ⟨hu,hv⟩ := adjacent_valid hadj
      simpa only [encode_weight k f u hu, encode_weight k f v hv] using hproper u v ha

theorem decode_weight {k h : Nat} {rs : List (List Nat)} (hl : rs.length = k)
    (v : Vertex) : actualWeight k (objectLabel h rs) v = weight h rs v := by
  exact (weight_eq_own_plus_incident hl v).symm

theorem decode_exact_weight_count {k h n : Nat} {rs : List (List Nat)}
    (hc : ExactWeightCount k h rs n) :
    ActualExactWeightCount k (objectLabel h rs) n := by
  obtain ⟨⟨hl,hs,hp⟩, colors, hlen, hnodup, hcover, hoccur, hproper⟩ := hc
  refine ⟨?_, colors, hlen, hnodup, ?_, ?_, ?_⟩
  · unfold ActualTotalLabeling
    rw [object_labels_eq_flat hl hs]
    exact hp
  · intro v hv
    simpa only [decode_weight hl v] using hcover v hv
  · intro c hc
    obtain ⟨v,hv,he⟩ := hoccur c hc
    exact ⟨v,hv, (decode_weight hl v).trans he⟩
  · intro u v hadj
    have ha := (adjacency_iff_actual_edge k u v).mpr hadj
    simpa only [decode_weight hl u, decode_weight hl v] using hproper u v ha

theorem actual_weight_count_iff_encoded (k n : Nat) :
    ActualHasWeightCount k n ↔ HasWeightCount k n := by
  constructor
  · rintro ⟨f,hf⟩
    exact ⟨f .hub, rowsFromLabels k f, (encode_exact_weight_count k n f).mpr hf⟩
  · rintro ⟨h,rs,hr⟩
    exact ⟨objectLabel h rs, decode_exact_weight_count hr⟩

theorem actual_chromatic_number_iff_encoded (k n : Nat) :
    ActualChromaticNumber k n ↔ IsChromaticNumber k n := by
  constructor
  · rintro ⟨hex,hmin⟩
    refine ⟨(actual_weight_count_iff_encoded k n).mp hex, ?_⟩
    intro m hm
    exact hmin m ((actual_weight_count_iff_encoded k m).mpr hm)
  · rintro ⟨hex,hmin⟩
    refine ⟨(actual_weight_count_iff_encoded k n).mpr hex, ?_⟩
    intro m hm
    exact hmin m ((actual_weight_count_iff_encoded k m).mp hm)

#print axioms actual_weight_count_iff_encoded
#print axioms actual_chromatic_number_iff_encoded
#print axioms encode_object_label
#print axioms encode_weight
#print axioms encode_total_labeling
end SpiderGraph73
