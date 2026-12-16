import Std

namespace PrefixQuota13

-- Exact bounded rounding on prefix residues.  This is the arithmetic core;
-- choosing residues and constructing the lattice correction are analytic.
theorem bounded_prefix_step (d prev next x : Int)
    (hd : 0 < d) (hp : 0 ≤ prev ∧ prev < d)
    (hn : 0 ≤ next ∧ next < d) (hx : d ≤ x) :
    0 < x + next - prev ∧
      -d < (x + next - prev) - x ∧
      (x + next - prev) - x < d := by omega

theorem prefix_residue_congruence (d prev next x c k : Int)
    (h : (next - prev - ((c - 1) * x + k)) % d = 0) :
    ((x + next - prev) - (c*x+k)) % d = 0 := by
  have he : (x + next - prev) - (c*x+k) = next - prev - ((c-1)*x+k) := by
    rw [Int.sub_mul]
    omega
  rw [he, h]

-- If consecutive prefix allocations are t*ones + bounded signed corrections,
-- the difference is a nonnegative literal slot quota.
theorem quota_nonnegative (t0 t1 e0 e1 C : Int)
    (h : 2*C ≤ t1-t0) (h0 : e0 ≤ C) (h1 : -C ≤ e1) :
    0 ≤ (t1+e1)-(t0+e0) := by omega

theorem quota_endpoint (s e0 e1 : Int) (h0 : e0=0) (h1 : e1=0) :
    (s+e1)-(0+e0)=s := by omega

-- A prefix perturbation by a two-coordinate transfer of size at most d
-- increases the prefix discrepancy bound from d to 2d.
theorem transfer_prefix_bound (d p z : Int)
    (hp : -d ≤ p ∧ p ≤ d) (hz : -d ≤ z ∧ z ≤ d) :
    -2*d ≤ p-z ∧ p-z ≤ 2*d := by omega

theorem reserve_surplus (s used small extra : Nat)
    (h : used + small + extra ≤ s) : extra ≤ s - used - small := by omega

-- A capacity failure for a next item of size w is impossible if the residual
-- capacity is at least w+(k-1)(B-1), with w≤B and k positive.
-- We formulate the multiplication rearrangement explicitly, to avoid any
-- use of unproved nonlinear arithmetic tactics.
theorem greedy_failure_impossible (k w B : Nat)
    (hk : 0 < k) (hw : 0 < w) (hB : w ≤ B) :
    k*(w-1) < w + (k-1)*(B-1) := by
  have hk' : k = (k-1)+1 := by omega
  have hmul : (k-1)*(w-1) ≤ (k-1)*(B-1) :=
    Nat.mul_le_mul_left _ (Nat.sub_le_sub_right hB 1)
  calc
    k*(w-1) = ((k-1)+1)*(w-1) := by rw [← hk']
    _ = (k-1)*(w-1)+(w-1) := by rw [Nat.add_mul, Nat.one_mul]
    _ < w+(k-1)*(B-1) := by omega

-- Source unit pair grows a small positive mass while a balanced reserve is
-- equal on the two sides.  These are arithmetic facts independent of graph size.
theorem small_growth (x a : Nat) (hx : 0 < x) (ha : 2 ≤ a) :
    2*x ≤ a*x ∧ x < a*x := by
  have h := Nat.mul_le_mul_right x ha
  omega

theorem large_reserve (G remainder : Nat) : G ≤ G+remainder := by omega

-- Dividing both coordinate masses by a common modulus is compatible with
-- the literal residue rule; here the elementary integer equalities witness it.
theorem modular_multiplier_preserves (c D x y q t : Int)
    (hc : c = 1 + D*q) (hy : y = c*x + D*t) :
    y-x = D*(q*x+t) := by
  rw [hy, hc, Int.add_mul, Int.one_mul, Int.mul_assoc, Int.mul_add]
  omega

#print axioms bounded_prefix_step
#print axioms prefix_residue_congruence
#print axioms quota_nonnegative
#print axioms quota_endpoint
#print axioms transfer_prefix_bound
#print axioms reserve_surplus
#print axioms greedy_failure_impossible
#print axioms small_growth
#print axioms large_reserve
#print axioms modular_multiplier_preserves
end PrefixQuota13
