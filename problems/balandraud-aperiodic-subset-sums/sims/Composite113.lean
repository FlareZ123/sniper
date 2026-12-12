import Std

namespace Composite113
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A proper-period lift with at most 1/3 occupancy and >3/5 residual terms.
theorem occupied_lift (m c N : Nat) (h : 3*m <= 5*c) (hN : 2 <= N) :
    m*m + 2*m + 4 <= 4*N + 3*(c*c) + 2*N*c := by
  have hsq := Nat.mul_le_mul h h
  have hsq' : 9*(m*m) <= 25*(c*c) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hsq
  have h0 : 25*(c*c) <= 27*(c*c) := Nat.mul_le_mul_right _ (by decide)
  have h1 : m*m <= 3*(c*c) := by omega
  have h2 : 2*m <= 4*c := by omega
  have h3 : 4*c <= 2*N*c := Nat.mul_le_mul_right c (by omega)
  omega

-- In the sparse reduction the starting subgroup contributes >N/2.
theorem sparse_product (m c N : Nat) (h : 9*m <= 10*c) (hN : 3 <= N) :
    2*(m*m + 2*m + 4) <= 4*N + 3*(c*c) + 2*N*c := by
  have hs := Nat.mul_le_mul h h
  have hs' : 81*(m*m) <= 100*(c*c) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hs
  have h0 : 200*(c*c) <= 243*(c*c) := Nat.mul_le_mul_right _ (by decide)
  have h1 : 2*(m*m) <= 3*(c*c) := by omega
  have h2 : 4*m <= 6*c := by omega
  have h3 : 6*c <= 2*N*c := Nat.mul_le_mul_right c (by omega)
  omega

-- Weighted collisions: even and odd occupancies obey the same pair bound.
theorem pairs_bound (n : Nat) : n*(n-1) <= 4*(n*n/4) := by
  by_cases hn : n <= 2
  · have hn' : n=0 ∨ n=1 ∨ n=2 := by omega
    rcases hn' with h|h|h <;> subst n <;> decide
  · have hd : n*n = n*(n-1)+n := by
      calc
        n*n = n*((n-1)+1) := by rw [show n-1+1=n by omega]
        _ = n*(n-1)+n := by simp [Nat.mul_add]
    have hmod : n*n%4 < 4 := Nat.mod_lt _ (by decide)
    have hdiv := Nat.mod_add_div (n*n) 4
    omega

-- Convenient explicit constants used by the p^2 proof.
theorem numerical_constants :
    500 > 22*22 ∧ 5*22>3*32 ∧ 10000>4000 ∧
    9*9*100 < 500*10000 ∧ 6*10 < 10000 ∧ 8*500 > 8 := by decide

end Composite113
#print axioms Composite113.occupied_lift
#print axioms Composite113.sparse_product
#print axioms Composite113.pairs_bound
#print axioms Composite113.numerical_constants
