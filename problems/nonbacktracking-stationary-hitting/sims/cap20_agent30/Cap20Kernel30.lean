import Lean

namespace Cap20Kernel30

/-- A list of positive excess parts has at most its total excess many parts. -/
theorem branchCount_le_excess (parts : List Nat) (h : ∀ x ∈ parts, 1 ≤ x) :
    parts.length ≤ parts.sum := by
  induction parts with
  | nil => simp
  | cons a xs ih =>
      have ha : 1 ≤ a := h a (by simp)
      have hx : ∀ x ∈ xs, 1 ≤ x := by
        intro x hx
        exact h x (by simp [hx])
      have hxs := ih hx
      simp only [List.length_cons, List.sum_cons]
      omega

/-- For branch degrees at least three, every degree-minus-two is a positive
    excess part; the branch count is bounded by the total kernel excess. -/
theorem kernel_branch_count_le_excess (degrees : List Nat)
    (hdeg : ∀ d ∈ degrees, 3 ≤ d) :
    degrees.length ≤ (degrees.map (fun d => d - 2)).sum := by
  have hpos : ∀ x ∈ degrees.map (fun d => d - 2), 1 ≤ x := by
    intro x hx
    rcases List.mem_map.mp hx with ⟨d, hd, rfl⟩
    have := hdeg d hd
    omega
  have hparts := branchCount_le_excess (degrees.map (fun d => d - 2)) hpos
  simpa using hparts

theorem excess_parts_eq_degree_sum_sub (degrees : List Nat)
    (hdeg : ∀ d ∈ degrees, 2 ≤ d) :
    (degrees.map (fun d => d - 2)).sum + 2 * degrees.length = degrees.sum := by
  induction degrees with
  | nil => simp
  | cons d ds ih =>
      have hd : 2 ≤ d := hdeg d (by simp)
      have htail : ∀ x ∈ ds, 2 ≤ x := by
        intro x hx
        exact hdeg x (by simp [hx])
      have ht := ih htail
      simp only [List.map_cons, List.sum_cons, List.length_cons, List.sum_cons]
      omega

theorem kernel_branch_count_le_edge_excess (degrees : List Nat) (m : Nat)
    (hdeg : ∀ d ∈ degrees, 3 ≤ d)
    (hsum : degrees.sum = 2 * m) :
    degrees.length ≤ 2 * m - 2 * degrees.length := by
  have heq := excess_parts_eq_degree_sum_sub degrees (by
    intro d hd
    have := hdeg d hd
    omega)
  have hpos := kernel_branch_count_le_excess degrees hdeg
  omega

theorem list_sum_ge_three_len (degrees : List Nat)
    (hdeg : ∀ d ∈ degrees, 3 ≤ d) :
    3 * degrees.length ≤ degrees.sum := by
  induction degrees with
  | nil => simp
  | cons d ds ih =>
      have hd : 3 ≤ d := hdeg d (by simp)
      have htail : ∀ x ∈ ds, 3 ≤ x := by
        intro x hx
        exact hdeg x (by simp [hx])
      have ht := ih htail
      calc
        3 * (d :: ds).length = 3 + 3 * ds.length := by simp; omega
        _ ≤ 3 + ds.sum := Nat.add_le_add_left ht 3
        _ ≤ d + ds.sum := Nat.add_le_add_right hd ds.sum
        _ = (d :: ds).sum := by simp

theorem kernel_branch_count_le_two_thirds_edges (degrees : List Nat) (m : Nat)
    (hdeg : ∀ d ∈ degrees, 3 ≤ d)
    (hsum : degrees.sum = 2 * m) :
    3 * degrees.length ≤ 2 * m := by
  have hsumLower := list_sum_ge_three_len degrees hdeg
  omega

theorem kernel_branch_vertices_le_edges (degrees : List Nat) (m : Nat)
    (hdeg : ∀ d ∈ degrees, 3 ≤ d)
    (hsum : degrees.sum = 2 * m) : degrees.length ≤ m := by
  have h := kernel_branch_count_le_two_thirds_edges degrees m hdeg hsum
  omega

/-- Subdividing each of m kernel edges by t internal vertices adds t edges
    and t vertices, preserving the component excess. -/
theorem subdivision_excess_identity (m b t : Nat) (hb : b ≤ m) :
    2 * (m + t) = 2 * (b + t) + 2 * (m - b) := by
  omega

/-- A component with excess 2e-2v has even excess. -/
theorem component_excess_even (e v h : Nat)
    (hdef : 2 * e = 2 * v + h) : ∃ q, h = 2 * q := by
  refine ⟨e - v, ?_⟩
  omega

/-- The rooted 11-shore deletion has total component defect K-c0. -/
theorem rooted_total_defect (k K c0 e r : Nat)
    (hedges : 2 * e + 2 * c0 = 10 + k + K)
    (hred : r + k = 10 + c0) :
    2 * e + r + c0 = 20 + K := by
  omega

theorem rooted_B_budget (k c0 B : Nat)
    (hroot : B + c0 = k) (hk : k ≤ 6) : B ≤ 6 := by
  omega

theorem rooted_component_R_budget (v r B : Nat)
    (hvertices : v ≤ r + B) (hB : B ≤ 6) : max 0 (v - 6) ≤ r := by
  omega

/-- The rooted component defect and R-budget give the exact edge cutoff. -/
theorem rooted_component_edge_bound (v e r K : Nat)
    (hdefect : 2 * e + r ≤ K + 2 * v)
    (hr : max 0 (v - 6) ≤ r) :
    e ≤ v + (K - max 0 (v - 6)) / 2 := by
  omega

theorem positive_even_excess_cases (h : Nat)
    (hpos : 0 < h) (hbound : h ≤ 6)
    (heven : ∃ q, h = 2 * q) : h = 2 ∨ h = 4 ∨ h = 6 := by
  rcases heven with ⟨q, hq⟩
  omega

end Cap20Kernel30
