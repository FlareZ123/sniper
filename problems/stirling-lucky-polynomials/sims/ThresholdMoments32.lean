import Std

namespace ThresholdMoments32

-- A threshold coordinate either remains unchanged, or increases by one at
-- the full boundary and by two elsewhere.
def bump (m c : Nat) : Nat := c + (if c = m then 1 else 2)

theorem bump_valid (m c : Nat) (hc : c ≤ m) : bump m c ≤ m+1 := by
  unfold bump
  split <;> omega

theorem bump_mono (m c C : Nat) (h : c ≤ C) (hC : C ≤ m) :
    bump m c ≤ bump m C := by
  unfold bump
  split <;> split <;> omega

def step (m d c u : Nat) : Nat :=
  if u < min d (m+1)+c then bump m c else c

theorem common_rank_mono (m d c C u : Nat) (h : c ≤ C) (hC : C ≤ m) :
    step m d c u ≤ step m d C u := by
  unfold step
  split <;> split
  · exact bump_mono m c C h hC
  · omega
  · unfold bump; omega
  · exact h

-- Cumulative number of tokens of color <= d. These telescoping
-- interval weights are nonnegative for nested threshold coordinates.
theorem interval_weight (j d D c C : Nat) (hd : d ≤ D) (hc : c ≤ C) :
    min d j + c ≤ min D j + C := by omega

theorem interval_partition (j d D c C m : Nat) (hd : d ≤ D)
    (hc : c ≤ C) (hC : C ≤ m) :
    (min d j+c) + (min D j+C-(min d j+c)) +
      (j+m-(min D j+C)) = j+m := by omega

-- With a = d+c and Q = 2m+1, the unnormalized first moment of
-- the next low-token count is a*(a+inc)+(Q-a)*a. At the
-- nonfull boundary inc=2 and at the full boundary inc=1.
-- Thus E[Y_next] = Y - (a/(Q*(Q+2))) 1_{full}.
theorem normalized_drift (a Q : Int) (full : Bool) :
    a*(a+(if full then 1 else 2))+(Q-a)*a =
      a*(Q+2)-(if full then a else 0) := by
  cases full <;> simp <;> grind

-- For d>=2, the reward/drift ratio is at most 2.
theorem gamma_le_two (m d : Nat) (hd : 2 ≤ d) :
    2*m+3 ≤ 2*(m+d) := by omega

-- The one exceptional color d=1 has gamma = 2+1/(m+1).
theorem gamma_one (m : Nat) : 2*m+3 = 2*(m+1)+1 := by omega

-- Sum of threshold count increments between the smallest and largest
-- chosen colors: d<M contributes 2, M<=d<j contributes 1.
theorem sum_increments (j M : Nat) (hM : 1 ≤ M) (hj : M ≤ j) :
    2*(M-1)+(j-M) = j+M-2 := by omega

-- Uniform range bound, with the extra 1/(j+1) for color 1.
-- Cross-multiplied form of
-- (2*(j+M-2)+2/(j+1))/(2*j+1) < 2.
theorem range_bound (j M : Int) (hj : 2 ≤ j) (_hM : 1 ≤ M)
    (hMj : M ≤ j-1) :
    2*(j+M-2)*(j+1)+2 < 2*(2*j+1)*(j+1) := by
  have h := Int.mul_nonneg (show 0 ≤ j+1 by omega) (show 0 ≤ j-1-M by omega)
  grind

-- Opposite direction of the cumulative-potential change and lucky mark:
-- if f decreases by at most R and the mark rises by at most 1,
-- the combined range is at most max(R,1), not R+1.
theorem opposite_sum_bound (a b i k R : Int)
    (hab : b ≤ a) (hR : a-b ≤ R) (hik : i ≤ k)
    (hmark : k-i ≤ 1) (hR1 : 1 ≤ R) :
    -R ≤ (a+i)-(b+k) ∧ (a+i)-(b+k) ≤ R := by omega

#print axioms bump_valid
#print axioms bump_mono
#print axioms common_rank_mono
#print axioms interval_weight
#print axioms interval_partition
#print axioms normalized_drift
#print axioms gamma_le_two
#print axioms gamma_one
#print axioms sum_increments
#print axioms range_bound
#print axioms opposite_sum_bound

end ThresholdMoments32
