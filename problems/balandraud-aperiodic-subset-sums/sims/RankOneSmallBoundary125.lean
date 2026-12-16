import Std

-- The numerical layer payment: if every fibre contains at least L elements,
-- and z of q fibres are full, the sum is q*L+(h-L)*z.
theorem fibre_payment (q h L z : Nat) (hz : z <= q) (hL : L <= h) :
    z*h + (q-z)*L = q*L + z*(h-L) := by
  have hq : q = z + (q-z) := by omega
  have hh : h = L + (h-L) := by omega
  have h1 : z*h = z*L + z*(h-L) := by
    calc
      z*h = z*(L+(h-L)) := congrArg (fun x => z*x) hh
      _ = _ := Nat.mul_add ..
  have h2 : q*L = z*L+(q-z)*L := by
    calc
      q*L = (z+(q-z))*L := congrArg (fun x => x*L) hq
      _ = _ := Nat.add_mul ..
  omega

-- A short AP with s directions and p extra paired directions pays F(s+p).
-- The doubled triangular margin is the square of the imbalance.
theorem triangular_margin (s p : Int) :
    2*(s*(s+1)+p*(p+1)) - ((s+p)*(s+p)+2*(s+p)) = (s-p)*(s-p) := by
  simp [Int.mul_add, Int.add_mul, Int.mul_sub, Int.mul_comm]
  omega

-- The at-most-one-heavy-bin bound in an odd h=2r+1 subgroup.
-- If one bin has r+1+e points, each other bin has at most r-e.
theorem heavy_bins (r e k : Nat) (he : e <= r) (hk : 2 <= k) :
    (r+1+e) + (k-1)*(r-e) <= k*r+1 := by
  have hr : r = (r-e)+e := by omega
  have hkk : k = (k-1)+1 := by omega
  have hp : e <= (k-1)*e := by
    have H : 1 <= k-1 := by omega
    simpa using Nat.mul_le_mul_right e H
  have h1 : k*r = (k-1)*(r-e) + (k-1)*e + r := by
    calc
      k*r = ((k-1)+1)*r := congrArg (fun x => x*r) hkk
      _ = (k-1)*r+r := by rw [Nat.add_mul, Nat.one_mul]
      _ = (k-1)*((r-e)+e)+r := congrArg (fun x => (k-1)*x+r) hr
      _ = _ := by rw [Nat.mul_add]
  omega

#print axioms fibre_payment
#print axioms triangular_margin
#print axioms heavy_bins
