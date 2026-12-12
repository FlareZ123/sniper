import Mathlib

abbrev V3 := Fin 3 → ℝ

def v3 (x y z : ℝ) : V3 := fun i =>
  if i.val = 0 then x else if i.val = 1 then y else z

/-- The six vertices of the column-2 common facet, in coordinates
    (X,Y,Z) = (4 x_0, 7 x_1, 3 x_5). -/
def pos (i : Fin 6) : V3 :=
  if i.val = 0 then v3 1 0 0 else
  if i.val = 1 then v3 0 0 1 else
  if i.val = 2 then v3 0 0 0 else
  if i.val = 3 then v3 1 0 (3/4 : ℝ) else
  if i.val = 4 then v3 0 1 (3/7 : ℝ) else
  v3 0 1 (9/7 : ℝ)

/-- A nonhomothetic map constant on each of the two triangular faces. -/
def phi (i : Fin 6) : V3 :=
  if i.val = 0 then 0 else
  if i.val = 1 then v3 0 0 1 else
  if i.val = 2 then 0 else
  if i.val = 3 then v3 0 0 1 else
  if i.val = 4 then 0 else
  v3 0 0 1

/-- Edges of the triangular-prism realization:
    two triangles and the three connecting edges. -/
def prismEdges : Finset (Fin 6 × Fin 6) :=
  {(0,2), (2,4), (4,0), (1,3), (3,5), (5,1), (2,1), (0,3), (4,5)}

def EdgeParallelOnIndices (f : Fin 6 → V3) : Prop :=
  ∀ i j, (i,j) ∈ prismEdges →
    ∃ a : ℝ, f i - f j = a • (pos i - pos j)

/-- The displayed map is edge-parallel on all nine edges. -/
theorem commonFacet_map_edge_parallel : EdgeParallelOnIndices phi := by
  intro i j hij
  simp [prismEdges] at hij
  rcases hij with h | h | h | h | h | h | h | h | h
  all_goals
    rcases h with ⟨rfl, rfl⟩
  · exact ⟨0, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨0, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨0, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨0, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨0, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨0, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨1, by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨(4/3 : ℝ), by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  · exact ⟨(7/6 : ℝ), by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]

/-- The edge-parallel map is not a homothety plus translation. -/
theorem commonFacet_map_not_homothetic :
    ¬ ∃ a : ℝ, ∃ t : V3, ∀ i, phi i = a • pos i + t := by
  rintro ⟨a, t, h⟩
  have h0 := h 0
  have h2 := h 2
  have hdiff : a • (pos 0 - pos 2) = 0 := by
    calc
      a • (pos 0 - pos 2) = (a • pos 0 + t) - (a • pos 2 + t) := by simp [smul_sub]
      _ = phi 0 - phi 2 := by rw [← h0, ← h2]
      _ = 0 := by ext k <;> fin_cases k <;> norm_num [phi, pos, v3]
  have ha : a = 0 := by
    have hk := congrFun hdiff ⟨0, by decide⟩
    norm_num [pos, v3] at hk
    linarith
  have ht : t = 0 := by
    rw [ha] at h0
    simp [phi] at h0
    exact h0.symm
  have h1 := h 1
  rw [ha, ht] at h1
  norm_num [phi, pos, v3] at h1
