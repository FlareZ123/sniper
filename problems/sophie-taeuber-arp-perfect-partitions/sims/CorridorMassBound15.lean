import Lean

namespace CorridorMassBound15

/-- The first bottom-row tile of a strict complete corridor has mass at least
    twice its initial bottom gap minus one. -/
theorem bottom_mass_ge_twice_gap_sub_one
    (K X q c : Int)
    (hc : 1 ≤ c) (hcq : c < q) (hcx : c ≤ X)
    (hm : K = 2*X*q-c*c) : 2*q-1 ≤ K := by
  have h2cq : (2:Int)*(c*q) = c*q+c*q := by omega
  have h2q : (2:Int)*q = q+q := by omega
  have hfactor : 2*c*q-c*c = 2*q-1 + (c-1)*(2*q-c-1) := by
    rw [Int.mul_assoc 2 c q, h2cq, h2q]
    simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.mul_one, Int.one_mul]
    omega
  have hprod : 0 ≤ (c-1)*(2*q-c-1) :=
    Int.mul_nonneg (by omega) (by omega)
  have hmul : c*q ≤ X*q := Int.mul_le_mul_of_nonneg_right hcx (by omega)
  have hmul2 : 2*c*q ≤ 2*X*q := by
    calc
      2*c*q = 2*(c*q) := by rw [Int.mul_assoc]
      _ ≤ 2*(X*q) := Int.mul_le_mul_of_nonneg_left hmul (by omega)
      _ = 2*X*q := by rw [Int.mul_assoc]
  rw [hm]
  omega

/-- A positive bottom gap that drops by at least one per complete column
    must start at least as large as the number of columns. -/
theorem decreasing_gap_ge_length
    (q : Nat → Int) (m : Nat)
    (hdec : ∀ i, i < m → q (i+1) ≤ q i - 1)
    (hend : 0 ≤ q m) : (m : Int) ≤ q 0 := by
  induction m generalizing q with
  | zero => omega
  | succ m ih =>
      have hfirst : q 1 ≤ q 0 - 1 := hdec 0 (by omega)
      have htail : (m : Int) ≤ q 1 :=
        ih (q := fun i => q (i+1))
          (fun i hi => hdec (i+1) (by omega)) hend
      omega

/-- If every tile in a complete reciprocal corridor has mass at most B,
    then its number of columns is at most (B+1)/2.  This weaker form allows
    the bottom cell to be a triangle. -/
theorem corridor_columns_le_max_mass
    (B : Int) (q : Nat → Int) (X c : Int) (m : Nat)
    (hdec : ∀ i, i < m → q (i+1) ≤ q i - 1)
    (hend : 0 ≤ q m)
    (hc : 1 ≤ c) (hcq : c < q 0) (hcx : c ≤ X)
    (hbottom : B = 2*X*q 0-c*c) :
    2*(m : Int)-1 ≤ B := by
  have hlen := decreasing_gap_ge_length q m hdec hend
  have hmass := bottom_mass_ge_twice_gap_sub_one B X (q 0) c hc hcq hcx hbottom
  omega

/-- A strict bottom pentagon has one additional positive side, improving
    the first-row mass bound by a factor of two. -/
theorem bottom_pentagon_mass_ge_four_gap_sub_one
    (K X q c : Int)
    (hc : 1 ≤ c) (hcq : c < q) (hcx : c < X)
    (hm : K = 2*X*q-c*c) : 4*q-1 ≤ K := by
  have hbase := bottom_mass_ge_twice_gap_sub_one (2*c*q-c*c) c q c hc hcq
    (by omega) rfl
  have hmul : 2*(c+1)*q ≤ 2*X*q := by
    have h1 : (c+1)*q ≤ X*q := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have h2 : 2*((c+1)*q) ≤ 2*(X*q) := Int.mul_le_mul_of_nonneg_left h1 (by omega)
    calc
      2*(c+1)*q = 2*((c+1)*q) := by rw [Int.mul_assoc]
      _ ≤ 2*(X*q) := h2
      _ = 2*X*q := by rw [Int.mul_assoc]
  have hexpand : 2*(c+1)*q = 2*c*q + 2*q := by
    calc
      2*(c+1)*q = 2*((c+1)*q) := by rw [Int.mul_assoc]
      _ = 2*(c*q+q) := by simp [Int.add_mul]
      _ = 2*(c*q)+2*q := by rw [Int.mul_add]
      _ = 2*c*q+2*q := by rw [Int.mul_assoc]
  have h2 : 2*c*q+2*q ≤ 2*X*q := by rw [← hexpand]; exact hmul
  have h3 : 2*c*q-c*c+2*q ≤ 2*X*q-c*c := by omega
  have h4 : 4*q-1 ≤ 2*c*q-c*c+2*q := by omega
  calc
    4*q-1 ≤ 2*c*q-c*c+2*q := h4
    _ ≤ 2*X*q-c*c := h3
    _ = K := by rw [hm]

/-- For a complete strict corridor, the bottom row consists of strict
    pentagons. Its first cell therefore forces B >= 4m-1, independently
    of the number of rows. -/
theorem strict_corridor_columns_le_max_mass
    (B : Int) (q : Nat → Int) (X c : Int) (m : Nat)
    (hdec : ∀ i, i < m → q (i+1) ≤ q i - 1)
    (hend : 0 ≤ q m)
    (hc : 1 ≤ c) (hcq : c < q 0) (hcx : c < X)
    (hbottom : B = 2*X*q 0-c*c) :
    4*(m : Int)-1 ≤ B := by
  have hlen := decreasing_gap_ge_length q m hdec hend
  have hmass := bottom_pentagon_mass_ge_four_gap_sub_one B X (q 0) c hc hcq hcx hbottom
  omega

end CorridorMassBound15
