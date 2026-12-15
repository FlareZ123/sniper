import Std

mutual
  def pellX : Nat → Nat
    | 0 => 5
    | n+1 => 2 * pellX n + pellY n
  def pellY : Nat → Nat
    | 0 => 9
    | n+1 => 3 * pellX n + 2 * pellY n
end

theorem pell_sequence_invariant :
  ∀ n, pellY n * pellY n = 3 * pellX n * pellX n + 6 := by
  intro n
  induction n with
  | zero => decide
  | succ n ih =>
    simp [pellX, pellY, Nat.mul_add, Nat.add_mul] at *
    omega

theorem pell_unit_preserves (x y : Int) :
  (3*x+2*y)^2 - 3*(2*x+y)^2 = y^2 - 3*x^2 := by
  simp only [pow_two, mul_add, add_mul, sub_mul, mul_sub]
  omega

theorem pell_sum_vieta (x y : Int) :
  5*x*x+3*x*y+4 = 2*(x*(2*x+y))+(x*(x+y)-4)+8 := by
  simp only [mul_add, add_mul, sub_mul, mul_sub]
  omega

theorem pell_pair_vieta (x y : Int) :
  5*x*x+3*x*y+4+x*x-1 = 3*(x*(2*x+y)+1) := by
  simp only [mul_add, add_mul, sub_mul, mul_sub]
  omega

theorem pell_product_vieta (x y : Int) (h : y*y - 3*x*x = 6) :
  (x*x-1)*(5*x*x+3*x*y+4) = (x*(x+y)-4)*(x*(2*x+y)+1) := by
  simp only [mul_add, add_mul, sub_mul, mul_sub] at *
  omega

#print axioms pell_sequence_invariant
#print axioms pell_unit_preserves
#print axioms pell_sum_vieta
#print axioms pell_pair_vieta
#print axioms pell_product_vieta
