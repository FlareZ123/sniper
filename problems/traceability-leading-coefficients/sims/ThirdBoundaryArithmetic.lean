import Std

namespace ThirdBoundary

-- Exact critical capacity: two singleton providers and t-2 double providers.
theorem medium_capacity (t : Nat) (ht : 3 ≤ t) :
    (t+1)*(t+1) = t*t+3 + (2*t-2) := by
  have h : (t+1)*(t+1) = t*t + 2*t + 1 := by
    simp [Nat.add_mul, Nat.mul_add]
    omega
  omega

theorem disjoint_double_capacity (t : Nat) (ht : 2 ≤ t) :
    t*t+3 + 2*t ≤ (t+1)*(t+2) := by
  have h : (t+1)*(t+2) = t*t + 3*t + 2 := by
    simp [Nat.add_mul, Nat.mul_add]
    omega
  omega

theorem packing_factor (n : Nat) (hn : 12 ≤ n) :
    n*(n-1) ≤ 2*((n-2)*(n-3)) ∧
    (n-1)*(n-2) ≤ 2*((n-3)*(n-4)) ∧
    (n-2)*(n-3) ≤ 2*((n-4)*(n-5)) := by
  let k := n-12
  have h0 : n = k+12 := by omega
  have h1 : n-1 = k+11 := by omega
  have h2 : n-2 = k+10 := by omega
  have h3 : n-3 = k+9 := by omega
  have h4 : n-4 = k+8 := by omega
  have h5 : n-5 = k+7 := by omega
  rw [h1,h2,h3,h4,h5,h0]
  simp [Nat.add_mul, Nat.mul_add]
  omega

-- 2D≤q² implies 2D²≤Dq².
theorem deficit (D Q : Nat) (h : 2*D ≤ Q) :
    2*D*D ≤ D*Q := by
  have h' := Nat.mul_le_mul_left D h
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'

#print axioms medium_capacity
#print axioms disjoint_double_capacity
#print axioms packing_factor
#print axioms deficit
end ThirdBoundary
