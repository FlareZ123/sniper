import Std

namespace SignedFiberReview12

/-- The kth digit count is at most 2^(k+2), including both signs and zero. -/
theorem digitCount (k : Nat) : 2 * 2^k + 1 <= 2^(k+2) := by
  have h : 0 < 2^k := Nat.pow_pos (by decide)
  rw [Nat.pow_add]
  simp only [show (2:Nat)^2 = 4 from rfl]
  omega

/-- The first n positions outside multiples of q have count n-n/q;
    their scaled count is at least (q-1)n. This gives the exact Hölder
    exponent in Q5.3 (with the one-position rounding constant). -/
theorem complementDensity (q n : Nat) (hq : 0 < q) :
    (q-1)*n <= q*(n-n/q) := by
  have hle : n/q <= n := Nat.div_le_self n q
  have hmul : q*(n/q) <= n := by
    rw [Nat.mul_comm]
    exact Nat.div_mul_le_self n q
  have h : q*(n-n/q) + q*(n/q) = q*n := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hle]
  have h' : (q-1)*n + n = q*n := by
    calc
      (q-1)*n + n = (q-1)*n + 1*n := by simp
      _ = ((q-1)+1)*n := by rw [Nat.add_mul]
      _ = q*n := by rw [Nat.sub_add_cancel (by omega : 1 <= q)]
  omega

/-- A common prefix of length n restricts to a common prefix of length
    n-n/q on the complement of the reserved multiples, so the first
    differing restriction index has the following exact integer bound. -/
theorem projectedFirstDifference (q n m : Nat) (hq : 0 < q)
    (h : n - n/q < m) : (q-1)*n < q*m := by
  have ha := complementDensity q n hq
  have hb : q*(n-n/q) < q*m := Nat.mul_lt_mul_of_pos_left h hq
  omega

#print axioms digitCount
#print axioms complementDensity
#print axioms projectedFirstDifference

end SignedFiberReview12
