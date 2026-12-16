import Std

namespace KernelRankTransition89

-- The exact restricted-invariants identity gives the scalar inequality
-- q*s + (k-1)*t <= q*h, where k=d(K) >= 1.
theorem kernel_invariant_gain (q s h t k : Nat) (hq : 0 < q)
    (hdim : q*s+(k-1)*t ≤ q*h) : s ≤ h ∧ (k-1)*t ≤ q*(h-s) := by
  have hsh : s ≤ h := by
    by_cases hl : s ≤ h
    · exact hl
    · have hlt : q*h < q*s := Nat.mul_lt_mul_of_pos_left (by omega) hq
      omega
  constructor
  · exact hsh
  · have heq : h=s+(h-s) := by omega
    rw [heq,Nat.mul_add] at hdim
    omega

theorem kernel_rank_bound (q s h t k z : Nat) (hq : 0 < q)
    (hdim : q*s+(k-1)*t ≤ q*h) (hz : z+s=t+h) :
    t ≤ z ∧ (k-1)*t ≤ q*(z-t) := by
  obtain ⟨hsh,hgain⟩ := kernel_invariant_gain q s h t k hq hdim
  have hzt : z-t=h-s := by omega
  constructor
  · omega
  · simpa [hzt] using hgain

theorem noncyclic_kernel_strict (q s h t k z : Nat)
    (hq : 0 < q) (ht : 0 < t) (hk : 2 ≤ k) (hdim : q*s+(k-1)*t ≤ q*h)
    (hz : z+s=t+h) : t+1 ≤ z := by
  obtain ⟨htz,hgain⟩ := kernel_rank_bound q s h t k z hq hdim hz
  have hp : 0 < (k-1)*t := Nat.mul_pos (by omega) ht
  by_cases he : z=t
  · simp [he] at hgain
    omega
  · omega

theorem noncyclic_kernel_large_gain (q s h t k z p : Nat)
    (hq : 0 < q) (hk : 2 ≤ k) (ht : p*q ≤ t)
    (hdim : q*s+(k-1)*t ≤ q*h) (hz : z+s=t+h) : t+p ≤ z := by
  obtain ⟨htz,hgain⟩ := kernel_rank_bound q s h t k z hq hdim hz
  have hkt : t ≤ (k-1)*t := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_right t (show 1 ≤ k-1 by omega)
  have hmul : q*p ≤ q*(z-t) := by
    rw [Nat.mul_comm q p]
    omega
  have hlt : p ≤ z-t := by
    by_cases hh : p ≤ z-t
    · exact hh
    · have hbad : q*(z-t) < q*p := Nat.mul_lt_mul_of_pos_left (by omega) hq
      omega
  omega

-- For a regular quotient module of multiplicity a, the direct cocycle
-- count is a*(q-1+k). This is the kernel-rank estimate at equality.
theorem regular_quotient_exact (a q k : Nat) (hq : 1 ≤ q) (hk : 1 ≤ k) :
    a*(q-1+k)=a*q+a*(k-1) := by
  have h : q-1+k=q+(k-1) := by omega
  rw [h,Nat.mul_add]

-- If the short-block count beta is positive, a cyclic maximal kernel
-- stratum has gain at least one, independent of the kernel choice.
theorem cyclic_kernel_short_block (r a b : Nat) (ha : a < b) :
    r+1 ≤ r+(b-a) := by omega

theorem cyclic_boundary_strict (r z a : Nat) (hz : r ≤ z) (ha : 1 ≤ a) :
    r+1 ≤ z+a := by omega

theorem strengthened_boundary_strict (r z a : Nat) (hz : r ≤ z) (ha : 2 ≤ a) :
    r+1 < z+a := by omega

theorem faithful_boundary (r L c : Nat) (hc : L=c) (hr : L ≤ r) : r-L+c=r := by omega

theorem earlier_faithful_boundary (r L c : Nat) (hc : L+1=c) (hr : L ≤ r) :
    r-L+c=r+1 := by omega

#print axioms kernel_invariant_gain
#print axioms kernel_rank_bound
#print axioms noncyclic_kernel_strict
#print axioms noncyclic_kernel_large_gain
#print axioms regular_quotient_exact
#print axioms cyclic_kernel_short_block
#print axioms cyclic_boundary_strict
#print axioms strengthened_boundary_strict
#print axioms faithful_boundary
#print axioms earlier_faithful_boundary

end KernelRankTransition89
