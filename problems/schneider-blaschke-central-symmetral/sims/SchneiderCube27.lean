import Std

namespace SchneiderCube27

/-- The arithmetic obstruction at a vertex of an odd-coordinate cube slice.
    If n=2m saturated coordinates have k upper signs, then its signed
    imbalance 2k-2m is even. A free coordinate in the shifted interval
    forces k=m when the total shift has absolute value < one.
    The scaled shift is T/D with D>0. -/
theorem balanced_signs (m k : Int) (D T : Int)
    (hD : 0 < D) (hT1 : -D < T) (hT2 : T < D)
    (h1 : -D ≤ (2*k-2*m)*D + T)
    (h2 : (2*k-2*m)*D + T ≤ D) : k = m := by
  by_cases h : k = m
  · exact h
  · have hcase : k ≥ m+1 ∨ m ≥ k+1 := by omega
    rcases hcase with hk | hk
    · have hpos : 0 ≤ (2*k-2*m-2)*D := Int.mul_nonneg (by omega) (by omega)
      have he : (2*k-2*m-2)*D = (2*k-2*m)*D - 2*D := by
        simp [Int.sub_mul]
      rw [he] at hpos
      omega
    · have hpos : 0 ≤ (2*m-2*k-2)*D := Int.mul_nonneg (by omega) (by omega)
      have he : (2*m-2*k-2)*D = -( (2*k-2*m)*D) - 2*D := by
        simp [Int.sub_mul]
        omega
      rw [he] at hpos
      omega

/-- Coordinates of a vertex in dimension four, with tenfold scaling and
    t=1/10: four saturated coordinates plus or minus 10, one free coordinate 0.
    Translate saturated entries by +1, replace free by -4. -/
def val (v : Fin 3) : Int := (v.val : Int)*10-10
def zeroCount (v : Fin 3) : Int := if v.val = 1 then 1 else 0
def shift (v : Fin 3) : Int := val v+1-5*zeroCount v
def reflShift (v : Fin 3) : Int := -val v+1-5*zeroCount v

def inK (x : Int) : Prop := -9 ≤ x ∧ x ≤ 11

theorem coord_admissible (v : Fin 3) : inK (shift v) ∧ inK (reflShift v) := by
  have hv : v.val < 3 := v.isLt
  unfold inK shift reflShift val zeroCount
  split <;> omega

theorem coord_difference (v : Fin 3) : shift v-reflShift v=2*val v := by
  unfold shift reflShift
  omega

/-- Exact, exhaustive coordinate certificate: every balanced vertex of D
    is the half-difference of two admissible K vertices. -/
theorem all_four_dimensional_vertices (a b c d e : Fin 3)
    (hz : zeroCount a+zeroCount b+zeroCount c+zeroCount d+zeroCount e = 1)
    (hs : val a+val b+val c+val d+val e = 0) :
    (inK (shift a) ∧ inK (shift b) ∧ inK (shift c) ∧ inK (shift d) ∧ inK (shift e)) ∧
    (inK (reflShift a) ∧ inK (reflShift b) ∧ inK (reflShift c) ∧ inK (reflShift d) ∧ inK (reflShift e)) ∧
    (shift a+shift b+shift c+shift d+shift e = 0) ∧
    (reflShift a+reflShift b+reflShift c+reflShift d+reflShift e = 0) ∧
    (shift a-reflShift a=2*val a) ∧
    (shift b-reflShift b=2*val b) ∧
    (shift c-reflShift c=2*val c) ∧
    (shift d-reflShift d=2*val d) ∧
    (shift e-reflShift e=2*val e) := by
  refine ⟨⟨(coord_admissible a).1,(coord_admissible b).1,(coord_admissible c).1,(coord_admissible d).1,(coord_admissible e).1⟩,
          ⟨(coord_admissible a).2,(coord_admissible b).2,(coord_admissible c).2,(coord_admissible d).2,(coord_admissible e).2⟩,
          ?_, ?_, coord_difference a, coord_difference b, coord_difference c, coord_difference d, coord_difference e⟩
  · unfold shift; omega
  · unfold reflShift; omega

/-- Every admissible difference lies in twice the unshifted interval. -/
theorem difference_bound (x y : Int) (hx : inK x) (hy : inK y) :
    -20 ≤ x-y ∧ x-y ≤ 20 := by
  unfold inK at hx hy
  omega

/-- Two ordered extrema determine each coordinate of a possible
    central symmetry center; the sum-zero hyperplane is incompatible. -/
theorem impossible_center (c1 c2 c3 c4 c5 : Int)
    (hc1 : 2*c1 = 11 + (-9)) (hc2 : 2*c2 = 11 + (-9))
    (hc3 : 2*c3 = 11 + (-9)) (hc4 : 2*c4 = 11 + (-9))
    (hc5 : 2*c5 = 11 + (-9)) : c1+c2+c3+c4+c5 ≠ 0 := by omega

/-- At t=1/10, the upper/lower facet section parameters are 5/4 and 7/4.
    Their 3-volume is (8/3)(s^3 - 4(s-1)^3). -/
def facetNum (k : Int) : Int := k*k*k-4*(k-4)*(k-4)*(k-4)

/-- For s=k/4 the actual area has the same positive factor 1/24.
    The ratio of the central facet area to the average shifted facet area
    is therefore 2*facetNum 6 / (facetNum 5 + facetNum 7) = 92/89. -/
theorem exact_projection_ratio :
    2*facetNum 6*89 = 92*(facetNum 5+facetNum 7) := by decide

theorem exact_ratio_gt_one : 0 < facetNum 5+facetNum 7 ∧
    facetNum 5+facetNum 7 < 2*facetNum 6 := by decide

#print axioms balanced_signs
#print axioms coord_admissible
#print axioms coord_difference
#print axioms all_four_dimensional_vertices
#print axioms difference_bound
#print axioms impossible_center
#print axioms exact_projection_ratio
#print axioms exact_ratio_gt_one

end SchneiderCube27
