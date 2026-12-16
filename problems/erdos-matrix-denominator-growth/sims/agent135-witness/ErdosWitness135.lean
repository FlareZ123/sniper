import Std

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-!
Literal finite Erdős-matrix lower witnesses, independently checked for Agent135.

A matrix `M : Fin n → Fin n → Nat` represents the rational matrix M/d.
Natural entries assert nonnegativity.  `ScaledErdos d M` requires positive d,
every row and column sum d, and equality of its squared Frobenius numerator
with d times its maximum permutation diagonal numerator.  A permutation is
literally a list containing each member of Fin n exactly once, in row order.

All concrete checks use the kernel's ordinary `decide`, never native_decide.
The universal diagonal bound is proved from explicit row/column potentials,
not inferred from a finite unverified permutation search.
-/

namespace ErdosWitness135

abbrev Matrix (n : Nat) := Fin n → Fin n → Nat

def rowSum {n : Nat} (M : Matrix n) (i : Fin n) : Nat :=
  ((List.finRange n).map (M i)).sum

def colSum {n : Nat} (M : Matrix n) (j : Fin n) : Nat :=
  ((List.finRange n).map (fun i => M i j)).sum

def squareSum {n : Nat} (M : Matrix n) : Nat :=
  ((List.finRange n).map (fun i =>
    ((List.finRange n).map (fun j => M i j * M i j)).sum)).sum

def diagonal {n : Nat} (M : Matrix n) (p : List (Fin n)) : Nat :=
  ((List.finRange n).zipWith M p).sum

def IsPermutation {n : Nat} (p : List (Fin n)) : Prop :=
  p.Perm (List.finRange n)

def ScaledErdos {n : Nat} (d : Nat) (M : Matrix n) : Prop :=
  0 < d ∧ (∀ i, rowSum M i = d) ∧ (∀ j, colSum M j = d) ∧
  ∃ p : List (Fin n), IsPermutation p ∧
    (∀ q : List (Fin n), IsPermutation q → diagonal M q ≤ diagonal M p) ∧
    squareSum M = d * diagonal M p

-- Since M/d is nonnegative, these are exactly the integer-scaled equations
-- saying that the integer q clears every rational entry denominator.
def ClearsDenominators {n : Nat} (d : Nat) (M : Matrix n) (q : Nat) : Prop :=
  ∀ i j, d ∣ q * M i j

theorem zipWith_sum_le {α β : Type} (M : α → β → Nat)
    (a : α → Nat) (b : β → Nat)
    (h : ∀ i j, M i j ≤ a i + b j) (xs : List α) (ys : List β) :
    (xs.zipWith M ys).sum ≤ (xs.map a).sum + (ys.map b).sum := by
  induction xs generalizing ys with
  | nil => simp
  | cons i xs ih =>
    cases ys with
    | nil => simp
    | cons j ys =>
      have hu := h i j
      have ht := ih ys
      simp only [List.zipWith_cons_cons, List.sum_cons, List.map_cons]
      omega

theorem diagonal_le_dual {n : Nat} (M : Matrix n)
    (a b : Fin n → Nat) (h : ∀ i j, M i j ≤ a i + b j)
    (p : List (Fin n)) (hp : IsPermutation p) :
    diagonal M p ≤ ((List.finRange n).map a).sum +
      ((List.finRange n).map b).sum := by
  have hu := zipWith_sum_le M a b h (List.finRange n) p
  have hs : (p.map b).sum = ((List.finRange n).map b).sum :=
    (hp.map b).sum_nat
  simpa only [diagonal, hs] using hu

theorem clears_iff_multiple_of_coprime_entry {n : Nat} (d : Nat)
    (M : Matrix n) (i j : Fin n) (hg : Nat.gcd d (M i j) = 1) (q : Nat) :
    ClearsDenominators d M q ↔ d ∣ q := by
  constructor
  · intro h
    have hv : d ∣ q * Nat.gcd d (M i j) :=
      Nat.dvd_mul_gcd_iff_dvd_mul.mpr (h i j)
    simpa only [hg, Nat.mul_one] using hv
  · intro h i j
    exact Nat.dvd_mul_right_of_dvd h (M i j)

theorem least_positive_denominator {n : Nat} (d : Nat) (M : Matrix n)
    (i j : Fin n) (hg : Nat.gcd d (M i j) = 1)
    (q : Nat) (hq : 0 < q) (h : ClearsDenominators d M q) : d ≤ q := by
  exact Nat.le_of_dvd hq ((clears_iff_multiple_of_coprime_entry d M i j hg q).mp h)


/-- Literal order-5 numerator matrix, denominator 10226. -/
def matrix5 (i j : Fin 5) : Nat :=
  ((#[
    #[2501, 0, 4305, 3420, 0],
    #[4961, 0, 0, 0, 5265],
    #[1736, 3795, 0, 2655, 2040],
    #[0, 3344, 3089, 2204, 1589],
    #[1028, 3087, 2832, 1947, 1332]
  ] : Array (Array Nat))[i.val]!)[j.val]!

def rowPotential5 (i : Fin 5) : Nat :=
  (#[1473, 3933, 708, 257, 0] : Array Nat)[i.val]!

def colPotential5 (j : Fin 5) : Nat :=
  (#[1028, 3087, 2832, 1947, 1332] : Array Nat)[j.val]!

def attaining5 : List (Fin 5) := [0, 4, 1, 2, 3]

theorem matrix5_row_sums : ∀ i, rowSum matrix5 i = 10226 := by decide
theorem matrix5_column_sums : ∀ j, colSum matrix5 j = 10226 := by decide
theorem matrix5_frobenius : squareSum matrix5 = 169720922 := by decide
theorem attaining5_is_permutation : IsPermutation attaining5 := by
  unfold IsPermutation
  decide
theorem attaining5_value : diagonal matrix5 attaining5 = 16597 := by decide
theorem matrix5_dual_domination : ∀ i j, matrix5 i j ≤ rowPotential5 i + colPotential5 j := by decide
theorem matrix5_dual_total :
  ((List.finRange 5).map rowPotential5).sum + ((List.finRange 5).map colPotential5).sum = 16597 := by decide

theorem matrix5_universal_diagonal_bound (p : List (Fin 5)) (hp : IsPermutation p) :
    diagonal matrix5 p ≤ 16597 := by
  have h := diagonal_le_dual matrix5 rowPotential5 colPotential5 matrix5_dual_domination p hp
  simpa only [matrix5_dual_total] using h

theorem matrix5_is_erdos : ScaledErdos 10226 matrix5 := by
  refine ⟨by decide, matrix5_row_sums, matrix5_column_sums, attaining5, attaining5_is_permutation, ?_, ?_⟩
  · intro p hp
    rw [attaining5_value]
    exact matrix5_universal_diagonal_bound p hp
  · rw [matrix5_frobenius, attaining5_value]

theorem matrix5_coprime_entry : Nat.gcd 10226 (matrix5 0 0) = 1 := by decide

theorem matrix5_exact_denominator (q : Nat) :
    ClearsDenominators 10226 matrix5 q ↔ 10226 ∣ q := by
  exact clears_iff_multiple_of_coprime_entry 10226 matrix5 0 0 matrix5_coprime_entry q

theorem matrix5_least_positive_denominator (q : Nat) (hq : 0 < q)
    (h : ClearsDenominators 10226 matrix5 q) : 10226 ≤ q := by
  exact least_positive_denominator 10226 matrix5 0 0 matrix5_coprime_entry q hq h

theorem matrix5_denominator_clears : ClearsDenominators 10226 matrix5 10226 :=
  (matrix5_exact_denominator 10226).mpr (Nat.dvd_refl 10226)

#print axioms matrix5_is_erdos
#print axioms matrix5_universal_diagonal_bound
#print axioms matrix5_exact_denominator
#print axioms matrix5_least_positive_denominator
#print axioms matrix5_denominator_clears

/-- Literal order-6 numerator matrix, denominator 1499473. -/
def matrix6 (i j : Fin 6) : Nat :=
  ((#[
    #[296329, 440064, 417384, 345696, 0, 0],
    #[328105, 0, 449160, 377472, 0, 344736],
    #[460009, 0, 0, 0, 562824, 476640],
    #[237385, 381120, 0, 286752, 340200, 254016],
    #[0, 356909, 334229, 262541, 315989, 229805],
    #[177645, 321380, 298700, 227012, 280460, 194276]
  ] : Array (Array Nat))[i.val]!)[j.val]!

def rowPotential6 (i : Fin 6) : Nat :=
  (#[118684, 150460, 282364, 59740, 35529, 0] : Array Nat)[i.val]!

def colPotential6 (j : Fin 6) : Nat :=
  (#[177645, 321380, 298700, 227012, 280460, 194276] : Array Nat)[j.val]!

def attaining6 : List (Fin 6) := [0, 2, 4, 1, 3, 5]

theorem matrix6_row_sums : ∀ i, rowSum matrix6 i = 1499473 := by decide
theorem matrix6_column_sums : ∀ j, colSum matrix6 j = 1499473 := by decide
theorem matrix6_frobenius : squareSum matrix6 = 3218243926250 := by decide
theorem attaining6_is_permutation : IsPermutation attaining6 := by
  unfold IsPermutation
  decide
theorem attaining6_value : diagonal matrix6 attaining6 = 2146250 := by decide
theorem matrix6_dual_domination : ∀ i j, matrix6 i j ≤ rowPotential6 i + colPotential6 j := by decide
theorem matrix6_dual_total :
  ((List.finRange 6).map rowPotential6).sum + ((List.finRange 6).map colPotential6).sum = 2146250 := by decide

theorem matrix6_universal_diagonal_bound (p : List (Fin 6)) (hp : IsPermutation p) :
    diagonal matrix6 p ≤ 2146250 := by
  have h := diagonal_le_dual matrix6 rowPotential6 colPotential6 matrix6_dual_domination p hp
  simpa only [matrix6_dual_total] using h

theorem matrix6_is_erdos : ScaledErdos 1499473 matrix6 := by
  refine ⟨by decide, matrix6_row_sums, matrix6_column_sums, attaining6, attaining6_is_permutation, ?_, ?_⟩
  · intro p hp
    rw [attaining6_value]
    exact matrix6_universal_diagonal_bound p hp
  · rw [matrix6_frobenius, attaining6_value]

theorem matrix6_coprime_entry : Nat.gcd 1499473 (matrix6 0 0) = 1 := by decide

theorem matrix6_exact_denominator (q : Nat) :
    ClearsDenominators 1499473 matrix6 q ↔ 1499473 ∣ q := by
  exact clears_iff_multiple_of_coprime_entry 1499473 matrix6 0 0 matrix6_coprime_entry q

theorem matrix6_least_positive_denominator (q : Nat) (hq : 0 < q)
    (h : ClearsDenominators 1499473 matrix6 q) : 1499473 ≤ q := by
  exact least_positive_denominator 1499473 matrix6 0 0 matrix6_coprime_entry q hq h

theorem matrix6_denominator_clears : ClearsDenominators 1499473 matrix6 1499473 :=
  (matrix6_exact_denominator 1499473).mpr (Nat.dvd_refl 1499473)

#print axioms matrix6_is_erdos
#print axioms matrix6_universal_diagonal_bound
#print axioms matrix6_exact_denominator
#print axioms matrix6_least_positive_denominator
#print axioms matrix6_denominator_clears

/-- Literal order-7 numerator matrix, denominator 331963304. -/
def matrix7 (i j : Fin 7) : Nat :=
  ((#[
    #[55326629, 74064515, 73564925, 71554385, 0, 57452850, 0],
    #[56179439, 74917325, 0, 72407195, 70295820, 0, 58163525],
    #[58677389, 0, 76915685, 74905145, 0, 60803610, 60661475],
    #[78434154, 0, 0, 0, 92550535, 80560375, 80418240],
    #[46126739, 64864625, 64365035, 0, 60243120, 48252960, 48110825],
    #[0, 62159999, 61660409, 59649869, 57538494, 45548334, 45406199],
    #[37218954, 55956840, 55457250, 53446710, 51335335, 39345175, 39203040]
  ] : Array (Array Nat))[i.val]!)[j.val]!

def rowPotential7 (i : Fin 7) : Nat :=
  (#[18107675, 18960485, 21458435, 41215200, 8907785, 6203159, 0] : Array Nat)[i.val]!

def colPotential7 (j : Fin 7) : Nat :=
  (#[37218954, 55956840, 55457250, 53446710, 51335335, 39345175, 39203040] : Array Nat)[j.val]!

def attaining7 : List (Fin 7) := [0, 1, 2, 4, 5, 3, 6]

theorem matrix7_row_sums : ∀ i, rowSum matrix7 i = 331963304 := by decide
theorem matrix7_column_sums : ∀ j, colSum matrix7 j = 331963304 := by decide
theorem matrix7_frobenius : squareSum matrix7 = 148326529914486072 := by decide
theorem attaining7_is_permutation : IsPermutation attaining7 := by
  unfold IsPermutation
  decide
theorem attaining7_value : diagonal matrix7 attaining7 = 446816043 := by decide
theorem matrix7_dual_domination : ∀ i j, matrix7 i j ≤ rowPotential7 i + colPotential7 j := by decide
theorem matrix7_dual_total :
  ((List.finRange 7).map rowPotential7).sum + ((List.finRange 7).map colPotential7).sum = 446816043 := by decide

theorem matrix7_universal_diagonal_bound (p : List (Fin 7)) (hp : IsPermutation p) :
    diagonal matrix7 p ≤ 446816043 := by
  have h := diagonal_le_dual matrix7 rowPotential7 colPotential7 matrix7_dual_domination p hp
  simpa only [matrix7_dual_total] using h

theorem matrix7_is_erdos : ScaledErdos 331963304 matrix7 := by
  refine ⟨by decide, matrix7_row_sums, matrix7_column_sums, attaining7, attaining7_is_permutation, ?_, ?_⟩
  · intro p hp
    rw [attaining7_value]
    exact matrix7_universal_diagonal_bound p hp
  · rw [matrix7_frobenius, attaining7_value]

theorem matrix7_coprime_entry : Nat.gcd 331963304 (matrix7 0 0) = 1 := by decide

theorem matrix7_exact_denominator (q : Nat) :
    ClearsDenominators 331963304 matrix7 q ↔ 331963304 ∣ q := by
  exact clears_iff_multiple_of_coprime_entry 331963304 matrix7 0 0 matrix7_coprime_entry q

theorem matrix7_least_positive_denominator (q : Nat) (hq : 0 < q)
    (h : ClearsDenominators 331963304 matrix7 q) : 331963304 ≤ q := by
  exact least_positive_denominator 331963304 matrix7 0 0 matrix7_coprime_entry q hq h

theorem matrix7_denominator_clears : ClearsDenominators 331963304 matrix7 331963304 :=
  (matrix7_exact_denominator 331963304).mpr (Nat.dvd_refl 331963304)

#print axioms matrix7_is_erdos
#print axioms matrix7_universal_diagonal_bound
#print axioms matrix7_exact_denominator
#print axioms matrix7_least_positive_denominator
#print axioms matrix7_denominator_clears

#print axioms diagonal_le_dual
#print axioms clears_iff_multiple_of_coprime_entry

end ErdosWitness135
