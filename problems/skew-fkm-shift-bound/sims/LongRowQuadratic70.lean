import Std

set_option warningAsError true
namespace LongRowQuadratic70

/-- Two successive constant radix removals and a degree-(d-2) carry
    use d+(d-1)+(d-2)=3d-3 levels. -/
theorem three_budgets (d C : Nat) (hd : 2 ≤ d) :
    d*C+(d-1)*C+(d-2)*C=(3*d-3)*C := by
  rw [← Nat.add_mul, ← Nat.add_mul]
  congr 1
  omega

/-- Nonnegative linear residual after radix constant removal. -/
theorem linear_residual (d q0 q1 w1 : Nat)
    (hq : d*q0 ≤ q1) (hw : w1 ≤ d*q0) :
    w1 ≤ q1 := Nat.le_trans hw hq

/-- At the quadratic threshold L=160k^2, A=2k^2 and L=80A. -/
theorem cap_identity (k : Nat) : 160*k*k = 80*(2*k*k) := by
  calc
    160*k*k=(80*2)*k*k := by rfl
    _=80*(2*k*k) := by ac_rfl

/-- Flag mass dominates the conductor threshold in the high coordinates. -/
theorem high_coordinate_growth (k : Nat) (hk : 1 ≤ k) :
    2*k*k ≤ 20^k := by
  obtain ⟨q,hq⟩ := Nat.exists_eq_add_of_le hk
  subst k
  clear hk
  induction q with
  | zero => decide
  | succ q ih =>
    have h1 : 1+q+1 ≤ 2*(1+q) := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have h3 := Nat.mul_le_mul_left 2 h2
    have h4 := Nat.mul_le_mul_right 4 ih
    have h5 : 20^(1+q)*4 ≤ 20^(1+q)*20 :=
      Nat.mul_le_mul_left _ (by decide)
    calc
      2*(1+(q+1))*(1+(q+1))
        = 2*((1+q+1)*(1+q+1)) := by simp [Nat.mul_assoc, Nat.add_assoc]
      _ ≤ 2*((2*(1+q))*(2*(1+q))) := h3
      _ = (2*(1+q)*(1+q))*(2*2) := by ac_rfl
      _ = (2*(1+q)*(1+q))*4 := by rfl
      _ ≤ 20^(1+q)*4 := h4
      _ ≤ 20^(1+q)*20 := h5
      _ = 20^(1+(q+1)) := by rw [← Nat.add_assoc, Nat.pow_succ]

/-- Scalar bound for 4z/(1-z) with z≤1/20, after clearing denominators. -/
theorem small_parent_budget (a b : Nat) (h : 20*a ≤ b) :
    16*a ≤ b-a := by omega

/-- The linear-degree deficit bound, added to binom(k,2), is small enough.
    This is the denominator-cleared form of
    (5/3)(k(k-1)/2+k/5) ≤ k^2. -/
theorem final_ratio (k : Nat) (hk : 1 ≤ k) :
    5*(5*k*(k-1)+2*k) ≤ 30*k*k := by
  have hh : k*(k-1)+k=k*k := by
    calc
      k*(k-1)+k = k*(k-1)+k*1 := by simp
      _ = k*(k-1+1) := by rw [Nat.mul_add]
      _ = k*k := by congr 1; omega
  have h2 : 25*(k*(k-1))+25*k=25*(k*k) := by rw [← Nat.mul_add, hh]
  have h3 := Nat.mul_le_mul_right (k*k) (by decide : 25 ≤ 30)
  calc
    5*(5*k*(k-1)+2*k)
        = 5*(5*k*(k-1))+5*(2*k) := by rw [Nat.mul_add]
    _ = (5*5)*(k*(k-1))+(5*2)*k := by
      congr 1 <;> ac_rfl
    _ = 25*(k*(k-1))+10*k := by rfl
    _ ≤ 25*(k*(k-1))+25*k :=
      Nat.add_le_add_left (Nat.mul_le_mul_right k (by decide : 10 ≤ 25)) _
    _ = 25*(k*k) := h2
    _ ≤ 30*(k*k) := h3
    _ = 30*k*k := by rw [Nat.mul_assoc]

end LongRowQuadratic70

#print axioms LongRowQuadratic70.three_budgets
#print axioms LongRowQuadratic70.linear_residual
#print axioms LongRowQuadratic70.cap_identity
#print axioms LongRowQuadratic70.high_coordinate_growth
#print axioms LongRowQuadratic70.small_parent_budget
#print axioms LongRowQuadratic70.final_ratio
