import Std
set_option warningAsError true
set_option maxHeartbeats 1000000
namespace RankTwoSupersat8

-- The exact neighborhood-cut inequality, after cancellation for n=2M.
theorem even_cut_bound (M k t : Int) (hM : 2*k+5 ≤ M)
    (hk : 2 ≤ k) (hcut : M*M*(t-2*k-1) ≤ 3*k*M-(k-1)*(k-1)) :
    t ≤ 2*k+2 := by
  by_cases ht : t ≤ 2*k+2
  · exact ht
  exfalso
  have hM0 : 0 ≤ M := by omega
  have hM2 : 0 ≤ M*M := Int.mul_nonneg hM0 hM0
  have h1 : M*M*2 ≤ M*M*(t-2*k-1) := Int.mul_le_mul_of_nonneg_left (by omega) hM2
  have h2 : 0 < (2*M-3*k)*M := Int.mul_pos (by omega) (by omega)
  have h3 : 0 ≤ (k-1)*(k-1) := Int.mul_nonneg (by omega) (by omega)
  have h4 : (2*M-3*k)*M = M*M*2-3*k*M := by grind
  omega

-- Odd n=2M+1, n>4k; the normalized cut estimate excludes t>=2k+1.
theorem odd_cut_bound (n k t : Int) (hn : 4*k < n) (hk : 2 ≤ k)
    (hcut : 4*n*n*(t-2*k) ≤ n*n+12*k*n-(4*k-1)*(4*k-1)) :
    t ≤ 2*k := by
  by_cases ht : t ≤ 2*k
  · exact ht
  exfalso
  have h0 : 0 ≤ 4*n*n := Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) (by omega)
  have h1 : 4*n*n ≤ 4*n*n*(t-2*k) := by simpa using Int.mul_le_mul_of_nonneg_left (show 1 ≤ t-2*k by omega) h0
  have h2 : 0 < (3*n-12*k)*n := Int.mul_pos (by omega) (by omega)
  have h3 : 0 ≤ (4*k-1)*(4*k-1) := Int.mul_nonneg (by omega) (by omega)
  have h4 : (3*n-12*k)*n = 4*n*n-(n*n+12*k*n) := by grind
  omega

-- The even-order triangle bound excludes two or more surplus internal edges.
theorem even_triangle_gap (M k s : Int) (hM : 2*k+5 ≤ M)
    (hs : 2 ≤ s) (hs' : s ≤ k+2) :
    k*(M+1) < (k+s)*(M-s-1) := by
  have h1 : 0 ≤ (s-2)*(k+2-s) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ s*(M-2*k-5) := Int.mul_nonneg (by omega) (by omega)
  have hid : (k+s)*(M-s-1)-k*(M+1) = (s-2)*(k+2-s)+4+s*(M-2*k-5) := by grind
  omega

-- Odd-order triangle deficit is nonnegative, with only endpoint equality.
theorem odd_triangle_gap (M k s : Int) (hM : 2*k+1 ≤ M)
    (hs : 1 ≤ s) (hs' : s ≤ k) :
    k*(M+1) ≤ (k+s)*(M-s) ∧
    ((k+s)*(M-s) = k*(M+1) → M = 2*k+1 ∧ (s = 1 ∨ s = k)) := by
  have h1 : 0 ≤ (s-1)*(k-s) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ s*(M-2*k-1) := Int.mul_nonneg (by omega) (by omega)
  have hid : (k+s)*(M-s)-k*(M+1) = (s-1)*(k-s)+s*(M-2*k-1) := by grind
  constructor
  · omega
  · intro h
    have hz1 : (s-1)*(k-s) = 0 := by omega
    have hz2 : s*(M-2*k-1) = 0 := by omega
    rcases Int.mul_eq_zero.mp hz2 with h | h
    · omega
    · constructor
      · omega
      · rcases Int.mul_eq_zero.mp hz1 with h | h <;> omega

-- The balanced even split with one surplus internal edge has extra paths.
theorem balanced_surplus_gap (M k : Int) (hk : 2 ≤ k) (hM : 2*k+5 ≤ M) :
    k*(M+1) < 2*(k+1)*(M-2) := by
  have h1 : 0 ≤ (k+2)*(M-2*k-5) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ 2*k*k := Int.mul_nonneg (by omega) (by omega)
  have hid : 2*(k+1)*(M-2)-k*(M+1) = (k+2)*(M-2*k-5)+2*k*k+4*k+6 := by grind
  omega

-- Canonical even split, one deletion, one surplus internal edge, no high B vertex.
theorem one_deletion_gap (M k u : Int) (hM : 2*k+5 ≤ M) (hk : 2 ≤ k) (hu : 1 ≤ u) :
    k*(M+1) < (k+1-u)*M+(2*u-1)*(M-2) := by
  have h1 : 0 ≤ (u-1)*(M-4) := Int.mul_nonneg (by omega) (by omega)
  have hid : (k+1-u)*M+(2*u-1)*(M-2)-k*(M+1) = (u-1)*(M-4)+M-k-2 := by grind
  omega

-- The no-deletion extremal count is exact only with all internal edges in the smaller part.
theorem matching_gap (a b k u : Int) (h : b < 2*a) (hu : 0 < u) :
    k*b < (k-u)*b+2*a*u := by
  have hp : 0 < (2*a-b)*u := Int.mul_pos (by omega) hu
  have hid : (k-u)*b+2*a*u-k*b = (2*a-b)*u := by grind
  omega

#print axioms even_cut_bound
#print axioms odd_cut_bound
#print axioms even_triangle_gap
#print axioms odd_triangle_gap
#print axioms balanced_surplus_gap
#print axioms one_deletion_gap
#print axioms matching_gap
end RankTwoSupersat8
