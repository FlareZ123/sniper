import Std

namespace QuarticRadical20

-- A quartic vanishing at all three coordinate vertices has no pure
-- fourth powers. Every remaining monomial is divisible by a mixed pair.
theorem mixed_quartic (i j k : Nat) (h : i+j+k=4)
    (hi : i < 4) (hj : j < 4) (hk : k < 4) :
    (0 < i ∧ 0 < j) ∨ (0 < i ∧ 0 < k) ∨ (0 < j ∧ 0 < k) := by omega

theorem dim_cross_projection (d t : Nat) (hd : d=6-t) (ht : t≤3)
    (hupper : d≤3) : d=3 ∧ t=3 := by omega

theorem kernel_relations : 5*6/2-9 = 6 ∧ 6-2*3/2=3 := by decide

theorem residual_degree : 2*4+3-9=2 ∧ 4+3<9 := by decide

theorem point_count (q : Nat) (hq : 37 ≤ q) : (q+1)^2 > 36*q := by
  have h : 37*q ≤ q*q := Nat.mul_le_mul_right q hq
  have h2 : q*q ≤ (q+1)*(q+1) := Nat.mul_le_mul (by omega) (by omega)
  rw [Nat.pow_two]
  omega

-- determinant identity for a dependent pair of rows (in the universal
-- integer coefficient ring; the identity transports to every field).
def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem dependent_rows (a b c g h i u : Int) :
    det3 a b c (u*a) (u*b) (u*c) g h i = 0 := by
  unfold det3
  grind

#print axioms mixed_quartic
#print axioms dim_cross_projection
#print axioms kernel_relations
#print axioms residual_degree
#print axioms point_count
#print axioms dependent_rows
end QuarticRadical20
