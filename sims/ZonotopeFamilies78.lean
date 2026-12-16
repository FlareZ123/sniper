import Std

/-- In a fixed pair of lattice directions, the determinant contributes one
    positive common coefficient to every tile area. A narrow area window then
    forces the integer lengths in either one direction family to agree. -/
theorem equal_family_segments_of_area_window
    {A D n C a a' b : Nat}
    (hn : 0 < n)
    (hDn : D * n < A)
    (ha : a ≤ n)
    (hlo : A ≤ C * a * b) (hhi : C * a * b ≤ A + D)
    (hlo' : A ≤ C * a' * b) (hhi' : C * a' * b ≤ A + D) :
    a = a' := by
  have hlo1 : A ≤ (C * b) * a := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hlo
  have hhi1 : (C * b) * a ≤ A + D := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hhi
  have hlo2 : A ≤ (C * b) * a' := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hlo'
  have hhi2 : (C * b) * a' ≤ A + D := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hhi'
  have hmul : (C * b) * a ≤ (C * b) * n := Nat.mul_le_mul_left (C * b) ha
  have hDn' : D * n < (C * b) * n := by omega
  have hCb : D < C * b := (Nat.mul_lt_mul_right hn).mp (by simpa [Nat.mul_assoc] using hDn')
  by_cases heq : a = a'
  · exact heq
  · by_cases hab : a ≤ a'
    · have hgap : 1 ≤ a' - a := by omega
      have hdiff : (C * b) * a' - (C * b) * a ≤ D := by omega
      have hsub : (C * b) * (a' - a) = (C * b) * a' - (C * b) * a :=
        Nat.mul_sub_left_distrib (C * b) a' a
      have hle : C * b ≤ (C * b) * (a' - a) := by
        simpa using Nat.mul_le_mul_left (C * b) hgap
      omega
    · have hgap : 1 ≤ a - a' := by omega
      have hdiff : (C * b) * a - (C * b) * a' ≤ D := by omega
      have hsub : (C * b) * (a - a') = (C * b) * a - (C * b) * a' :=
        Nat.mul_sub_left_distrib (C * b) a a'
      have hle : C * b ≤ (C * b) * (a - a') := by
        simpa using Nat.mul_le_mul_left (C * b) hgap
      omega

/-- Exact triangular-lattice arithmetic for the counterexample in the review:
    the three pairwise determinants are 1, 3, 5 and all three fine tile areas
    are 30, although the side-length pairs differ. -/
def triDet (u v : Int × Int) : Int := u.1 * v.2 - u.2 * v.1

def triNormSq (u : Nat × Nat) : Nat := u.1^2 + u.1 * u.2 + u.2^2

theorem review_counterexample_determinants :
    triDet (1, 0) (0, 1) = 1 ∧
    triDet (0, 1) (3, 5) = -3 ∧
    triDet (3, 5) (1, 0) = -5 := by
  simp [triDet]

theorem review_counterexample_lengths : triNormSq (3, 5) = 49 := by
  rfl

theorem review_counterexample_equal_areas :
    2 * 1 * 3 * 5 = 30 ∧
    2 * 3 * 5 * 1 = 30 ∧
    2 * 5 * 1 * 3 = 30 := by
  omega

#print axioms equal_family_segments_of_area_window
#print axioms review_counterexample_determinants
#print axioms review_counterexample_lengths
#print axioms review_counterexample_equal_areas


/-- Two edge-adjacent triangular-lattice parallelograms whose areas lie in
    the same narrow window have equal lengths on their nonshared sides. -/
theorem adjacent_parallelogram_other_sides_equal
    {A D n ell x y : Nat}
    (hn : 0 < n)
    (hDn : D * n < A)
    (hx : x ≤ n)
    (hlo : A ≤ 2 * ell * x) (hhi : 2 * ell * x ≤ A + D)
    (hlo' : A ≤ 2 * ell * y) (hhi' : 2 * ell * y ≤ A + D) :
    x = y := by
  have h := equal_family_segments_of_area_window
    (A := A) (D := D) (n := n) (C := 2 * ell) (a := x) (a' := y) (b := 1)
    hn hDn hx (by simpa using hlo) (by simpa using hhi)
    (by simpa using hlo') (by simpa using hhi')
  exact h

#print axioms adjacent_parallelogram_other_sides_equal
