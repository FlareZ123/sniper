import Std

set_option warningAsError true

namespace LongRowPoly70

/-- Base-A decomposition, with the final quotient allowed to be unrestricted.
    This is the constant-term part of the strengthened conductor. -/
def radixValue (A n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => n % A + A * radixValue A (n / A) k

theorem radix_exact (A n k : Nat) : radixValue A n k = n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    simp only [radixValue, ih]
    exact Nat.mod_add_div n A

/-- A residue digit is a constant-term contribution of one degree-d word
    consisting only of shifts 1 and A. -/
theorem word_constant (A a b : Nat) : (1:Nat)^a * A^b = A^b := by simp

/-- If each of k individual digit-coordinate contributions is at most C,
    their total is at most k*C.  The endpoint expansion gives C=A-1. -/
theorem total_budget (C : Nat) (xs : List Nat)
    (h : ∀ x, x ∈ xs → x ≤ C) : xs.sum ≤ xs.length*C := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ C := h x (by simp)
    have ht : ∀ y, y ∈ xs → y ≤ C := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- The two budgets (k radix levels and k-1 carry levels) fit inside
    the announced (2k-1)(A-1) coordinate threshold. -/
theorem two_budgets (k C : Nat) (hk : 1 ≤ k) :
    k*C + (k-1)*C = (2*k-1)*C := by
  rw [← Nat.add_mul]
  congr 1
  omega

/-- The elementary exponential estimate used in the exceptional
    first endpoint coordinate for two-sided long-row patterns. -/
theorem first_coordinate_growth (k : Nat) (hk : 2 ≤ k) :
    8*k*k ≤ 3*4^k := by
  obtain ⟨q,hq⟩ := Nat.exists_eq_add_of_le hk
  subst k
  clear hk
  induction q with
  | zero => decide
  | succ q ih =>
    have h1 : 2+q+1 ≤ 2*(2+q) := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have h3 := Nat.mul_le_mul_left 8 h2
    have h4 := Nat.mul_le_mul_right 4 ih
    calc
      8*(2+(q+1))*(2+(q+1))
        = 8*((2+q+1)*(2+q+1)) := by simp [Nat.mul_assoc, Nat.add_assoc]
      _ ≤ 8*((2*(2+q))*(2*(2+q))) := h3
      _ = (8*(2+q)*(2+q))*(2*2) := by ac_rfl
      _ = (8*(2+q)*(2+q))*4 := by rfl
      _ ≤ (3*4^(2+q))*4 := h4
      _ = 3*4^(2+(q+1)) := by
        rw [← Nat.add_assoc, Nat.pow_succ, Nat.mul_assoc]

/-- At the final cap A=2k^2, the arithmetic threshold is exactly 64 A^2. -/
theorem threshold_identity (k : Nat) :
    256*k^4 = 64*(2*k*k)^2 := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  ac_rfl

end LongRowPoly70

#print axioms LongRowPoly70.radix_exact
#print axioms LongRowPoly70.word_constant
#print axioms LongRowPoly70.total_budget
#print axioms LongRowPoly70.two_budgets
#print axioms LongRowPoly70.first_coordinate_growth
#print axioms LongRowPoly70.threshold_identity
