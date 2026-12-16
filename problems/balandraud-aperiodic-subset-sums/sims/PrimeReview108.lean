import Std

namespace PrimeReview108
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) : Nat := (m*m+2*m+3)/4+1
def growth (n : Nat) : Nat := (n/2)*((n+1)/2)
def tri (n : Nat) : Nat := n*(n+1)/2

theorem threshold (m z : Nat) : need m <= z ↔ m*(m+2)+4 <= 4*z := by
  unfold need
  rw [Nat.mul_add]
  omega

theorem authorThreshold (m : Nat) : need m = (m+1)^2/4+1 := by
  have h : ∃ t : Nat, m=2*t ∨ m=2*t+1 := ⟨m/2, by omega⟩
  obtain ⟨t, ht | ht⟩ := h
  · subst m
    unfold need
    rw [Nat.pow_two]
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    rw [show 2*t*(2*t)=4*(t*t) by ac_rfl]
    omega
  · subst m
    unfold need
    rw [Nat.pow_two]
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    rw [show 2*t*(2*t)=4*(t*t) by ac_rfl]
    omega

-- Useful independent exact parity identities: each occupied affine line with
-- n points supplies floor(n^2/4) restricted-sum growth and at most twice that
-- many unordered pairs.  The origin debit is never more than one extra point.
theorem growth_square (n : Nat) : growth n = n*n/4 := by
  unfold growth
  have hn : n=2*(n/2) ∨ n=2*(n/2)+1 := by omega
  rcases hn with h | h
  · let t := n/2
    have ht : n=2*t := h
    rw [ht]
    have h1 : (2*t)/2=t := by omega
    have h2 : (2*t+1)/2=t := by omega
    rw [h1,h2,show (2*t)*(2*t)=4*(t*t) by ac_rfl]
    omega
  · let t := n/2
    have ht : n=2*t+1 := h
    rw [ht]
    have h1 : (2*t+1)/2=t := by omega
    have h2 : (2*t+1+1)/2=t+1 := by omega
    rw [h1,h2]
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    rw [show 2*t*(2*t)=4*(t*t) by ac_rfl]
    omega

theorem pair_bound (n : Nat) : n*(n-1) <= 4*growth n := by
  rw [growth_square]
  cases n with
  | zero => decide
  | succ k =>
    rw [show k+1-1=k by omega]
    have h : (k+1)*(k+1)=(k+1)*k+k+1 := by
      simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
      omega
    rw [h]
    by_cases hk : k>=2
    · omega
    · have hsmall : k=0 ∨ k=1 := by omega
      rcases hsmall with hsmall | hsmall <;> subst k <;> decide

theorem origin_loss (n : Nat) : n <= 2*growth n+1 := by
  rw [growth_square]
  by_cases hn : n<=1
  · omega
  · have h : 2*n<=n*n := Nat.mul_le_mul_right n (by omega)
    omega

theorem bin_cost (n : Nat) (hn : 2<=n) : n <= 2*growth n := by
  rw [growth_square]
  by_cases h3 : n>=3
  · have h : 3*n<=n*n := Nat.mul_le_mul_right n h3
    omega
  · have h : n=2 := by omega
    subst n
    decide

theorem grow_ge_debit (n : Nat) : n-1 <= growth n := by
  rw [growth_square]
  cases n with
  | zero => decide
  | succ k =>
    by_cases hk : k<=1
    · have h : k=0 ∨ k=1 := by omega
      rcases h with h | h <;> subst k <;> decide
    · have h : (k-1)*(k-1) + 4*k = (k+1)*(k+1) := by
        have hk' : k=k-1+1 := by omega
        conv => lhs; arg 2; rw [hk']
        conv => rhs; rw [hk']
        simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
        omega
      omega

-- Exact product sufficient for the sparse case with a lifted subgroup of rank >=2.
theorem sparse_product (N L c m : Nat) (hN : N>=4) (hNL : N>=8*L)
    (hc : 2*c>m) (hL : L>0) :
    (2*N+N*c)*(2*L)+N*c*c > (m*(m+2)+4)*(2*L) := by
  have hm : m*m<4*(c*c) := by
    have := Nat.mul_lt_mul_of_pos_right hc (show m+2*c>0 by omega)
    simp only [Nat.mul_add] at this
    rw [show m*(2*c)=2*(m*c) by ac_rfl,
        show 2*c*m=2*(m*c) by ac_rfl,
        show 2*c*(2*c)=4*(c*c) by ac_rfl] at this
    omega
  have hNcc : 8*L*(c*c)<=N*(c*c) := Nat.mul_le_mul_right (c*c) hNL
  have hNc : 4*c<=N*c := Nat.mul_le_mul_right c hN
  have h1 : m*m+2*m+4 < 2*N+4*(c*c)+N*c := by omega
  have h2 : (m*(m+2)+4)* (2*L) < (2*N+4*(c*c)+N*c)*(2*L) := by
    rw [Nat.mul_add, Nat.mul_comm m 2]
    exact Nat.mul_lt_mul_of_pos_right h1 (show 2*L>0 by omega)
  have h3 : 4*(c*c)*(2*L)<=N*c*c := by
    rw [show 4*(c*c)*(2*L)=8*L*(c*c) by ac_rfl,
        show N*c*c=N*(c*c) by ac_rfl]
    exact hNcc
  calc
    (m*(m+2)+4)*(2*L) < (2*N+4*(c*c)+N*c)*(2*L) := h2
    _ = (2*N+N*c)*(2*L) + (4*(c*c))*(2*L) := by
      simp only [Nat.add_mul]
      omega
    _ <= (2*N+N*c)*(2*L)+N*c*c := Nat.add_le_add_left h3 _

end PrimeReview108
#print axioms PrimeReview108.threshold
#print axioms PrimeReview108.authorThreshold
#print axioms PrimeReview108.growth_square
#print axioms PrimeReview108.pair_bound
#print axioms PrimeReview108.origin_loss
#print axioms PrimeReview108.bin_cost
#print axioms PrimeReview108.grow_ge_debit
#print axioms PrimeReview108.sparse_product
