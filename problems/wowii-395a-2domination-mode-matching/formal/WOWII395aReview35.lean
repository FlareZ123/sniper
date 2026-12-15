import Std

/-! Independent finite model of the exact WOWII 395a counterexample.
A subset of the 15 vertices is represented by its 9 core bits and 6 leaf bits.
All arithmetic and finite universal checks below use the kernel, not native_decide.
The graph adjacency lists are symmetric, loop-free and duplicate-free, and
connectivity is checked by explicit paths to vertex 0. -/
namespace WOWII395aReview35

set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev V := Fin 15
abbrev C := Fin 512
abbrev L := Fin 64

def neighbors (v : V) : List V :=
  if v.val ≥ 9 then [0] else
  match v.val with
  | 0 => [3,4,9,10,11,12,13,14]
  | 1 => [3,5,7]
  | 2 => [4,6,8]
  | 3 => [0,1]
  | 4 => [0,2]
  | 5 => [1,6,8]
  | 6 => [2,5,7]
  | 7 => [1,6,8]
  | 8 => [2,5,7]
  | _ => []

def Adj (v w : V) : Prop := w ∈ neighbors v
instance (v w : V) : Decidable (Adj v w) := inferInstanceAs (Decidable (w ∈ neighbors v))

def degree (v : V) : Nat := (neighbors v).length

theorem all_fin {n : Nat} (f : Fin n → Bool) :
    (List.finRange n).all f = true ↔ ∀ v, f v = true := by
  simp [List.all_eq_true, List.mem_finRange]

theorem simple_graph :
    (∀ v : V, ¬ Adj v v) ∧
    (∀ v w : V, Adj v w ↔ Adj w v) ∧
    (∀ v : V, (neighbors v).Nodup) := by
  have h : (List.finRange 15).all (fun v =>
      decide (¬ Adj v v) && decide (neighbors v).Nodup &&
      (List.finRange 15).all (fun w => decide (Adj v w ↔ Adj w v))) = true := by decide
  rw [all_fin] at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, all_fin] at h
  exact ⟨fun v => (h v).1.1, fun v w => (h v).2 w, fun v => (h v).1.2⟩

def pathToRoot (v : V) : List V :=
  if v.val ≥ 9 then [v,0] else
  match v.val with
  | 0 => [0]
  | 1 => [1,3,0]
  | 2 => [2,4,0]
  | 3 => [3,0]
  | 4 => [4,0]
  | 5 => [5,1,3,0]
  | 6 => [6,2,4,0]
  | 7 => [7,1,3,0]
  | 8 => [8,2,4,0]
  | _ => []

def validPath : List V → Bool
  | [] => true
  | [_] => true
  | a::b::rest => decide (Adj a b) && validPath (b::rest)

theorem connected_paths : ∀ v : V,
    (pathToRoot v).head? = some v ∧ (pathToRoot v).getLast? = some 0 ∧
    validPath (pathToRoot v) = true := by
  have h : (List.finRange 15).all (fun v => decide ((pathToRoot v).head? = some v ∧
      (pathToRoot v).getLast? = some 0 ∧ validPath (pathToRoot v) = true)) = true := by decide
  simpa only [all_fin, decide_eq_true_eq] using h

def coreMem (s : C) (v : V) : Bool := s.val.testBit v.val

def leafMem (t : L) (i : Fin 6) : Bool := t.val.testBit i.val

def mem (s : C) (t : L) (v : V) : Bool :=
  if v.val < 9 then coreMem s v else t.val.testBit (v.val-9)

def neighCount (s : C) (t : L) (v : V) : Nat :=
  (neighbors v).countP (mem s t)

-- Literal source condition: every vertex not selected has two DISTINCT
-- selected neighbors (the adjacency lists are duplicate-free).
def twoDominates (s : C) (t : L) : Prop :=
  ∀ v : V, mem s t v = true ∨ 2 ≤ neighCount s t v
instance (s : C) (t : L) : Decidable (twoDominates s t) :=
  inferInstanceAs (Decidable (∀ v : V, mem s t v = true ∨ 2 ≤ neighCount s t v))

def coreCount (s : C) : Nat := (List.range 9).countP (fun i => s.val.testBit i)
def leafCount (t : L) : Nat := (List.range 6).countP (fun i => t.val.testBit i)
def size (s : C) (t : L) : Nat := coreCount s + leafCount t

-- The root is deliberately exempt in the core certificate; this also
-- supports the author's unbounded family, whose only external neighbor is r.
def coreCondition (s : C) : Prop :=
  ∀ v : V, 0 < v.val → v.val < 9 →
    coreMem s v = true ∨ 2 ≤ (neighbors v).countP (coreMem s)
instance (s : C) : Decidable (coreCondition s) :=
  inferInstanceAs (Decidable (∀ v : V, 0 < v.val → v.val < 9 →
    coreMem s v = true ∨ 2 ≤ (neighbors v).countP (coreMem s)))

def coreValidB (s : C) : Bool := (List.finRange 15).all (fun v =>
  if 0 < v.val ∧ v.val < 9 then
    coreMem s v || decide (2 ≤ (neighbors v).countP (coreMem s))
  else true)

theorem core_b_iff (s : C) : coreValidB s = true ↔ coreCondition s := by
  rw [coreValidB, List.all_eq_true]
  constructor
  · intro h v hv h9
    have H := h v (List.mem_finRange v)
    simpa [hv, h9] using H
  · intro h v hv
    by_cases hC : 0 < v.val ∧ v.val < 9
    · simpa [hC] using h v hC.1 hC.2
    · simp [hC]

def coreCheck (s : C) : Bool := !coreValidB s || decide (5 ≤ coreCount s)

theorem core_table : (List.finRange 512).all coreCheck = true := by decide

theorem core_lower (s : C) (h : coreCondition s) : 5 ≤ coreCount s := by
  have ht := (List.all_eq_true.mp core_table) s (List.mem_finRange s)
  have hb := (core_b_iff s).2 h
  simpa [coreCheck, hb] using ht

theorem core_support : ∀ v : V, 0 < v.val → v.val < 9 →
    ∀ w : V, Adj v w → w.val < 9 := by
  have h : (List.finRange 15).all (fun v =>
      (List.finRange 15).all (fun w => decide (0 < v.val → v.val < 9 → Adj v w → w.val < 9))) = true := by decide
  simp only [all_fin, decide_eq_true_eq] at h
  exact fun v h0 h9 w hw => h v w h0 h9 hw

theorem leaf_mask_complete : ∀ t : L, (∀ i : Fin 6, leafMem t i = true) → t = 63 := by
  have h : (List.finRange 64).all (fun t => !(List.finRange 6).all (leafMem t) || decide (t = 63)) = true := by decide
  rw [all_fin] at h
  intro t ht
  have hb : (List.finRange 6).all (leafMem t) = true := (all_fin _).2 ht
  simpa [hb] using h t

theorem leaves_forced (s : C) (t : L) (h : twoDominates s t) : t = 63 := by
  apply leaf_mask_complete t
  intro i
  let v : V := ⟨i.val + 9, by omega⟩
  have hv : 9 ≤ v.val := by simp [v]
  have hv' : ¬ v.val < 9 := by omega
  have hN : neighbors v = [0] := by simp [neighbors, hv]
  have hD := h v
  have hmem : mem s t v = true := by
    rcases hD with hm | hn
    · exact hm
    · simp [neighCount, hN, List.countP_cons] at hn
      split at hn <;> omega
  simpa [mem, leafMem, hv', v] using hmem

theorem core_inherited (s : C) (t : L) (h : twoDominates s t) : coreCondition s := by
  intro v hv h9
  have hD := h v
  have hmem : mem s t v = coreMem s v := by simp [mem, h9]
  have hc : neighCount s t v = (neighbors v).countP (coreMem s) := by
    unfold neighCount
    apply List.countP_congr
    intro w hw
    have hw9 : w.val < 9 := core_support v hv h9 w hw
    simp [mem, hw9]
  rw [hmem, hc] at hD
  exact hD

theorem full_lower (s : C) (t : L) (h : twoDominates s t) : 11 ≤ size s t := by
  have hC := core_lower s (core_inherited s t h)
  have hL := leaves_forced s t h
  subst t
  have h6 : leafCount (63 : L) = 6 := by decide
  unfold size
  omega

-- r,b,c,x0,x1 plus all six leaves.
theorem full_upper : twoDominates (103 : C) (63 : L) ∧ size (103 : C) (63 : L) = 11 := by decide

def freq (d : Nat) : Nat := (List.finRange 15).countP (fun v => degree v == d)

def modal (v : V) : Prop := ∀ u : V,
  freq (degree u) ≤ freq (degree v) ∧
    (freq (degree u) = freq (degree v) → degree v ≤ degree u)

def modalB (v : V) : Bool := (List.finRange 15).all (fun u => decide (
  freq (degree u) ≤ freq (degree v) ∧
    (freq (degree u) = freq (degree v) → degree v ≤ degree u)))

theorem modal_iff (v : V) : modalB v = true ↔ modal v := by
  rw [modalB, all_fin]
  simp only [decide_eq_true_eq, modal]
instance (v : V) : Decidable (modal v) := decidable_of_iff (modalB v = true) (modal_iff v)

def minimum (v : V) : Prop := ∀ u : V, degree v ≤ degree u
def minimumB (v : V) : Bool := (List.finRange 15).all (fun u => decide (degree v ≤ degree u))
theorem minimum_iff (v : V) : minimumB v = true ↔ minimum v := by
  rw [minimumB, all_fin]
  simp only [decide_eq_true_eq, minimum]
instance (v : V) : Decidable (minimum v) := decidable_of_iff (minimumB v = true) (minimum_iff v)

def degreeTwoNeighbor (v : V) : Prop := ∃ u : V, degree u = 2 ∧ Adj u v
def degreeTwoNeighborB (v : V) : Bool := (List.finRange 15).any (fun u => decide (degree u = 2 ∧ Adj u v))
theorem degreeTwoNeighbor_iff (v : V) : degreeTwoNeighborB v = true ↔ degreeTwoNeighbor v := by
  simp [degreeTwoNeighborB, degreeTwoNeighbor, List.any_eq_true, List.mem_finRange]
instance (v : V) : Decidable (degreeTwoNeighbor v) := decidable_of_iff (degreeTwoNeighborB v = true) (degreeTwoNeighbor_iff v)

theorem source_sets :
    (∀ v : V, modal v ↔ 9 ≤ v.val) ∧
    (∀ v : V, minimum v ↔ 9 ≤ v.val) ∧
    (∀ v : V, degree v = 2 ↔ v = 3 ∨ v = 4) ∧
    (∀ v : V, degreeTwoNeighbor v ↔ v = 0 ∨ v = 1 ∨ v = 2) := by
  have h : (List.finRange 15).all (fun v =>
      decide (modalB v = true ↔ 9 ≤ v.val) &&
      decide (minimumB v = true ↔ 9 ≤ v.val) &&
      decide (degree v = 2 ↔ v = 3 ∨ v = 4) &&
      decide (degreeTwoNeighborB v = true ↔ v = 0 ∨ v = 1 ∨ v = 2)) = true := by decide
  simp only [all_fin, Bool.and_eq_true, decide_eq_true_eq, modal_iff, minimum_iff, degreeTwoNeighbor_iff] at h
  exact ⟨fun v => (h v).1.1.1, fun v => (h v).1.1.2, fun v => (h v).1.2, fun v => (h v).2⟩

theorem mode_count : (List.finRange 15).countP (fun v => decide (modal v)) = 6 := by
  have h : (List.finRange 15).countP modalB = 6 := by decide
  rw [← h]
  apply List.countP_congr
  intro v hv
  simpa using (modal_iff v).symm

theorem neighbor_independent : ∀ v w : V, degreeTwoNeighbor v → degreeTwoNeighbor w → ¬ Adj v w := by
  have h : (List.finRange 15).all (fun v => (List.finRange 15).all (fun w =>
      decide (degreeTwoNeighborB v = true → degreeTwoNeighborB w = true → ¬ Adj v w))) = true := by decide
  simpa only [all_fin, decide_eq_true_eq, degreeTwoNeighbor_iff] using h

-- Matching represented by a list of ordered endpoint pairs with all
-- endpoints distinct, not by an unchecked numeric assertion.
def endpoints (es : List (V × V)) : List V := es.flatMap (fun e => [e.1,e.2])

def matchingIn (P : V → Prop) (es : List (V × V)) : Prop :=
  (∀ e ∈ es, Adj e.1 e.2 ∧ P e.1 ∧ P e.2) ∧ (endpoints es).Nodup

theorem endpoints_length (es : List (V × V)) : (endpoints es).length = 2 * es.length := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [endpoints, List.flatMap_cons, List.length_append, List.length_cons, List.length_nil]
    change 2 + (endpoints es).length = 2 * (es.length + 1)
    rw [ih]
    omega

def coreVertices : List V := [0,1,2,3,4,5,6,7,8]

theorem core_vertices_exact : ∀ v : V, v ∈ coreVertices ↔ ¬ minimum v := by
  have h : (List.finRange 15).all (fun v => decide (v ∈ coreVertices ↔ ¬ minimumB v = true)) = true := by decide
  simpa only [all_fin, decide_eq_true_eq, minimum_iff] using h

theorem core_matching_upper (es : List (V × V))
    (h : matchingIn (fun v => ¬ minimum v) es) : es.length ≤ 4 := by
  have hsub : endpoints es ⊆ coreVertices := by
    intro v hv
    unfold endpoints at hv
    rw [List.mem_flatMap] at hv
    obtain ⟨e, he, hv⟩ := hv
    have hE := h.1 e he
    apply (core_vertices_exact v).2
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
    rcases hv with rfl | rfl
    · exact hE.2.1
    · exact hE.2.2
  have hlen := h.2.length_le_of_subset hsub
  rw [endpoints_length] at hlen
  have hc : coreVertices.length = 9 := by decide
  omega

def coreMatching : List (V × V) := [(3,1),(4,2),(5,6),(7,8)]

theorem core_matching_lower : matchingIn (fun v => ¬ minimum v) coreMatching ∧ coreMatching.length = 4 := by
  refine ⟨⟨?_, by decide⟩, by decide⟩
  intro e he
  simp [coreMatching] at he
  rcases he with rfl | rfl | rfl | rfl <;> decide

theorem neighbor_matching_zero (es : List (V × V))
    (h : matchingIn degreeTwoNeighbor es) : es.length = 0 := by
  cases es with
  | nil => rfl
  | cons e es =>
    have he := h.1 e (by simp)
    exact False.elim (neighbor_independent e.1 e.2 he.2.1 he.2.2 he.1)

theorem strict_counterexample (s : C) (t : L) (hD : twoDominates s t)
    (es1 es2 : List (V × V))
    (h1 : matchingIn (fun v => ¬ minimum v) es1)
    (h2 : matchingIn degreeTwoNeighbor es2) :
    (List.finRange 15).countP (fun v => decide (modal v)) + es1.length + es2.length < size s t := by
  have hL := full_lower s t hD
  have hM := core_matching_upper es1 h1
  rw [mode_count, neighbor_matching_zero es2 h2]
  omega

-- Every Boolean vertex selection is covered by the bit representation.
theorem mask_exists {n : Nat} (f : Fin n → Bool) :
    ∃ m : Fin (2^n), ∀ i : Fin n, m.val.testBit i.val = f i := by
  let bs := List.ofFn f
  let bv := BitVec.ofBoolListLE bs
  have hlen : bs.length = n := List.length_ofFn
  let m : Fin (2^n) := ⟨bv.toNat, by
    rw [← hlen]
    exact bv.isLt⟩
  refine ⟨m, ?_⟩
  intro i
  change bv.getLsbD i.val = f i
  rw [BitVec.getLsbD_ofBoolListLE, List.getD_eq_getElem?_getD]
  simp [bs, i.isLt]

def coreVertex (i : Fin 9) : V := ⟨i.val, by omega⟩
def leafVertex (i : Fin 6) : V := ⟨i.val+9, by omega⟩

theorem selection_complete (S : V → Bool) : ∃ s : C, ∃ t : L, ∀ v : V, mem s t v = S v := by
  obtain ⟨s, hs⟩ := mask_exists (fun i : Fin 9 => S (coreVertex i))
  obtain ⟨t, ht⟩ := mask_exists (fun i : Fin 6 => S (leafVertex i))
  refine ⟨s,t,?_⟩
  intro v
  by_cases hv : v.val < 9
  · have hh := hs ⟨v.val,hv⟩
    simpa [mem, hv, coreMem, coreVertex] using hh
  · have hh := ht ⟨v.val-9,by omega⟩
    have he : leafVertex ⟨v.val-9,by omega⟩ = v := by
      apply Fin.ext
      simp [leafVertex]
      omega
    rw [he] at hh
    simpa [mem, hv] using hh

def actualSize (S : V → Bool) : Nat := (List.finRange 15).countP S

theorem size_exact (s : C) (t : L) : actualSize (mem s t) = size s t := by
  have he : List.finRange 15 = (List.finRange 9).map coreVertex ++ (List.finRange 6).map leafVertex := by decide
  have h9 : (List.finRange 9).map Fin.val = List.range 9 := by decide
  have h6 : (List.finRange 6).map Fin.val = List.range 6 := by decide
  unfold actualSize size coreCount leafCount
  rw [he, List.countP_append, ← h9, ← h6]
  simp only [List.countP_map]
  congr 1

def actualDom (S : V → Bool) : Prop :=
  ∀ v : V, S v = true ∨ 2 ≤ (neighbors v).countP S

-- Literal arbitrary vertex selection version: the inequality fails for every
-- dominating selection and every pair of induced-subgraph matchings.
theorem arbitrary_selection_disproof (S : V → Bool) (hD : actualDom S)
    (es1 es2 : List (V × V))
    (h1 : matchingIn (fun v => ¬ minimum v) es1)
    (h2 : matchingIn degreeTwoNeighbor es2) :
    (List.finRange 15).countP (fun v => decide (modal v)) + es1.length + es2.length < actualSize S := by
  obtain ⟨s,t,h⟩ := selection_complete S
  have he : mem s t = S := funext h
  have hdom : twoDominates s t := by
    unfold twoDominates neighCount
    rw [he]
    exact hD
  rw [← he, size_exact]
  exact strict_counterexample s t hdom es1 es2 h1 h2

#print axioms selection_complete
#print axioms size_exact
#print axioms arbitrary_selection_disproof
#print axioms strict_counterexample
#print axioms simple_graph
#print axioms connected_paths
#print axioms core_lower
#print axioms leaves_forced
#print axioms core_inherited
#print axioms full_lower
#print axioms full_upper
#print axioms source_sets
#print axioms mode_count
#print axioms neighbor_independent
#print axioms core_matching_upper
#print axioms core_matching_lower
#print axioms neighbor_matching_zero
end WOWII395aReview35
