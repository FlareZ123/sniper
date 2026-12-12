import Std

namespace TernaryCollisionBudget113

-- The supporting line of x(x-1) between consecutive integers t,t+1.
theorem pair_support (n t : Int) : 2*t*n - t*(t+1) ≤ n*(n-1) := by
  have h : 0 ≤ (n-t)*(n-t-1) := by
    by_cases hn : n ≤ t
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  have he : (n-t)*(n-t-1) = n*(n-1) - (2*t*n - t*(t+1)) := by grind
  omega

-- Holds for every integer occupancy vector, no positivity assumption.
-- For actual nonnegative counts, the left sum is twice the pair count.
theorem occupancy_support (L : List Int) (t : Int) :
    2*t*L.sum - (Int.ofNat L.length)*(t*(t+1)) ≤
      (L.map (fun n => n*(n-1))).sum := by
  induction L with
  | nil => simp
  | cons n L ih =>
    have hn := pair_support n t
    simp only [List.sum_cons, List.map_cons, List.length_cons]
    have e : 2*t*(n+L.sum) - Int.ofNat (L.length+1)*(t*(t+1)) =
        (2*t*n-t*(t+1)) + (2*t*L.sum-Int.ofNat L.length*(t*(t+1))) := by
      have ec : Int.ofNat (L.length+1) = Int.ofNat L.length+1 := by simp
      rw [ec]; grind
    rw [e]
    omega

-- If m=b*t+r, the exact lower bound is the number of pairs of
-- the balanced b-bin occupancy, times two.
theorem balanced_pairs (L : List Int) (t r : Int)
    (hs : L.sum = Int.ofNat L.length*t+r) :
    (Int.ofNat L.length-r)*t*(t-1)+r*t*(t+1) ≤
      (L.map (fun n => n*(n-1))).sum := by
  have h := occupancy_support L t
  rw [hs] at h
  have e : 2*t*(Int.ofNat L.length*t+r)-Int.ofNat L.length*(t*(t+1)) =
      (Int.ofNat L.length-r)*t*(t-1)+r*t*(t+1) := by grind
  rwa [e] at h

#print axioms pair_support
#print axioms occupancy_support
#print axioms balanced_pairs
end TernaryCollisionBudget113
