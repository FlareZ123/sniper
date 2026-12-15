import Std
namespace MassP1PurityArithmetic2

-- All p>=11 count rows: total common count n, with two fixed selected bits of total s.
theorem row_realizable (p k s c d e : Int) (hp : 11 ≤ p) (hodd : p % 2 = 1)
    (hk : 0 ≤ k ∧ k ≤ 1) (hs : 0 ≤ s ∧ s ≤ 2)
    (hc : 0 ≤ c ∧ c ≤ 3) (hd : 0 ≤ d ∧ d ≤ 3) (he : 0 ≤ e ∧ e ≤ 3)
    (hm : let j := d-c-2*e; if j%2=1 then
      (j ≠ -9 ∨ s ≠ 2 ∨ k = 0) ∧ (j ≠ 3 ∨ s ≠ 0 ∨ k = 1)
      else j/2 ≥ s ∨ j/2 ≤ s-5 ∨ k=(j/2+1)%2) :
    ∃ n : Int, s ≤ n ∧ n ≤ 2*p-5+s ∧ n%2=k ∧
      (2*n+c-d+2*e=0 ∨ 2*n+c-d+2*e=p ∨ 2*n+c-d+2*e=2*p ∨
        2*n+c-d+2*e=3*p ∨ 2*n+c-d+2*e=4*p) := by
  let j := d-c-2*e
  have hj : -9 ≤ j ∧ j ≤ 3 := by dsimp [j]; omega
  by_cases ho : j%2=1
  · have hmo : (j ≠ -9 ∨ s ≠ 2 ∨ k = 0) ∧ (j ≠ 3 ∨ s ≠ 0 ∨ k = 1) := by
      simpa only [j, ho, if_true] using hm
    let n := (p+j)/2
    by_cases hn : n%2=k
    · refine ⟨n, ?_⟩
      dsimp [n,j] at *; omega
    · refine ⟨n+p, ?_⟩
      dsimp [n,j] at *; omega
  · have hme : j/2 ≥ s ∨ j/2 ≤ s-5 ∨ k=(j/2+1)%2 := by
      simpa only [j, ho, if_false] using hm
    let h := j/2
    by_cases hn : (h+p)%2=k
    · refine ⟨h+p, ?_⟩; dsimp [h,j] at *; omega
    · by_cases hlo : h ≥ s
      · refine ⟨h, ?_⟩; dsimp [h,j] at *; omega
      · refine ⟨h+2*p, ?_⟩; dsimp [h,j] at *; omega

-- Integer determinant witness, independent of the unspecified entry u.
theorem rank_minor (k u : Int) :
    k*(0*k-0*k) - k*(k*k-0*u) + 0*(k*k-0*u) = -(k^3) := by
  simp [Int.pow_succ, Int.mul_assoc]

#print axioms row_realizable
#print axioms rank_minor
end MassP1PurityArithmetic2
