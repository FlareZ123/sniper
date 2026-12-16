import Std

namespace RepeatedCells77

/-- Cubic binomial phase: the derivative extracts the adjacent quadratic. -/
theorem pure_cubic_split (a b c d u : Rat) :
    (a-3*b*u+3*c*u^2-d*u^3) - u*(-3*b+6*c*u-3*d*u^2)/3 =
      a-2*b*u+c*u^2 := by grind

/-- Cubic opposite-phase cell: the two adjacent quadratic filters differ by
    the rescaling u -> -3u. -/
theorem opposite_cubic_split (a b c d u : Rat) :
    (a-b*u-c*u^2+d*u^3) - u*(-b-2*c*u+3*d*u^2)/3 =
      a-2*b*u/3-c*u^2/3 := by grind

theorem opposite_adjacent (b c d u : Rat) :
    -(-b-2*c*u+3*d*u^2)/3 =
      (b-2*c*(-3*u)/3-d*(-3*u)^2/3)/3 := by grind

/-- Division-free involution for adjacent root ratios. -/
theorem mobius_involution (l u v w : Rat) (hl : l != 0)
    (h1 : (3*u-l)*v=l*(u+l))
    (h2 : (3*v-l)*w=l*(v+l)) : w=u := by
  have h3 : (3*u-l)*(3*v-l)=4*l*l := by grind
  have h4 : (3*u-l)*l*(v+l)=4*l*l*u := by grind
  have h5 : 4*l*l*w=4*l*l*u := by grind
  have h6 : l*l != 0 := by grind
  grind

/-- The two Vieta identities give the ratio recurrence after denominators
    are cleared. -/
theorem adjacent_ratio (l x y z u v : Rat)
    (hy : y != 0) (hx : x != 0)
    (hu : y=u*x) (hv : z=v*y)
    (h : 4*y*z=(y+l*x)*(z+l*y)) :
    (3*u-l)*v=l*(u+l) := by
  have h0 : u != 0 := by grind
  have h1 : x*x*u != 0 := by grind
  grind

/-- Trinomial repeated-root equations, without division or complex powers. -/
theorem trinomial_balance (a b c p q U V : Rat)
    (h1 : a+b*U+c*V=0) (h2 : p*b*U+q*c*V=0) :
    (q-p)*b*U = -q*a ∧ (q-p)*c*V = p*a := by grind

/-- A nonzero isolated outer valuation cannot satisfy the trinomial
    multiplicity identity. -/
theorem outer_valuation (p q m : Nat) (hp : p > 0) (hm : m > 0) :
    q*0 != (q-p)*0+p*m := by
  simp
  exact Nat.mul_ne_zero (Nat.ne_of_gt hp) (Nat.ne_of_gt hm) |>.symm

/-- A common nonzero exponent cannot be a triple root of a cubic unless
    the three leading coefficients obey the usual geometric constraint. -/
theorem triple_coefficient (c r : Rat) :
    (-3*c*r^2)^2=3*(-c*r^3)*(-3*c*r) := by grind

#print axioms pure_cubic_split
#print axioms opposite_cubic_split
#print axioms opposite_adjacent
#print axioms mobius_involution
#print axioms adjacent_ratio
#print axioms trinomial_balance
#print axioms outer_valuation
#print axioms triple_coefficient
end RepeatedCells77
