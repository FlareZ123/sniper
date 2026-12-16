import Std

/-! Arithmetic of the all-order sign theorem. The analytic Hankel inertia
    and polynomial kernel statements are hypotheses in the manuscript,
    not Lean conclusions. -/
namespace AllWronskianSigns142

def triangular : Nat → Nat
  | 0 => 0
  | n+1 => triangular n + n

def minority (m : Nat) : Nat := (m+1)/2

def actualNeg (m t : Nat) : Nat :=
  if m % 2 = 0 then m/2 else m+t-minority m

/-- The recursive sum is exactly the determinant row-sign exponent. -/
theorem twice_triangular (r : Nat) : 2 * triangular r = r * (r-1) := by
  induction r with
  | zero => rfl
  | succ n ih =>
    rw [triangular, Nat.mul_add, ih]
    cases n with
    | zero => decide
    | succ k =>
      simp only [Nat.succ_sub_one, Nat.succ_mul, Nat.mul_succ]
      omega

/-- The parity of r(r-1)/2, expressed as a sum, is floor(r/2) mod 2. -/
theorem triangular_parity (r : Nat) : triangular r % 2 = (r/2)%2 := by
  induction r with
  | zero => rfl
  | succ n ih =>
    rw [triangular]
    by_cases hn : n % 2 = 0 <;> omega

/-- For t extra majority pivots, the Wronskian sign is (-1)^floor(t/2). -/
theorem full_sign_parity (m t : Nat) :
    (triangular (m+t) + actualNeg m t) % 2 = (t/2)%2 := by
  have ht := triangular_parity (m+t)
  unfold actualNeg minority
  split <;> omega

/-- The removed top block uses exactly ceil(p/2) minority indices. -/
theorem top_block_minority (m p : Nat) (hp : p ≤ m) :
    minority m = (if m % 2 = 0 then (m-p)/2 else (m-p+1)/2) + (p+1)/2 := by
  unfold minority
  split <;> omega

/-- After restriction, the lower slow-block polynomial space is large enough. -/
theorem remaining_slow_dimension (m p r : Nat) (hp : p ≤ m) (hr : m ≤ r) :
    m-p ≤ r-(p+1)/2 := by omega

/-- Dimension of the lifted strict-sign subspace. -/
theorem majority_dimension (r k u : Nat) (hu : u ≤ k) (hk : k ≤ r) :
    (r-u)-(k-u) = r-k := by omega

/-- Finite-support nullspace polynomial bound in the ordinary case. -/
theorem ordinary_finite_kernel_bound (m j r : Nat) (hr : m < r)
    (hj : r ≤ m+j) : r-1-m < j := by omega

/-- When one atom merges with the largest slow pole, there is one extra
    confluent coordinate and one fewer separate tail atom. -/
theorem merged_finite_kernel_bound (m j r : Nat) (hr : m+1 < r)
    (hj : r ≤ m+j) : r-1-(m+1) < j-1 := by omega

theorem merged_total_rank (m j : Nat) (hj : 0 < j) :
    m+1+(j-1) = m+j := by omega

end AllWronskianSigns142

#print axioms AllWronskianSigns142.twice_triangular
#print axioms AllWronskianSigns142.triangular_parity
#print axioms AllWronskianSigns142.full_sign_parity
#print axioms AllWronskianSigns142.top_block_minority
#print axioms AllWronskianSigns142.remaining_slow_dimension
#print axioms AllWronskianSigns142.majority_dimension
#print axioms AllWronskianSigns142.ordinary_finite_kernel_bound
#print axioms AllWronskianSigns142.merged_finite_kernel_bound
#print axioms AllWronskianSigns142.merged_total_rank
