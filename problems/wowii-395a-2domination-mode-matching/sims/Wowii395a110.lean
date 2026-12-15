import Std

/-! A finite, executable formalization of the t = 2 counterexample to WOWII
395a. Vertices are precisely 0,...,32. The graph is represented by explicit
neighbour lists, certified simple, symmetric and connected. Boolean subsets
are represented by arbitrary functions Nat → Bool, restricted to this list.
Matching cardinalities quantify over arbitrary lists of disjoint edges.
No external graph-theory libraries, native_decide, or unproved axioms. -/
namespace Wowii395a110
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

def vertices : List Nat := List.range 33

def graph : List (List Nat) := [
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [14],
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 23, 32],
  [17, 18, 19],
  [17, 18, 19],
  [15, 16, 20],
  [15, 16, 20],
  [15, 16, 21],
  [17, 18, 22],
  [19, 23],
  [20, 23],
  [14, 21, 22],
  [26, 27, 28],
  [26, 27, 28],
  [24, 25, 29],
  [24, 25, 29],
  [24, 25, 30],
  [26, 27, 31],
  [28, 32],
  [29, 32],
  [14, 30, 31]]

def neighbors (v : Nat) : List Nat := graph[v]?.getD []
def Adj (u v : Nat) : Prop := v ∈ neighbors u
instance (u v : Nat) : Decidable (Adj u v) := inferInstanceAs (Decidable (v ∈ neighbors u))
def degree (v : Nat) : Nat := (neighbors v).length
def degreeClass (d : Nat) : List Nat := vertices.filter (fun v => degree v == d)

theorem ofAll {α : Type} {l : List α} (p : α → Prop) [DecidablePred p]
    (h : l.all (fun v => decide (p v)) = true) : ∀ v ∈ l, p v := by
  intro v hv
  exact of_decide_eq_true (List.all_eq_true.mp h v hv)

theorem graph_simple : ∀ v ∈ vertices, (neighbors v).Nodup ∧ ¬ Adj v v ∧ (∀ u ∈ neighbors v, u ∈ vertices) := by
  apply ofAll
  rfl

theorem graph_symmetric : ∀ u ∈ vertices, ∀ v ∈ vertices, Adj u v ↔ Adj v u := by
  have h : vertices.all (fun u => vertices.all (fun v => (neighbors u).contains v == (neighbors v).contains u)) = true := by rfl
  intro u hu v hv
  have h' := List.all_eq_true.mp (List.all_eq_true.mp h u hu) v hv
  have he : (neighbors u).contains v = (neighbors v).contains u := by simpa using h'
  unfold Adj
  rw [← List.contains_iff_mem, ← List.contains_iff_mem, he]

theorem vertex_count : vertices.length = 33 := by decide
theorem vertices_nodup : vertices.Nodup := by decide

-- The actual graph-theoretic reachability relation (walks may repeat vertices).
inductive Reach : Nat → Nat → Prop where
  | refl (v : Nat) : Reach v v
  | step {u v w : Nat} : Adj u v → Reach v w → Reach u w

theorem reach_trans {a b c : Nat} (h : Reach a b) (k : Reach b c) : Reach a c := by
  induction h with
  | refl => exact k
  | step h _ ih => exact Reach.step h (ih k)

theorem adj_vertex {u v : Nat} (hu : u ∈ vertices) (h : Adj u v) : v ∈ vertices :=
  (graph_simple u hu).2.2 v h

theorem reach_reverse {a b : Nat} (ha : a ∈ vertices) (h : Reach a b) : Reach b a := by
  induction h with
  | refl => exact Reach.refl _
  | @step u v w huv _ ih =>
    have hv := adj_vertex ha huv
    exact reach_trans (ih hv) (Reach.step ((graph_symmetric u ha v hv).mp huv) (Reach.refl u))

theorem reaches_hub (v : Nat) (hv : v ∈ vertices) : Reach v 14 := by
  change v ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] : List Nat) at hv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Reach.step (by decide : Adj 0 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 1 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 2 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 3 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 4 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 5 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 6 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 7 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 8 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 9 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 10 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 11 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 12 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 13 14) (Reach.refl 14)
  · exact Reach.refl 14
  · exact Reach.step (by decide : Adj 15 19) (Reach.step (by decide : Adj 19 21) (Reach.step (by decide : Adj 21 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 16 19) (Reach.step (by decide : Adj 19 21) (Reach.step (by decide : Adj 21 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 17 20) (Reach.step (by decide : Adj 20 22) (Reach.step (by decide : Adj 22 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 18 20) (Reach.step (by decide : Adj 20 22) (Reach.step (by decide : Adj 22 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 19 21) (Reach.step (by decide : Adj 21 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14)))
  · exact Reach.step (by decide : Adj 20 22) (Reach.step (by decide : Adj 22 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14)))
  · exact Reach.step (by decide : Adj 21 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14))
  · exact Reach.step (by decide : Adj 22 23) (Reach.step (by decide : Adj 23 14) (Reach.refl 14))
  · exact Reach.step (by decide : Adj 23 14) (Reach.refl 14)
  · exact Reach.step (by decide : Adj 24 28) (Reach.step (by decide : Adj 28 30) (Reach.step (by decide : Adj 30 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 25 28) (Reach.step (by decide : Adj 28 30) (Reach.step (by decide : Adj 30 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 26 29) (Reach.step (by decide : Adj 29 31) (Reach.step (by decide : Adj 31 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 27 29) (Reach.step (by decide : Adj 29 31) (Reach.step (by decide : Adj 31 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14))))
  · exact Reach.step (by decide : Adj 28 30) (Reach.step (by decide : Adj 30 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14)))
  · exact Reach.step (by decide : Adj 29 31) (Reach.step (by decide : Adj 31 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14)))
  · exact Reach.step (by decide : Adj 30 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14))
  · exact Reach.step (by decide : Adj 31 32) (Reach.step (by decide : Adj 32 14) (Reach.refl 14))
  · exact Reach.step (by decide : Adj 32 14) (Reach.refl 14)

theorem graph_connected : ∀ u ∈ vertices, ∀ v ∈ vertices, Reach u v := by
  intro u hu v hv
  exact reach_trans (reaches_hub u hu) (reach_reverse hv (reaches_hub v hv))

theorem min_degree : (∀ v ∈ vertices, 1 ≤ degree v) ∧ degree 0 = 1 := by decide

theorem leaves : degreeClass 1 = List.range 14 := by decide

theorem degree_two : degreeClass 2 = [21, 22, 30, 31] := by decide

theorem degree_three_count : (degreeClass 3).length = 14 := by decide

def IsSmallestMode (d : Nat) : Prop :=
  (∀ e : Nat, (degreeClass e).length ≤ (degreeClass d).length) ∧
  (∀ e : Nat, e < d → (degreeClass e).length < (degreeClass d).length)

theorem smallest_mode : IsSmallestMode 1 := by
  have h : ∀ e ∈ List.range 33, (degreeClass e).length ≤ (degreeClass 1).length := by decide
  have hb : ∀ v ∈ vertices, degree v < 33 := by decide
  constructor
  · intro e
    by_cases he : e < 33
    · exact h e (List.mem_range.mpr he)
    · have hnil : degreeClass e = [] := by
        unfold degreeClass
        apply List.filter_eq_nil_iff.mpr
        intro v hv hve
        have hvb := hb v hv
        have heq : degree v = e := by simpa using hve
        omega
      simp [hnil]
  · intro e he
    have he0 : e = 0 := by omega
    subst e
    decide

def H : List Nat := vertices.filter (fun v => degree v != 1)
def B : List Nat := vertices.filter (fun v => (neighbors v).any (fun u => degree u == 2))

theorem H_count : H.length = 19 := by decide
theorem B_exact : B = [19,20,23,28,29,32] := by decide
theorem B_independent : ∀ u ∈ B, ∀ v ∈ B, ¬ Adj u v := by
  have h : B.all (fun u => B.all (fun v => !(neighbors u).contains v)) = true := by rfl
  intro u hu v hv huv
  have hc := List.all_eq_true.mp (List.all_eq_true.mp h u hu) v hv
  simp at hc
  exact hc huv

def endpoints (m : List (Nat × Nat)) : List Nat := m.flatMap fun e => [e.1,e.2]
def MatchingOn (W : List Nat) (m : List (Nat × Nat)) : Prop :=
  (endpoints m).Nodup ∧ (∀ v ∈ endpoints m, v ∈ W) ∧ (∀ e ∈ m, Adj e.1 e.2)

theorem endpoints_count (m : List (Nat × Nat)) : (endpoints m).length = 2*m.length := by
  induction m with
  | nil => rfl
  | cons e m ih =>
    simp [endpoints, List.flatMap_cons] at ih ⊢
    omega

theorem matching_H_upper (m : List (Nat × Nat)) (hm : MatchingOn H m) : m.length ≤ 9 := by
  have h := List.Nodup.length_le_of_subset hm.1 hm.2.1
  rw [endpoints_count, H_count] at h
  omega

def matching9 : List (Nat × Nat) := [(19,21),(20,22),(15,17),(16,18),(28,30),(29,31),(24,26),(25,27),(14,23)]

theorem matching9_valid : MatchingOn H matching9 ∧ matching9.length = 9 := by
  unfold MatchingOn
  decide

theorem matching_B_zero (m : List (Nat × Nat)) (hm : MatchingOn B m) : m.length = 0 := by
  cases m with
  | nil => rfl
  | cons e m =>
    have he1 : e.1 ∈ endpoints (e::m) := by simp [endpoints]
    have he2 : e.2 ∈ endpoints (e::m) := by simp [endpoints]
    exact False.elim (B_independent e.1 (hm.2.1 _ he1) e.2 (hm.2.1 _ he2) (hm.2.2 e (by simp)))

def weight (s : Nat → Bool) (v : Nat) : Nat := (s v).toNat
def cardinal (s : Nat → Bool) : Nat := (vertices.map (weight s)).sum
def selectedNeighbors (s : Nat → Bool) (v : Nat) : Nat := ((neighbors v).map (weight s)).sum
def TwoDominating (s : Nat → Bool) : Prop := ∀ v ∈ vertices, weight s v = 0 → 2 ≤ selectedNeighbors s v

theorem weight_le (s : Nat → Bool) (v : Nat) : weight s v ≤ 1 := by cases h : s v <;> simp [weight, h]

theorem cardinal_eq (s : Nat → Bool) : cardinal s = (vertices.filter s).length := by
  unfold cardinal
  generalize vertices = l
  induction l with
  | nil => rfl
  | cons v l ih => cases h : s v <;> simp [h, weight, ih, Nat.add_comm]

theorem neighbor_count_eq (s : Nat → Bool) (v : Nat) : selectedNeighbors s v = ((neighbors v).filter s).length := by
  unfold selectedNeighbors
  generalize neighbors v = l
  induction l with
  | nil => rfl
  | cons v l ih => cases h : s v <;> simp [h, weight, ih, Nat.add_comm]

-- Local lemma: no condition on domination of z, hence valid for arbitrary hub membership.
theorem gadget_lower (p1 p2 q1 q2 u v x y z : Nat)
    (hp1 : p1 ≤ 1) (hp2 : p2 ≤ 1) (hq1 : q1 ≤ 1) (hq2 : q2 ≤ 1)
    (hu : u ≤ 1) (hv : v ≤ 1) (hx : x ≤ 1) (hy : y ≤ 1) (hz : z ≤ 1)
    (dp1 : p1 = 0 → 2 ≤ q1+q2+u) (dp2 : p2 = 0 → 2 ≤ q1+q2+u)
    (dq1 : q1 = 0 → 2 ≤ p1+p2+v) (dq2 : q2 = 0 → 2 ≤ p1+p2+v)
    (dv : v = 0 → 2 ≤ q1+q2+y) (du : u = 0 → 2 ≤ p1+p2+x)
    (dx : x = 0 → 2 ≤ u+z) (dy : y = 0 → 2 ≤ v+z) :
    5 ≤ p1+p2+q1+q2+u+v+x+y+z := by
  omega

-- Bridge the scalar inequalities to the actual neighbour lists.
theorem dom_at_three (s : Nat → Bool) (hd : TwoDominating s) (v a b c : Nat)
    (hv : v ∈ vertices) (hn : neighbors v = [a,b,c]) :
    weight s v = 0 → 2 ≤ weight s a + weight s b + weight s c := by
  intro hz
  have h := hd v hv hz
  unfold selectedNeighbors at h
  rw [hn] at h
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero] at h
  omega

theorem dom_at_two (s : Nat → Bool) (hd : TwoDominating s) (v a b : Nat)
    (hv : v ∈ vertices) (hn : neighbors v = [a,b]) :
    weight s v = 0 → 2 ≤ weight s a + weight s b := by
  intro hz
  have h := hd v hv hz
  unfold selectedNeighbors at h
  rw [hn] at h
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero] at h
  omega

-- Each of the two gadgets satisfies the local hypotheses via the actual adjacency lists.
theorem gadget1_lower (s : Nat → Bool) (hd : TwoDominating s) :
  5 ≤ weight s 15 + weight s 16 + weight s 17 + weight s 18 + weight s 19 + weight s 20 + weight s 21 + weight s 22 + weight s 23 := by
  apply gadget_lower
  all_goals first | exact weight_le s _ | skip
  · exact dom_at_three s hd 15 17 18 19 (by decide) rfl
  · exact dom_at_three s hd 16 17 18 19 (by decide) rfl
  · exact dom_at_three s hd 17 15 16 20 (by decide) rfl
  · exact dom_at_three s hd 18 15 16 20 (by decide) rfl
  · exact dom_at_three s hd 20 17 18 22 (by decide) rfl
  · exact dom_at_three s hd 19 15 16 21 (by decide) rfl
  · exact dom_at_two s hd 21 19 23 (by decide) rfl
  · exact dom_at_two s hd 22 20 23 (by decide) rfl

theorem gadget2_lower (s : Nat → Bool) (hd : TwoDominating s) :
  5 ≤ weight s 24 + weight s 25 + weight s 26 + weight s 27 + weight s 28 + weight s 29 + weight s 30 + weight s 31 + weight s 32 := by
  apply gadget_lower
  all_goals first | exact weight_le s _ | skip
  · exact dom_at_three s hd 24 26 27 28 (by decide) rfl
  · exact dom_at_three s hd 25 26 27 28 (by decide) rfl
  · exact dom_at_three s hd 26 24 25 29 (by decide) rfl
  · exact dom_at_three s hd 27 24 25 29 (by decide) rfl
  · exact dom_at_three s hd 29 26 27 31 (by decide) rfl
  · exact dom_at_three s hd 28 24 25 30 (by decide) rfl
  · exact dom_at_two s hd 30 28 32 (by decide) rfl
  · exact dom_at_two s hd 31 29 32 (by decide) rfl

theorem forced_leaf (s : Nat → Bool) (hd : TwoDominating s) (v : Nat) (hv : v < 14) : weight s v = 1 := by
  have hvV : v ∈ vertices := by
    change v ∈ List.range 33
    exact List.mem_range.mpr (by omega)
  have hvd : degree v = 1 := by
    have h : ∀ i ∈ List.range 14, degree i = 1 := by decide
    exact h v (List.mem_range.mpr hv)
  have hb : ((neighbors v).filter s).length ≤ 1 := by
    have h := List.length_filter_le s (neighbors v)
    change (neighbors v).length = 1 at hvd
    omega
  have h := hd v hvV
  rw [neighbor_count_eq] at h
  have hw := weight_le s v
  omega

theorem domination_lower (s : Nat → Bool) (hd : TwoDominating s) : 24 ≤ cardinal s := by
  have h0 := forced_leaf s hd 0 (by decide)
  have h1 := forced_leaf s hd 1 (by decide)
  have h2 := forced_leaf s hd 2 (by decide)
  have h3 := forced_leaf s hd 3 (by decide)
  have h4 := forced_leaf s hd 4 (by decide)
  have h5 := forced_leaf s hd 5 (by decide)
  have h6 := forced_leaf s hd 6 (by decide)
  have h7 := forced_leaf s hd 7 (by decide)
  have h8 := forced_leaf s hd 8 (by decide)
  have h9 := forced_leaf s hd 9 (by decide)
  have h10 := forced_leaf s hd 10 (by decide)
  have h11 := forced_leaf s hd 11 (by decide)
  have h12 := forced_leaf s hd 12 (by decide)
  have h13 := forced_leaf s hd 13 (by decide)
  have hA := gadget1_lower s hd
  have hB := gadget2_lower s hd
  have hvs : vertices = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] := rfl
  unfold cardinal
  rw [hvs]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
  omega

def witness (v : Nat) : Bool := v < 14 || ([15,16,17,21,22,24,25,26,30,31] : List Nat).contains v

theorem witness_valid : TwoDominating witness ∧ cardinal witness = 24 := by
  unfold TwoDominating
  decide

-- Explicit cardinality formulation of the matching number and domination number.
def ExactMatchingNumber (W : List Nat) (k : Nat) : Prop :=
  (∀ m, MatchingOn W m → m.length ≤ k) ∧ (∃ m, MatchingOn W m ∧ m.length = k)
def ExactTwoDominationNumber (k : Nat) : Prop :=
  (∀ s, TwoDominating s → k ≤ cardinal s) ∧ (∃ s, TwoDominating s ∧ cardinal s = k)

theorem gamma2_exact : ExactTwoDominationNumber 24 := ⟨domination_lower, ⟨witness, witness_valid⟩⟩
theorem mu_H_exact : ExactMatchingNumber H 9 := ⟨matching_H_upper, ⟨matching9, matching9_valid⟩⟩
theorem mu_B_exact : ExactMatchingNumber B 0 := by
  constructor
  · intro m hm
    rw [matching_B_zero m hm]
    omega
  · exact ⟨[], by unfold MatchingOn endpoints; decide, rfl⟩

-- The formal statement below combines all graph hypotheses, the exact smallest
-- modal degree and minimum degree, the two exact matching numbers and the exact
-- two-domination number. H and B were computed directly from the graph.
theorem counterexample395a :
    vertices.Nodup ∧ vertices.length > 2 ∧
    (∀ v ∈ vertices, (neighbors v).Nodup ∧ ¬ Adj v v ∧ (∀ u ∈ neighbors v, u ∈ vertices)) ∧
    (∀ u ∈ vertices, ∀ v ∈ vertices, Adj u v ↔ Adj v u) ∧
    (∀ u ∈ vertices, ∀ v ∈ vertices, Reach u v) ∧
    ((∀ v ∈ vertices, 1 ≤ degree v) ∧ degree 0 = 1) ∧
    IsSmallestMode 1 ∧ ExactTwoDominationNumber 24 ∧
    ExactMatchingNumber H 9 ∧ ExactMatchingNumber B 0 ∧
    24 > (degreeClass 1).length + 9 + 0 := by
  exact ⟨vertices_nodup, by decide, graph_simple, graph_symmetric, graph_connected,
    min_degree, smallest_mode, gamma2_exact, mu_H_exact, mu_B_exact, by decide⟩

-- Explicit equivalence to the outside-set definition, using actual cardinalities.
theorem twoDominating_iff (s : Nat → Bool) : TwoDominating s ↔
    (∀ v ∈ vertices, s v = false → 2 ≤ ((neighbors v).filter s).length) := by
  constructor
  · intro h v hv hs
    rw [← neighbor_count_eq]
    exact h v hv (by simp [weight, hs])
  · intro h v hv hw
    rw [neighbor_count_eq]
    apply h v hv
    cases hs : s v <;> simp [weight, hs] at hw ⊢

theorem no_claimed_small_set : ¬ ∃ s : Nat → Bool,
    TwoDominating s ∧ (vertices.filter s).length ≤ (degreeClass 1).length + 9 + 0 := by
  rintro ⟨s, hs, hc⟩
  have hl := domination_lower s hs
  rw [cardinal_eq] at hl
  have hr : (degreeClass 1).length + 9 + 0 = 23 := by decide
  omega

#print axioms counterexample395a
#print axioms twoDominating_iff
#print axioms no_claimed_small_set
end Wowii395a110
