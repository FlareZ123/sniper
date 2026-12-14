import Std

namespace UniversalMergerMultiplicity8

/-- The all-ones quadratic form of the q-by-q Gram matrix with diagonal m
    and every off-diagonal entry equal to -1. Adding a new row/column adds
    one diagonal m and 2q off-diagonal entries -1. -/
def allOnesGramQuadratic : Nat → Nat → Int
  | 0, _ => 0
  | q+1, m => allOnesGramQuadratic q m + (m : Int) - 2 * (q : Int)

theorem allOnesGramQuadratic_formula (q m : Nat) :
    allOnesGramQuadratic q m =
      (q : Int) * (m : Int) - (q : Int) * ((q - 1 : Nat) : Int) := by
  induction q with
  | zero => simp [allOnesGramQuadratic]
  | succ q ih =>
      simp only [allOnesGramQuadratic, ih, Nat.succ_sub_one, Int.natCast_succ]
      rw [Int.add_mul, Int.add_mul]
      have hmul : (q : Int) * ((q - 1 : Nat) : Int) =
          (q : Int) * (q : Int) - (q : Int) := by
        by_cases hq0 : q = 0
        · simp [hq0]
        · have hqpos : 1 ≤ q := Nat.one_le_iff_ne_zero.mpr hq0
          have hn : ((q - 1 : Nat) : Int) + 1 = (q : Int) :=
            congrArg Int.ofNat (Nat.sub_add_cancel hqpos)
          calc
            (q : Int) * ((q - 1 : Nat) : Int) =
                ((q : Int) * ((q - 1 : Nat) : Int) + (q : Int)) - (q : Int) := by omega
            _ = (q : Int) * (((q - 1 : Nat) : Int) + 1) - (q : Int) := by
              rw [Int.mul_add, Int.mul_one]
            _ = (q : Int) * (q : Int) - (q : Int) := by rw [hn]
      rw [hmul]
      omega

/-- Positive semidefiniteness of the Gram matrix implies nonnegativity of
    its all-ones quadratic form; this arithmetic lemma extracts the rank bound. -/
theorem psd_clique_multiplicity_bound (q m : Nat) (hq : 0 < q)
    (hpsd : 0 ≤ allOnesGramQuadratic q m) : q ≤ m + 1 := by
  rw [allOnesGramQuadratic_formula] at hpsd
  have hnat : q * (q - 1) ≤ q * m := by
    have hInt : (q : Int) * ((q - 1 : Nat) : Int) ≤ (q : Int) * (m : Int) := by omega
    exact (Int.ofNat_le).mp (by simpa using hInt)
  have hmul : q * q ≤ q * (m + 1) := by
    have h : q * (q - 1) + q ≤ q * m + q := Nat.add_le_add_right hnat q
    have hqsub : q - 1 + 1 = q := by omega
    calc
      q * q = q * (q - 1 + 1) := by rw [hqsub]
      _ = q * (q - 1) + q := by rw [Nat.mul_add, Nat.mul_one]
      _ ≤ q * m + q := h
      _ = q * (m + 1) := by rw [Nat.mul_add, Nat.mul_one]
  exact Nat.le_of_mul_le_mul_left hmul hq

/-- The trace-square identity and the multiplicity lower bounds imply the
    uniform quadratic bound on the four nonprincipal eigenvalues. The si are
    their nonnegative squares. -/
theorem spectral_energy_bound (q n mj m1 m2 m3 sj s1 s2 s3 : Nat)
    (hmj : q ≤ mj + 1)
    (hm1 : q ≤ m1) (hm2 : q ≤ m2) (hm3 : q ≤ m3)
    (henergy : mj * sj + m1 * s1 + m2 * s2 + m3 * s3 + sj = n * n) :
    q * (sj + s1 + s2 + s3) ≤ n * n := by
  have h0 : q * sj ≤ (mj + 1) * sj := Nat.mul_le_mul_right sj hmj
  have h1 : q * s1 ≤ m1 * s1 := Nat.mul_le_mul_right s1 hm1
  have h2 : q * s2 ≤ m2 * s2 := Nat.mul_le_mul_right s2 hm2
  have h3 : q * s3 ≤ m3 * s3 := Nat.mul_le_mul_right s3 hm3
  calc
    q * (sj + s1 + s2 + s3) = q * sj + q * s1 + q * s2 + q * s3 := by
      simp [Nat.mul_add, Nat.add_assoc]
    _ ≤ (mj + 1) * sj + m1 * s1 + m2 * s2 + m3 * s3 := by omega
    _ = n * n := by
      simpa [Nat.add_mul, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using henergy

/-- The four nonprincipal multiplicities sum to 2n-1. -/
theorem type_count_bound (q n mj m1 m2 m3 : Nat)
    (hmj : q ≤ mj + 1)
    (hm1 : q ≤ m1) (hm2 : q ≤ m2) (hm3 : q ≤ m3)
    (htotal : mj + m1 + m2 + m3 = 2 * n - 1) : 2 * q ≤ n := by
  omega

#print axioms allOnesGramQuadratic_formula
#print axioms psd_clique_multiplicity_bound

theorem divisor_le_of_pos (d x : Nat) (hd : 0 < d) (hx : 0 < x)
    (hdiv : d ∣ x) : d ≤ x := by
  rcases hdiv with ⟨k, hk⟩
  cases k with
  | zero => simp at hk; omega
  | succ k =>
      rw [Nat.mul_succ] at hk
      omega

/-- In a four-class type, the classes are {0,j} and three singletons.
    Divisibility of each class sum gives the stronger multiplicity bounds. -/
theorem four_class_multiplicity_bounds (N mj m1 m2 m3 : Nat)
    (hN : 0 < N)
    (hdivj : N ∣ mj + 1)
    (hdiv1 : N ∣ m1) (hdiv2 : N ∣ m2) (hdiv3 : N ∣ m3)
    (hm1 : 0 < m1) (hm2 : 0 < m2) (hm3 : 0 < m3) :
    N ≤ mj + 1 ∧ N ≤ m1 ∧ N ≤ m2 ∧ N ≤ m3 := by
  exact ⟨divisor_le_of_pos N (mj + 1) hN (by omega) hdivj,
    divisor_le_of_pos N m1 hN hm1 hdiv1,
    divisor_le_of_pos N m2 hN hm2 hdiv2,
    divisor_le_of_pos N m3 hN hm3 hdiv3⟩

end UniversalMergerMultiplicity8
