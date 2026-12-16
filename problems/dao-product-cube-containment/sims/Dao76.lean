import Std
theorem monomial_pigeonhole (a b c d : Nat) :
  ¬ ((2*(a+b+c+d) < 3*a) ∧ (2*(a+b+c+d) < 3*b)) := by omega
theorem monomial_four_three
    (a1 a2 a3 b1 b2 b3 c1 c2 c3 d1 d2 d3 : Nat) :
    (3*a1 ≤ 2*(a1+b1+c1+d1) ∧ 3*a2 ≤ 2*(a2+b2+c2+d2) ∧ 3*a3 ≤ 2*(a3+b3+c3+d3)) ∨
    (3*b1 ≤ 2*(a1+b1+c1+d1) ∧ 3*b2 ≤ 2*(a2+b2+c2+d2) ∧ 3*b3 ≤ 2*(a3+b3+c3+d3)) ∨
    (3*c1 ≤ 2*(a1+b1+c1+d1) ∧ 3*c2 ≤ 2*(a2+b2+c2+d2) ∧ 3*c3 ≤ 2*(a3+b3+c3+d3)) ∨
    (3*d1 ≤ 2*(a1+b1+c1+d1) ∧ 3*d2 ≤ 2*(a2+b2+c2+d2) ∧ 3*d3 ≤ 2*(a3+b3+c3+d3)) := by
  omega
theorem monomial_coordinate_unique (r a b c d : Nat) (hr : 2 ≤ r)
    (ha : r*a > (r-1)*(a+b+c+d)) :
    r*b ≤ (r-1)*(a+b+c+d) := by
  have h1 : r*a + r*b ≤ r*(a+b+c+d) := by
    simp only [Nat.mul_add]; omega
  have h2 : r*(a+b+c+d) ≤ (r-1)*(a+b+c+d) + (r-1)*(a+b+c+d) := by
    rw [← Nat.add_mul]
    apply Nat.mul_le_mul_right
    omega
  omega
theorem cubic_dual_degree (d e : Nat) (hd : 1 ≤ d) (h : e+8*d = 9*d-3) :
    d < 3 → False := by omega
theorem cubic_dual_exact (d e : Nat) (hd : 3 ≤ d)
    (h : e+8*d = 9*d-3) : e = d-3 := by omega
#print axioms monomial_pigeonhole
#print axioms monomial_four_three
#print axioms monomial_coordinate_unique
#print axioms cubic_dual_degree
#print axioms cubic_dual_exact
