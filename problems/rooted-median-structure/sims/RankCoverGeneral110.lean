import Std

namespace RankCoverGeneral110

-- The rank-cover size for general shallow excess e is ceil(max(0,t-1-3e)/2).
-- Its decrease as e grows cannot exceed the additional 3(e-1) vertices.
theorem shallowUniform (t e l n : Nat) (he : 1 ≤ e) (hl : 1 ≤ l)
    (h : 5*t+3*e+l-5+(t-3*e)/2 ≤ n) :
    5*t-1+(t-3)/2 ≤ n := by omega

-- Integer identity: (t-3)/2 = ceil((t-4)/2) for t >= 4.
theorem coverCeiling (t : Nat) (ht : 4 ≤ t) : (t-3)/2 = (t-4+1)/2 := by omega

-- At a covered rank k=j-D_j, the local failure distance is t-j+2D_j.
-- For j >= 2e, it is at most t, with equality only at j=2D_j.
theorem normalRank (t e j D k : Nat) (he : 1 ≤ e) (hD : 1 ≤ D)
    (hDe : D ≤ e) (hj : 2*e ≤ j) (ht : j+3 ≤ t) (hk : k=j-D) :
    1 ≤ k ∧ k ≤ t-4 ∧ t-j+2*D ≤ t ∧
      (t-j+2*D=t → k=D) := by omega

-- Number of consecutive forbidden normal ranks is max(0,t-1-3e), and
-- ceil(length/2) is floor(max(0,t-3e)/2).
theorem intervalCover (t e : Nat) (he : 1 ≤ e) :
    (t-3*e)/2 = (t-1-3*e+1)/2 := by omega

theorem unbalanced (t n : Nat) (ht : 8 ≤ t) (h : 6*t-5 ≤ n) :
    5*t-1+(t-3)/2 ≤ n := by omega

theorem balanced (t p q n : Nat) (ht : 8 ≤ t) (hpq : p≤q)
    (hq : q≤p+1) (hs : p+q=t) (h : 4*t+1+(p-1)*(q-1) ≤ n) :
    5*t-1+(t-3)/2 ≤ n := by
  have hp : 4 ≤ p := by omega
  have hmul := Nat.mul_le_mul_right (q-1) (show 3 ≤ p-1 by omega)
  omega

#print axioms shallowUniform
#print axioms coverCeiling
#print axioms normalRank
#print axioms intervalCover
#print axioms unbalanced
#print axioms balanced
end RankCoverGeneral110
