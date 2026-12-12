import Std

namespace RootLimit12

/-- Coefficient of x^k in T_n(x), with T_0=1, T_1=x. -/
def coeff : Nat → Nat → Int
  | 0, k => if k = 0 then 1 else 0
  | 1, k => if k = 1 then 1 else 0
  | n+2, k => (match k with | 0 => 0 | j+1 => 2 * coeff (n+1) j) - coeff n k

theorem coeff_above (n k : Nat) (h : n < k) : coeff n k = 0 := by
  match n with
  | 0 => simp [coeff]; omega
  | 1 => simp [coeff]; omega
  | n+2 =>
    match k with
    | 0 => omega
    | k+1 =>
      simp only [coeff]
      rw [coeff_above (n+1) k (by omega), coeff_above n (k+1) (by omega)]
      simp
termination_by n

theorem coeff_lead (n : Nat) : coeff (n+1) (n+1) = 2^n := by
  match n with
  | 0 => decide
  | n+1 =>
    simp only [coeff]
    rw [coeff_lead n, coeff_above n (n+2) (by omega), Int.pow_succ]
    simp only [Int.sub_zero]
    exact Int.mul_comm 2 (2^n)
termination_by n

/-- The moment relation 2 E[T_n(X)] = E[X^n], n>0. -/
def moments : Nat → List Rat
  | 0 => [1]
  | n+1 =>
    let ms := moments n
    let s := (List.range (n+1)).foldl (fun acc k => acc + (coeff (n+1) k : Rat) * ms[k]!) 0
    ms ++ [-2*s / ((2 : Rat)^(n+1)-1)]

theorem moments_length (n : Nat) : (moments n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [moments, ih]

theorem initial_moments : moments 6 = [1, 0, 2/3, 0, 26/45, 0, 502/945] := by decide +kernel

/-- The order of the first nonzero endpoint jet: ceil(max(r-m,0)/2). -/
def endpointOrder (m r : Nat) : Nat := (r-m+1)/2

theorem endpoint_threshold (m r k : Nat) : endpointOrder m r ≤ k ↔ r ≤ m + 2*k := by
  unfold endpointOrder
  omega

theorem endpoint_fixed (m r : Nat) : endpointOrder m r = r ↔ r = 0 ∨ (r = 1 ∧ m = 0) := by
  unfold endpointOrder
  omega

theorem endpoint_order_decreases (m r : Nat) (h : 2 ≤ r) : endpointOrder m r < r := by
  unfold endpointOrder
  omega

#eval moments 12
#print axioms coeff_above
#print axioms coeff_lead
#print axioms moments_length
#print axioms initial_moments
#print axioms endpoint_threshold
#print axioms endpoint_fixed
#print axioms endpoint_order_decreases

end RootLimit12
