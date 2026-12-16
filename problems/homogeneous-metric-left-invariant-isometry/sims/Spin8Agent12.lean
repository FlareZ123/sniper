import Std

/-! Exact signed-permutation core of the orthogonal section S^7 -> SO(8).
The entry signed (r+1) means that column k is signed the r-th basis vector.
The real-linear extension, determinant continuity, coverings and geometry
are in the associated analytic manuscript. -/

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def table : Array (Array Int) := #[
  #[1, 2, 3, 4, 5, 6, 7, 8],
  #[2, -1, 4, -3, 6, -5, -8, 7],
  #[3, -4, -1, 2, 7, 8, -5, -6],
  #[4, 3, -2, -1, 8, -7, 6, -5],
  #[5, -6, -7, -8, -1, 2, 3, 4],
  #[6, 5, -8, 7, -2, -1, -4, 3],
  #[7, 8, 5, -6, -3, 4, -1, -2],
  #[8, -7, 6, 5, -4, -3, 2, -1]
]

def col (i k : Fin 8) : Int := (table.getD i.val #[]).getD k.val 0

def compose (i j k : Fin 8) : Int :=
  let a := col j k
  let b := col i ⟨(a.natAbs - 1) % 8, by omega⟩
  if a < 0 then -b else b

theorem columns_nonzero_bounded : ∀ i k : Fin 8,
    0 < (col i k).natAbs ∧ (col i k).natAbs ≤ 8 := by decide

theorem signed_permutations : ∀ i k l : Fin 8,
    k ≠ l → (col i k).natAbs ≠ (col i l).natAbs := by decide

theorem row_zero_identity : ∀ k : Fin 8,
    col 0 k = (Int.ofNat k.val + 1) := by decide

theorem first_column_section : ∀ i : Fin 8,
    col i 0 = (Int.ofNat i.val + 1) := by decide

theorem square_minus_identity : ∀ i k : Fin 8,
    i ≠ 0 → compose i i k = -(Int.ofNat k.val + 1) := by decide

theorem anticommute : ∀ i j k : Fin 8,
    i ≠ 0 → j ≠ 0 → i ≠ j → compose i j k = -compose j i k := by decide

#print axioms columns_nonzero_bounded
#print axioms signed_permutations
#print axioms row_zero_identity
#print axioms first_column_section
#print axioms square_minus_identity
#print axioms anticommute
