import Std

namespace DirectionalComplement14

/-- The 12Q² budget and D≥9Q imply 3r(eta j)<4Q. -/
theorem budget_of_D
    (r q d w : Nat)
    (hq : 0 < q) (hD : 9 * q <= d)
    (hbudget : d * r * w < 12 * q * q) :
    r * (3 * w) < 4 * q := by
  have hmul : 9 * q * r * w <= d * r * w := by
    calc
      9 * q * r * w = (9 * q) * (r * w) := by simp [Nat.mul_assoc]
      _ <= d * (r * w) := Nat.mul_le_mul_right (r * w) hD
      _ = d * r * w := by simp [Nat.mul_assoc]
  have hchain : 9 * q * r * w < 12 * q * q :=
    Nat.lt_of_le_of_lt hmul hbudget
  have hcancel : 9 * r * w < 12 * q := by
    apply (Nat.mul_lt_mul_left hq).1
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hchain
  have hcancel' : 9 * (r * w) < 12 * q := by
    simpa [Nat.mul_assoc] using hcancel
  have h3mul : 3 * (3 * (r * w)) < 3 * (4 * q) := by
    calc
      3 * (3 * (r * w)) = 9 * (r * w) := by omega
      _ < 12 * q := hcancel'
      _ = 3 * (4 * q) := by omega
  have hdiv3 : 3 * (r * w) < 4 * q :=
    (Nat.mul_lt_mul_left (by omega : 0 < 3)).1 h3mul
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hdiv3

/-- If the complementary factor divides the linear resonance error, it is O(r). -/
theorem opposite_factor_linear_bound
    (r q ell w q2 : Nat)
    (hr : 0 < r) (hqLower : 50 * r <= q) (hqUpper : q <= r * r)
    (hellPos : 0 < ell) (hellResidue : ell * q < r * r)
    (hwPos : 0 < w)
    (budget : r * (3 * w) < 4 * q)
    (hdiv : q2 ∣ 8 * r - ell - 2 * w) :
    q2 <= 8 * r - 3 := by
  have hEllMul : ell * (50 * r) < r * r := by
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left ell hqLower) hellResidue
  have hEllMul' : r * (50 * ell) < r * r := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hEllMul
  have hEll : 50 * ell < r := (Nat.mul_lt_mul_left hr).1 hEllMul'
  have h4q : 4 * q <= r * (4 * r) := by
    calc
      4 * q <= 4 * (r * r) := Nat.mul_le_mul_left 4 hqUpper
      _ = r * (4 * r) := by simp [Nat.mul_assoc, Nat.mul_comm]
  have h3mul : r * (3 * w) < r * (4 * r) := Nat.lt_of_lt_of_le budget h4q
  have h3 : 3 * w < 4 * r := (Nat.mul_lt_mul_left hr).1 h3mul
  have h6 : 6 * w < 8 * r := by
    have htmp : 2 * (3 * w) < 2 * (4 * r) :=
      Nat.mul_lt_mul_of_pos_left h3 (by omega)
    calc
      6 * w = 2 * (3 * w) := by omega
      _ < 2 * (4 * r) := htmp
      _ = 8 * r := by omega
  let M := 8 * r - ell - 2 * w
  have hM : M + ell + 2 * w = 8 * r := by
    dsimp [M]
    omega
  have h150Ell : 150 * ell < 3 * r := by
    have htmp := Nat.mul_lt_mul_of_pos_left hEll (by omega : 0 < 3)
    omega
  have h300w : 150 * (2 * w) < 400 * r := by
    have htmp : 50 * (6 * w) < 50 * (8 * r) :=
      Nat.mul_lt_mul_of_pos_left h6 (by omega)
    calc
      150 * (2 * w) = 50 * (6 * w) := by omega
      _ < 50 * (8 * r) := htmp
      _ = 400 * r := by omega
  have hLowerM : 797 * r < 150 * M := by omega
  have hMpos : 0 < M := by omega
  have hsmall : 3 <= ell + 2 * w := by omega
  have hMupper : M <= 8 * r - 3 := by omega
  have hdivM : q2 ∣ M := by simpa [M] using hdiv
  have hq2M : q2 <= M := Nat.le_of_dvd hMpos hdivM
  omega

/-- The deletion-oriented factor is therefore at least seven. -/
theorem primary_factor_at_least_seven
    (r q q1 q2 : Nat)
    (hr : 0 < r) (hqLower : 50 * r <= q)
    (hq2 : q2 <= 8 * r - 3) (hfactor : q1 * q2 = q) :
    7 <= q1 := by
  have h6 : 6 * q2 < q := by
    have hmul : 6 * q2 <= 6 * (8 * r - 3) := Nat.mul_le_mul_left 6 hq2
    omega
  by_cases h : 7 <= q1
  · exact h
  · have hq1 : q1 <= 6 := by omega
    have hmul : q1 * q2 <= 6 * q2 := Nat.mul_le_mul_right q2 hq1
    rw [hfactor] at hmul
    omega

end DirectionalComplement14
