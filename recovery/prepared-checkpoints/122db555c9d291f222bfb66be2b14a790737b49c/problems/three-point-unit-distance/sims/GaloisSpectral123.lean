import Std

/-! Arithmetic consequences of the spectral-rank inequality. The complex
normalization and spectral argument are proved in the accompanying manuscript. -/
namespace GaloisSpectral123

-- A nontrivial square symmetric design with rank bound five.
theorem unit_design_bound (k n l : Nat)
    (hk : 2 ≤ k) (hl : 1 ≤ l) (_hn : 1 ≤ n)
    (h : k*k + 16*l ≤ 16*k)
    (hd : k*(k-1) = l*(n-1)) : k ≤ 14 ∧ n ≤ 183 := by
  have hk16 : k < 16 := by
    by_cases hh : 16 ≤ k
    · have hm : 16*k ≤ k*k := Nat.mul_le_mul_right k hh
      omega
    · omega
  have hk14 : k ≤ 14 := by
    by_cases he : k = 15
    · subst k
      omega
    · omega
  have hprod : k*(k-1) ≤ 14*13 := Nat.mul_le_mul hk14 (by omega)
  have hlow : n-1 ≤ l*(n-1) := by
    simpa using Nat.mul_le_mul_right (n-1) hl
  omega

-- The one-sided bound on the number of conjugate unit neighbors.
theorem unit_column_bound (m l : Nat) (_hm : 1 ≤ m)
    (h : l*(m+15) ≤ 16*m) : l ≤ 15 := by
  by_cases hh : 16 ≤ l
  · have hb : 16*(m+15) ≤ l*(m+15) := Nat.mul_le_mul_right (m+15) hh
    omega
  · omega

-- Rank eleven version for circumdiameter relations.
theorem circle_design_bound (k n l : Nat)
    (hk : 2 ≤ k) (hl : 1 ≤ l) (_hn : 1 ≤ n)
    (h : k*k + 100*l ≤ 100*k)
    (hd : k*(k-1) = l*(n-1)) : k ≤ 98 ∧ n ≤ 9507 := by
  have hk100 : k < 100 := by
    by_cases hh : 100 ≤ k
    · have hm : 100*k ≤ k*k := Nat.mul_le_mul_right k hh
      omega
    · omega
  have hk98 : k ≤ 98 := by
    by_cases he : k = 99
    · subst k
      omega
    · omega
  have hprod : k*(k-1) ≤ 98*97 := Nat.mul_le_mul hk98 (by omega)
  have hlow : n-1 ≤ l*(n-1) := by
    simpa using Nat.mul_le_mul_right (n-1) hl
  omega

theorem circle_column_bound (m l : Nat) (_hm : 1 ≤ m)
    (h : l*(m+99) ≤ 100*m) : l ≤ 99 := by
  by_cases hh : 100 ≤ l
  · have hb : 100*(m+99) ≤ l*(m+99) := Nat.mul_le_mul_right (m+99) hh
    omega
  · omega

end GaloisSpectral123

#print axioms GaloisSpectral123.unit_design_bound
#print axioms GaloisSpectral123.unit_column_bound
#print axioms GaloisSpectral123.circle_design_bound
#print axioms GaloisSpectral123.circle_column_bound
