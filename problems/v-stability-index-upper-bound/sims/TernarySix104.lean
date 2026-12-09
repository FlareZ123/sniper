import Std

namespace TernarySix104

-- The two shared residues have the prescribed sum, or a sum one period higher.
theorem residue_sum_small (d x y M j : Int)
    (hd : d > 0) (hx : 0 <= x ∧ x < d) (hy : 0 <= y ∧ y < d)
    (hM : 0 <= M ∧ M < d) (hs : x+y = M+j*d) :
    x+y <= M ↔ x <= M := by
  have hj0 : 0 <= j := by
    by_cases h : 0 <= j
    · exact h
    · have hj : j <= -1 := by omega
      have hp := Int.mul_le_mul_of_nonneg_right hj (by omega : 0 <= d)
      omega
  have hj1 : j <= 1 := by
    by_cases h : j <= 1
    · exact h
    · have hj : 2 <= j := by omega
      have hp := Int.mul_le_mul_of_nonneg_right hj (by omega : 0 <= d)
      omega
  have hj : j = 0 ∨ j = 1 := by omega
  rcases hj with h | h
  · subst j; simp_all; omega
  · subst j; simp_all; omega

theorem residue_sum_large (d x y M j : Int)
    (hd : d > 0) (hx : 0 <= x ∧ x < d) (hy : 0 <= y ∧ y < d)
    (hM : M >= d-1) (hs : x+y = M+j*d) : x+y <= M := by
  by_cases h : x+y <= M
  · exact h
  · have hj : j >= 1 := by
      by_cases h' : j >= 1
      · exact h'
      · have hj' : j <= 0 := by omega
        have hp := Int.mul_le_mul_of_nonneg_right hj' (by omega : 0 <= d)
        omega
    have hp := Int.mul_le_mul_of_nonneg_right hj (by omega : 0 <= d)
    omega

theorem four_grid (h r M : Int) (hh : h > 0) (hr : 0 <= r ∧ r < h)
    (hM : M+1 >= 4*h) :
    0 <= r ∧ r < r+h ∧ r+h < r+2*h ∧ r+2*h < r+3*h ∧ r+3*h <= M := by omega

theorem three_grid (h r M : Int) (hh : h > 0) (hr : 0 <= r ∧ r < h)
    (hM : M+1 >= 3*h) :
    0 <= r ∧ r < r+h ∧ r+h < r+2*h ∧ r+2*h <= M := by omega

theorem private_residue_gap (d y z E : Int)
    (hy : y >= 0) (hz : z >= 0) (hE : E >= y ∧ E >= z)
    (hgap : 3*(y-z) >= d ∨ 3*(z-y) >= d) (d0 : Int)
    (hmin : d0 <= y ∧ d0 <= z) : 3*(E-d0) >= d := by omega

theorem arm_case (Al Aw Bl Bw : Int)
    (h : Bl + Bw = 2) (hBl : 1 <= Bl ∧ Bl <= 2)
    (hAl : Al >= 0) (hAw : Aw >= 1) (hBw : Bw >= 0)
    (hleft : min Al (Bl-1) = 0) (hright : min (Aw-1) Bw = 0) :
    (Bl = 2 ∧ Bw = 0 ∧ Al = 0) ∨ (Bl = 1 ∧ Bw = 1 ∧ Aw = 1) := by omega

theorem high_gain_from_residue (d E y x1 x2 R : Int)
    (hs : R = y+x1+x2) (hb : x1+x2 <= E-1-y) : R <= d-1+E-d := by omega

theorem positive_count_private_shorter (L S M : Int)
    (hS : S = L-3) (hM : M < S) : M < L-3 := by omega

theorem band_equal_sum (S T S' T' : Int)
    (hS : S' <= S+1) (hT : T' <= T-1) (hmin : S+T <= S'+T') :
    S' = S+1 ∧ T' = T-1 := by omega

theorem remainder_contradiction (P e e' : Int)
    (h : e = P-3) (h' : e' = e+1) : P-1-e' = 1 := by omega

-- The small exceptional inequalities are encoded with the exact upper
-- bounds a on a primitive shared u numerator and lower bounds b on v.
def smallPairs : List (Int × Int × Int × Int) :=
    [(7,2,1,3),(7,3,4,5),(7,4,5,6),(7,5,6,8),(8,2,1,3),(9,2,1,3)]

theorem small_bounds : smallPairs.all (fun (P, _, a, b) => 4*(P*b-6*a) >= 42) = true := by decide

end TernarySix104

#print axioms TernarySix104.residue_sum_small
#print axioms TernarySix104.residue_sum_large
#print axioms TernarySix104.four_grid
#print axioms TernarySix104.three_grid
#print axioms TernarySix104.private_residue_gap
#print axioms TernarySix104.arm_case
#print axioms TernarySix104.high_gain_from_residue
#print axioms TernarySix104.positive_count_private_shorter
#print axioms TernarySix104.band_equal_sum
#print axioms TernarySix104.remainder_contradiction
#print axioms TernarySix104.small_bounds
