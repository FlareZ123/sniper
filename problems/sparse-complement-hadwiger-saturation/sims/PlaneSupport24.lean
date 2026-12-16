import Lean

namespace PlaneSupport24

-- All variables in these arithmetic lemmas are integers.  The geometric
-- matching argument and its Hall repairs are not represented in this file.
theorem support_count (p j t u : Int)
    (hv : 2*j+t ≤ p) (ha : 3*j ≤ p-t+u) :
    0 ≤ p-2*j-t ∧ j-u ≤ p-2*j-t := by omega

theorem improving_support (p q j : Int)
    (h : (p-q)/2 < j) : p-2*j ≤ q-1 := by omega

theorem capacity_slack (c e t T u j : Int)
    (hc : 1 ≤ c) (ht : t ≤ T) (hu : u ≤ c*t+e)
    (hj : j ≤ u+T-t) : j ≤ c*T+e := by
  have h : T-t ≤ c*(T-t) := by
    simpa using Int.mul_le_mul_of_nonneg_right hc (by omega : 0 ≤ T-t)
  rw [Int.mul_sub] at h
  omega

theorem capacity_linear (c e p j : Int) :
    j ≤ c*(p-2*j)+e ↔ (2*c+1)*j ≤ c*p+e := by
  rw [Int.mul_sub, ← Int.mul_assoc, Int.mul_comm c 2,
    Int.add_mul, Int.one_mul]
  omega

theorem pair_budget_zero (p j t u : Int)
    (hj : 0 < j) (hp : p = 2*j) (ht : 0 ≤ t)
    (hv : 2*j+t ≤ p) (hu : t=0 → u=0)
    (ha : 3*j ≤ p-t+u) : False := by
  have ht0 : t=0 := by omega
  have hu0 := hu ht0
  omega

theorem even_horizon_even_k (p q k : Int)
    (hp : p=q*q+q+1-k) :
    (q+1)*(p-q+1) ≤ q*p ↔ q+2 ≤ k := by
  rw [Int.mul_add, Int.mul_sub, Int.add_mul, Int.add_mul,
    Int.one_mul, Int.one_mul, Int.mul_one]
  omega

theorem even_horizon_odd_k (p q k : Int)
    (hp : p=q*q+q+1-k) :
    (q+1)*(p-q+2) ≤ q*p ↔ 2*q+3 ≤ k := by
  rw [Int.mul_add, Int.mul_sub, Int.add_mul, Int.add_mul,
    Int.add_mul, Int.one_mul, Int.one_mul, Int.one_mul]
  rw [Int.mul_comm q 2]
  omega

theorem odd_horizon_odd_k (p q k : Int)
    (hp : p=q*q+q+1-k) :
    q*(p-q+1) ≤ (q-1)*p+2 ↔ 2*q-1 ≤ k := by
  rw [Int.mul_add, Int.mul_sub, Int.mul_one, Int.sub_mul, Int.one_mul]
  omega

theorem odd_horizon_even_k (p q k : Int)
    (hp : p=q*q+q+1-k) :
    q*(p-q+2) ≤ (q-1)*p+2 ↔ 3*q-1 ≤ k := by
  rw [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.one_mul, Int.mul_comm q 2]
  omega

#print axioms support_count
#print axioms improving_support
#print axioms capacity_slack
#print axioms capacity_linear
#print axioms pair_budget_zero
#print axioms even_horizon_even_k
#print axioms even_horizon_odd_k
#print axioms odd_horizon_odd_k
#print axioms odd_horizon_even_k
end PlaneSupport24
