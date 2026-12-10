import Std

set_option warningAsError true
namespace RetractLinearFieldCritic

/-- With N=2n+3 the unrefined rank-two exponent is m-3. -/
theorem rank_two_exponent (n m : Int) :
    (2*n+3)+m-2*((2*n+3)-n) = m-3 := by omega

/-- A rank-two block completion saves k-2 independent scalar choices. -/
theorem rank_two_refined (m k : Int) (hk : m+2 ≤ k) :
    m-3-(k-2) ≤ -3 := by omega

/-- Rank at least three, with at most two nonzero early edges. -/
theorem higher_rank_small_support (n m r : Int)
    (hn : 2 ≤ n) (hm : m ≤ 2) (hr : 3 ≤ r) :
    (2*n+3)+m-r*(n+3) ≤ -6 := by
  have h := Int.mul_le_mul_of_nonneg_right hr (show 0 ≤ n+3 by omega)
  omega

/-- For at least three nonzero early edges, rank is at least their count.
    The loss per extra edge is at least four powers of q. -/
theorem higher_support_tail (n m r : Int)
    (hn : 2 ≤ n) (hm : 3 ≤ m) (hr : m ≤ r) :
    (2*n+3)+m-r*(n+3) ≤ -1-4*(m-2) := by
  have h := Int.mul_le_mul_of_nonneg_right hr (show 0 ≤ n+3 by omega)
  have h' := Int.mul_le_mul_of_nonneg_left (show 4 ≤ n+2 by omega) (show 0 ≤ m-2 by omega)
  simp only [Int.sub_mul, Int.mul_add] at h' h ⊢
  omega

/-- The six-term union bound, after multiplication by q^6, is strictly
    below q^6 when q >= 32 N. The mathematical counting steps that give
    the six summands are analytic, not asserted as Lean axioms. -/
theorem scaled_union_bound (N q : Nat) (hN : 1 ≤ N) (hq : 32*N ≤ q) :
    2*q^5 + 2*(N+1)*q + 2*N*q^5 + 6*N^3*q^3 +
      6*N^3 + 4*N^4*q < q^6 := by
  have hNq : N ≤ q := by omega
  have hq1 : 1 ≤ q := by omega
  have hq5 : q ≤ q^5 := by
    have h := Nat.pow_le_pow_right hq1 (show 1 ≤ 5 by decide)
    simpa using h
  have hq3 : q^3 ≤ q^5 := Nat.pow_le_pow_right hq1 (by decide)
  have hq4 : q^4 ≤ q^5 := Nat.pow_le_pow_right hq1 (by decide)
  have hN2 : N^2 ≤ q^2 := Nat.pow_le_pow_left hNq 2
  have hN3 : N^3 ≤ q^3 := Nat.pow_le_pow_left hNq 3
  have hA : 2*q^5 ≤ 2*N*q^5 := by
    exact Nat.mul_le_mul_right _ (by omega)
  have hB : 2*(N+1)*q ≤ 4*N*q^5 := by
    exact Nat.mul_le_mul (by omega) hq5
  have hC : 6*N^3*q^3 ≤ 6*N*q^5 := by
    calc
      6*N^3*q^3 = (6*N)*(N^2*q^3) := by simp [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (6*N)*(q^2*q^3) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hN2)
      _ = 6*N*q^5 := by rw [← Nat.pow_add]
  have hD : 6*N^3 ≤ 6*N*q^5 := by
    calc
      6*N^3 = (6*N)*N^2 := by simp [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (6*N)*q^2 := Nat.mul_le_mul_left _ hN2
      _ ≤ 6*N*q^5 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hq1 (by decide))
  have hE : 4*N^4*q ≤ 4*N*q^5 := by
    calc
      4*N^4*q = (4*N)*(N^3*q) := by simp [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (4*N)*(q^3*q) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hN3)
      _ ≤ 4*N*q^5 := by
        apply Nat.mul_le_mul_left
        rw [← Nat.pow_succ]
        exact hq4
  have hsum : 2*q^5 + 2*(N+1)*q + 2*N*q^5 + 6*N^3*q^3 +
      6*N^3 + 4*N^4*q ≤ 24*(N*q^5) := by
    simp only [Nat.mul_assoc] at hA hB hC hD hE ⊢
    omega
  have hstrict : 24*N < q := by omega
  have hp : 0 < q^5 := Nat.pow_pos (by omega : 0 < q)
  have hlast := Nat.mul_lt_mul_of_pos_right hstrict hp
  rw [Nat.mul_assoc 24 N, ← Nat.pow_succ'] at hlast
  exact Nat.lt_of_le_of_lt hsum hlast

#print axioms rank_two_exponent
#print axioms rank_two_refined
#print axioms higher_rank_small_support
#print axioms higher_support_tail
#print axioms scaled_union_bound
end RetractLinearFieldCritic
