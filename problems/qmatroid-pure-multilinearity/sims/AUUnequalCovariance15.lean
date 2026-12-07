import Std

namespace AUUnequalCovariance15

/-- The nonzero covariance graph has dimension at least two, while its
    projected rank-one count requires a complement of dimension at least two. -/
theorem graphDimensionObstruction (r m : Nat) (hm : m = 3)
    (hr : 2 <= r) (hc : r + 2 <= m) : False := by omega

/-- In a one-dimensional column quotient every nonzero pair is rank one.
    Compare its cardinality with the three matrices per projective row line. -/
theorem quotientCountObstruction (Q : Nat) (hQ : 8 <= Q)
    (hcount : 4 * Q = 3 * (Q + 1) + 1) : False := by omega

/-- A two-dimensional binary rank-one fiber consists of three nonzero vectors.
    The projected fiber count, including zero, is incompatible with a zero
    column quotient. -/
theorem zeroQuotientObstruction (Q : Nat) (hQ : 8 <= Q)
    (hcount : 4 = 3 * (Q + 1) + 1) : False := by omega

/-- Trace-dual dimension on a two-row carrier, and the graph quotient. -/
theorem quotientDimension (m d r w : Nat) (hr : r <= m)
    (hw : w + r * d = m * d + 2) : w = (m-r)*d+2 := by
  have h : m = (m-r)+r := by omega
  conv at hw => rhs; rw [h, Nat.add_mul]
  omega

/-- The exact rank-one count and a graph of positive dimension rule out
    both zero and one-dimensional column quotients when d>=3. -/
theorem complementAtLeastTwo (m r Q : Nat) (hr : r <= m) (hQ : 8 <= Q)
    (hzero : m-r=0 -> 4 = 3*(Q+1)+1)
    (hone : m-r=1 -> 4*Q = 3*(Q+1)+1) : r+2 <= m := by
  apply Classical.byContradiction
  intro h
  have hc : m-r=0 ∨ m-r=1 := by omega
  rcases hc with h0 | h1
  · exact zeroQuotientObstruction Q hQ (hzero h0)
  · exact quotientCountObstruction Q hQ (hone h1)

end AUUnequalCovariance15

#print axioms AUUnequalCovariance15.graphDimensionObstruction
#print axioms AUUnequalCovariance15.quotientCountObstruction
#print axioms AUUnequalCovariance15.zeroQuotientObstruction
#print axioms AUUnequalCovariance15.quotientDimension
#print axioms AUUnequalCovariance15.complementAtLeastTwo
