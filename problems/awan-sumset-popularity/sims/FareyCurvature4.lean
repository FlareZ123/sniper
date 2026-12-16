import Std

namespace FareyCurvature4

-- Six times the cubic binomial polynomial and its exact integer truncation.
def poly (s : Int) : Int := (s+1)*(s+2)*(s+3)
def trunc (s : Int) : Int := if 0 ≤ s then poly s else 0

-- Twice the t^2 coefficient of poly(s+b*t), equivalently its exact central difference.
theorem cubic_central (s b : Int) :
    poly (s+b) - 2*poly s + poly (s-b) = 6*b*b*(s+2) := by
  simp [poly]
  grind

-- At an integer center, the shifted cutoff m<h+3/2 is equivalent to s>=-1.
-- The selected branch agrees with the literal truncated cubic at s-1,s,s+1.
theorem selected_center (s a : Int) (ha : -1 ≤ a ∧ a ≤ 1) :
    (if -1 ≤ s then poly (s+a) else 0) = trunc (s+a) := by
  by_cases hs : -1 ≤ s
  · simp [hs, trunc]
    intro hneg
    have hh : s+a=-1 ∨ s+a=-2 := by omega
    rcases hh with hh | hh <;> simp [poly, hh]
  · simp [hs, trunc]
    intro hnonneg
    omega

-- The central second difference is nonnegative, and exactly the shifted ramp.
theorem truncated_central (s : Int) :
    trunc (s+1) - 2*trunc s + trunc (s-1) = 6*max 0 (s+2) := by
  have h1 := selected_center s 1 (by omega)
  have h0 := selected_center s 0 (by omega)
  have hm := selected_center s (-1) (by omega)
  simp only [Int.add_zero] at h0
  simp only [Int.add_neg_eq_sub] at hm
  rw [← h1, ← h0, ← hm]
  by_cases hs : -1 ≤ s
  · simp [hs, cubic_central, Int.max_eq_right (by omega : 0 ≤ s+2)]
  · simp [hs, Int.max_eq_left (by omega : s+2 ≤ 0)]

-- A slope b multiplies cubic curvature by b^2.
theorem selected_slope_curvature (s b : Int) :
    (if -1 ≤ s then poly (s+b)-2*poly s+poly (s-b) else 0)
      = b*b*(trunc (s+1)-2*trunc s+trunc (s-1)) := by
  rw [truncated_central]
  by_cases hs : -1 ≤ s
  · simp [hs, cubic_central, Int.max_eq_right (by omega : 0 ≤ s+2)]
    grind
  · simp [hs, Int.max_eq_left (by omega : s+2 ≤ 0)]

-- Literal count along a row, with the other coordinates having total z.
def rowCount (N z : Int) : Int := max 0 (N-z+1)

theorem rowCount_central (N z : Int) :
    rowCount (N+1) z - 2*rowCount N z + rowCount (N-1) z
      = if z=N+1 then 1 else 0 := by
  simp only [rowCount]
  by_cases h : z=N+1
  · simp [h]; omega
  · by_cases hlo : z≤N
    · simp [h, Int.max_eq_right (by omega : 0≤N+1-z+1),
        Int.max_eq_right (by omega : 0≤N-z+1), Int.max_eq_right (by omega : 0≤N-1-z+1)]
      omega
    · simp [h, Int.max_eq_left (by omega : N+1-z+1≤0),
        Int.max_eq_left (by omega : N-z+1≤0), Int.max_eq_left (by omega : N-1-z+1≤0)]

-- Summing over any literal finite row-slice region: exactly the top-slice count.
def rows (N : Int) (zs : List Int) : Int := (zs.map (rowCount N)).sum

def topSlice (N : Int) (zs : List Int) : Int :=
    (zs.map (fun z => if z=N+1 then (1:Int) else 0)).sum

theorem rows_central (N : Int) (zs : List Int) :
    rows (N+1) zs - 2*rows N zs + rows (N-1) zs = topSlice N zs := by
  induction zs with
  | nil => simp [rows,topSlice]
  | cons z zs ih =>
    have hz := rowCount_central N z
    simp only [rows,topSlice,List.map_cons,List.sum_cons] at ih ⊢
    omega

theorem topSlice_nonneg (N : Int) (zs : List Int) : 0 ≤ topSlice N zs := by
  induction zs with
  | nil => simp [topSlice]
  | cons z zs ih =>
    simp only [topSlice,List.map_cons,List.sum_cons] at ih ⊢
    split <;> omega

theorem topSlice_pos (N : Int) (zs : List Int) (h : N+1 ∈ zs) : 0 < topSlice N zs := by
  induction zs with
  | nil => simp at h
  | cons z zs ih =>
    simp only [List.mem_cons] at h
    have hn := topSlice_nonneg N zs
    simp only [topSlice,List.map_cons,List.sum_cons] at hn ⊢
    rcases h with h | h
    · simp [← h]; omega
    · have hp := ih h
      simp only [topSlice] at hp
      split <;> omega

#print axioms cubic_central
#print axioms selected_center
#print axioms truncated_central
#print axioms selected_slope_curvature
#print axioms rowCount_central
#print axioms rows_central
#print axioms topSlice_nonneg
#print axioms topSlice_pos

end FareyCurvature4
