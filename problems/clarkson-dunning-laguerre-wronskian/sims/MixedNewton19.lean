import Std

/-! Arithmetic support for Agent 19's mixed Newton-polygon proof.
The analytic Wronskian/minor factorization and root convergence are not formalized. -/

namespace MixedNewton19

theorem degree_identity (H B r a c : Int) :
    (H-a)*(B-a)+(r-c)*(H-a-c) =
      (H-a-c)*(B+r-a-c)+(B-a)*c := by
  grind

theorem order_range (H B r a c : Int)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hab : a ≤ B)
    (hcr : c ≤ r) (hch : c ≤ H-a) :
    0 ≤ a+c ∧ a+c ≤ H ∧ a+c ≤ B+r := by omega

theorem equality_pattern (B a c : Int)
    (_ha : 0 ≤ a) (hc : 0 ≤ c) (hab : a ≤ B)
    (he : (B-a)*c=0) :
    a = min B (a+c) := by
  rcases Int.mul_eq_zero.mp he with h | h
  · have hh : B = a := by omega
    rw [hh]
    simp [Int.min_def]
    omega
  · rw [h, Int.add_zero]
    simp [Int.min_def]
    omega

theorem edge_length (H K v : Int) :
    (H-v+1)*(K-v+1)-(H-v)*(K-v)=H+K-2*v+1 := by
  grind

theorem shell_positive (H K v : Int) (hH : v ≤ H) (hK : v ≤ K) :
    0 < H+K-2*v+1 := by omega

theorem duplicate_parity_twice (c : Int) :
    -c*(c-1) + c*(c+1) + 2*c = 4*c := by
  grind

theorem cancellation_family (x1 x2 m : Int) :
    (x2+1)*(x2-m)-(x1+1)*(x1-m)
    = (x2-x1)*(x1+x2+1-m) := by grind

theorem cancellation_iff (x1 x2 m : Int) (h : x1 < x2) :
    (x2+1)*(x2-m) = (x1+1)*(x1-m) ↔ m = x1+x2+1 := by
  constructor
  · intro hEq
    have hz : (x2-x1)*(x1+x2+1-m) = 0 := by
      rw [← cancellation_family, hEq, Int.sub_self]
    rcases Int.mul_eq_zero.mp hz with hbad | hgood
    · omega
    · omega
  · intro hEq
    rw [hEq]
    grind

theorem quartic_perturbation (z d : Int) :
    (z^4-4*d*z^3+6*d^2*z^2+4*d*(1-d^2)*z+d^2*(d^2-1))
      + 4*d*(d^2-1)*z =
    z^4-4*d*z^3+6*d^2*z^2+d^2*(d^2-1) := by grind

theorem perturbation_agrees (z d : Int)
    (h : d = -1 ∨ d=0 ∨ d=1) :
    4*d*(d^2-1)*z=0 := by
  rcases h with h|h|h <;> rw [h] <;> grind

end MixedNewton19

#print axioms MixedNewton19.degree_identity
#print axioms MixedNewton19.order_range
#print axioms MixedNewton19.equality_pattern
#print axioms MixedNewton19.edge_length
#print axioms MixedNewton19.shell_positive
#print axioms MixedNewton19.duplicate_parity_twice
#print axioms MixedNewton19.cancellation_family
#print axioms MixedNewton19.cancellation_iff
#print axioms MixedNewton19.quartic_perturbation
#print axioms MixedNewton19.perturbation_agrees
