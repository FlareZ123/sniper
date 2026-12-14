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

#print axioms allOnesGramQuadratic_formula
#print axioms psd_clique_multiplicity_bound

end UniversalMergerMultiplicity8
