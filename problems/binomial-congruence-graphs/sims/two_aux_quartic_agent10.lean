import Lean
set_option linter.unusedVariables false

-- All coordinates scaled to integers: two right/left endpoint certificates.
theorem right_bin_nonedge (l1 r1 l2 r2 x1 x2 R : Int)
    (h1 : l1 ≤ x1) (h2 : x1 ≤ r1) (h3 : l2 ≤ x2)
    (h4 : x2 ≤ r2) (h5 : x1 ≤ x2) (h6 : x2 ≤ R)
    (h7 : R ≤ r1) : l1 ≤ x2 ∧ x2 ≤ r1 := by omega

theorem left_bin_nonedge (l1 r1 l2 r2 x1 x2 L : Int)
    (h1 : l1 ≤ x1) (h2 : x1 ≤ r1) (h3 : l2 ≤ x2)
    (h4 : x2 ≤ r2) (h5 : x1 ≤ x2) (h6 : L ≤ x1)
    (h7 : l2 ≤ L) : l2 ≤ x1 ∧ x1 ≤ r2 := by omega

-- Uniqueness of representatives of a residue in an interval of width m.
theorem same_increment (m d e j : Int)
    (hm : 0 < m) (hd1 : -m < 2*d) (hd2 : 2*d < m)
    (he1 : -m < 2*e) (he2 : 2*e < m)
    (hmod : d-e = m*j) : d=e := by
  by_cases hj : j = 0
  · simp [hj] at hmod
    omega
  · have hh : j ≥ 1 ∨ j ≤ -1 := by omega
    rcases hh with h | h
    · have h' : 0 ≤ m*(j-1) := Int.mul_nonneg (by omega) (by omega)
      rw [Int.mul_sub, Int.mul_one, ← hmod] at h'
      omega
    · have h' : m*(j+1) ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      rw [Int.mul_add, Int.mul_one, ← hmod] at h'
      omega

-- If two finite nonempty positive-integer cutoff sets coincide, their
-- cutoffs differ by strictly less than the step; here s is the last index.
theorem cutoff_close (u L1 L2 su : Int)
    (hu : 0 < u) (h1 : su < L1) (h2 : su < L2)
    (h3 : L1 ≤ su+u) (h4 : L2 ≤ su+u) :
    -u < L1-L2 ∧ L1-L2 < u := by omega

-- The two modular representatives above the diagonal residue force
-- a nonwrapped first and wrapped second representative.
theorem wrap_choice (m U z y1 y2 : Int)
    (hm : 0 < m) (hU : 0 ≤ U ∧ U < m) (hz : 0 ≤ z ∧ z < m)
    (h1 : y1 = U+z ∨ y1 = U+z-m)
    (h2 : y2 = U-z ∨ y2 = U-z+m)
    (hy1 : U < y1) (hy2 : U < y2) : y1-y2 = 2*z-m := by omega

-- Elementary AM-GM in the form needed for the positive slopes.
theorem amgm_int (x y : Int) : 4*x*y ≤ (x+y)*(x+y) := by
  have h : 0 ≤ (x-y)*(x-y) := by
    by_cases hz : 0 ≤ x-y
    · exact Int.mul_nonneg hz hz
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul] at h ⊢
  rw [Int.mul_comm y x] at h ⊢
  rw [Int.mul_assoc]
  omega
