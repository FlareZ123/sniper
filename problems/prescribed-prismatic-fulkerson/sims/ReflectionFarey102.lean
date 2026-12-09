import Std

-- Local arithmetic used in the nearest-odd and modular grid construction.
-- The graph and coprimality steps are supplied in the analytic manuscript.

theorem nearestOddError (k q r M : Int) (_hk : 0 < k)
    (hM : M = k * (2*q) + r) (hr : 0 <= r) (hr' : r < 2*k) :
    -k < k*(2*q+1)-M ∧ k*(2*q+1)-M <= k := by
  rw [Int.mul_add, hM]
  simp only [Int.mul_one]
  omega

theorem roundedSumError (k u v : Int) (hu : -k < u ∧ u <= k)
    (hv : -k < v ∧ v <= k) : -2*k < u+v ∧ u+v <= 2*k := by omega

theorem roundedDiffError (k u v : Int) (hu : -k < u ∧ u <= k)
    (hv : -k < v ∧ v <= k) : -2*k < u-v ∧ u-v < 2*k := by omega

theorem smallMultiple (n k t : Int) (h : 2*k < n) (hk : 0 <= k)
    (lo : -(2*k) <= n*t) (hi : n*t <= 2*k) : t = 0 := by
  by_cases ht : t = 0
  · exact ht
  · have hn : 0 <= n := by omega
    by_cases hp : 0 < t
    · have hh : n*1 <= n*t := Int.mul_le_mul_of_nonneg_left (by omega) hn
      simp only [Int.mul_one] at hh
      omega
    · have hh : n*t <= n*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) hn
      simp at hh
      omega

theorem oddCandidateBound (j n k s : Int) (hodd : (j*n)%2 = 1)
    (lo : -(2*k) <= j*n-2*s*k) (hi : j*n-2*s*k <= 2*k) :
    -(2*k-1) <= j*n-2*s*k ∧ j*n-2*s*k <= 2*k-1 := by
  have hm : (2*s*k)%2 = 0 := by
    rw [Int.mul_assoc]
    omega
  omega

theorem gridFloorSum (r1 r2 k : Int)
    (_hk : 0 < k) (h1 : 0 <= r1 ∧ r1 < k) (h2 : 0 <= r2 ∧ r2 < k) :
    0 <= r1+r2 ∧ r1+r2 < 2*k ∧
    (r1+r2 < k ∨ k <= r1+r2) := by omega

#print axioms nearestOddError
#print axioms roundedSumError
#print axioms roundedDiffError
#print axioms smallMultiple
#print axioms oddCandidateBound
#print axioms gridFloorSum
