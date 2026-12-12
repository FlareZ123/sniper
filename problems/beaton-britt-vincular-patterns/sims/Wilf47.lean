import Std

-- All identities are universally quantified over integers after clearing
-- denominators. They certify the algebraic core, not the combinatorial bridge.
theorem block_a (a b u v : Int) :
  b * ((a-b)*a*u - a*b*((a-1)*u-(b-1)*v)) =
  -(b-1)*(a*b*(a*u-b*v)) := by
  grind

theorem block_b (a b u v : Int) :
  a * ((a-b)*b*v - a*b*((a-1)*u-(b-1)*v)) =
  -(a-1)*(a*b*(a*u-b*v)) := by
  grind

-- Coefficient of Q after telescoping the composition child weights.
theorem child_coeff (a b : Int) :
  a*b*(a-1)^2*b - a*b*(b-1)^2*a =
  a*b*(a-b)*(a*b-1) := by grind

-- Transform the semi-Baxter kernel at x=a,y=ab.
theorem kernel_coeff (a b z : Int) :
  (a-1)*(b-1) - z*(a*a*b*(b-1)+a*b*(a-1)) =
  (a-1)*(b-1) - z*a*b*(a*b-1) := by grind

-- Subtract the swapped kernel equation to eliminate G(1,ab).
theorem cancel_middle (a b z w A B : Int) :
  (a-1)*(a*b*(a-1)*(b-1)-z*a*b*(b-1)*w-z*b*(a-1)*A) -
  (b-1)*(a*b*(a-1)*(b-1)-z*a*b*(a-1)*w-z*a*(b-1)*B) =
  (a-b)*a*b*(a-1)*(b-1)+z*(a*(b-1)^2*B-b*(a-1)^2*A) := by grind

#print axioms block_a
#print axioms block_b
#print axioms child_coeff
#print axioms kernel_coeff
#print axioms cancel_middle
