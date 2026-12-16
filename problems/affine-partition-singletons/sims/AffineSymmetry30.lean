import Std

set_option maxHeartbeats 0

-- Counts for an order-16 action fixing the slice coordinate.
theorem fixed_axis_counts (n M : Nat) (h : n + M = 275)
    (hM : M ≤ 17) (hN : n % 16 = 0 ∨ n % 16 = 1) :
    n = 272 ∨ n = 273 := by omega

-- Counts for order 16 acting by minus one on the remaining axis.
-- S is the number of horizontal blocks in one representative of each
-- of the eight nonzero slice pairs. m0 is the central-slice count.
theorem flipped_axis_counts (n r b m0 S : Nat)
    (hn : n + 17*r + b = 289) (hb : b ≤ 14)
    (hmod : n % 16 = 0 ∨ n % 16 = 1)
    (hm0 : m0 ≤ 1) (hmr : m0 ≤ r)
    (hs : S ≤ 72) (hsr : S ≤ 8*r)
    (hsmall : r ≤ 7 → S ≤ 8)
    (htotal : n + m0 + 2*S = 275) :
    n = 272 ∧ r = 1 ∧ b = 0 ∧ m0 = 1 ∧ S = 1 := by omega

-- Two distinct filling directions with r,s full rows in a common
-- planar remainder force at least q-1 singleton units.
theorem parallel_columns_bound (q r s U H : Nat)
    (hS : 1 ≤ s) (hSR : s ≤ r) (hr : r < q)
    (hUnion : q*r + q*s ≤ U + r*s)
    (hCounts : H + (q-1)*r + s ≥ U) : q-1 ≤ H := by
  have hqr : q*r = (q-1)*r+r := by
    have hq : q = (q-1)+1 := by omega
    calc
      q*r = ((q-1)+1)*r := by rw [← hq]
      _ = (q-1)*r+r := by rw [Nat.add_mul, Nat.one_mul]
  have hs_mul : s*(q-r-1) ≥ q-r-1 := by
    exact Nat.le_mul_of_pos_left (q-r-1) (by omega)
  have hsplit : q*s = r*s + s + s*(q-r-1) := by
    have hq : q = r + 1 + (q-r-1) := by omega
    calc
      q*s = (r+1+(q-r-1))*s := by rw [← hq]
      _ = r*s+s+s*(q-r-1) := by rw [Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.mul_comm (q-r-1) s]
  omega

-- Jordan-3 fixed-point case: f fixed horizontal lines, q-f transverse
-- orbits of length q, so the positive hole count is at least q(q-1).
theorem jordan_count (q f N H : Nat) (hq : 1 ≤ q) (hf : 1 ≤ f)
    (hfq : f ≤ q) (hN : N = f + q*(q-f))
    (hH : H + q*N = q*q*q) : q*(q-1) ≤ H := by
  have hsplit : q*(q-f)+q*f = q*q := by
    rw [← Nat.mul_add]; congr 1; omega
  have h1 : q*f = (q-1)*f+f := by
    have hq' : q = (q-1)+1 := by omega
    calc
      q*f = ((q-1)+1)*f := by exact congrArg (fun x => x*f) hq'
      _ = (q-1)*f+f := by rw [Nat.add_mul, Nat.one_mul]
  have h2 : N + (q-1)*f = q*q := by omega
  have h3 : q*N + q*((q-1)*f) = q*(q*q) := by
    rw [← Nat.mul_add, h2]
  have h4 : q*((q-1)*f) = q*(q-1)*f := by rw [Nat.mul_assoc]
  have h5 : q*(q-1) ≤ q*(q-1)*f := Nat.le_mul_of_pos_right _ (by omega)
  have h6 : q*(q*q) = q*q*q := by rw [Nat.mul_assoc]
  omega

#print axioms fixed_axis_counts
#print axioms flipped_axis_counts
#print axioms parallel_columns_bound
#print axioms jordan_count
