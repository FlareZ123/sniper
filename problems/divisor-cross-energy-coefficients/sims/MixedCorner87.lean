import Std

namespace MixedCorner87

-- The two projected quartic-slice inequalities suffice. The coefficient
-- bound is independent of the phase inequality away from the test phase.
theorem bound (c b e : Rat) (hb : 0 ≤ b)
    (hp : b+e ≤ 1+c) (hm : e-b ≤ 2*(1-c)) : e ≤ 4/3 := by grind

theorem equality_data (c b e : Rat) (hb : 0 ≤ b)
    (hp : b+e ≤ 1+c) (hm : e-b ≤ 2*(1-c))
    (he : e = 4/3) : c = 1/3 ∧ b = 0 := by grind

-- Equality equations on both complementary nonempty support sets force
-- equality of the z^0 and z^2 coefficients, with complement symmetry.
theorem complementary (x y u v : Rat)
    (h1 : x+y = u+v) (h2 : y-x = 2*(u-v))
    (h3 : v-u = 2*(x-y)) : x=y ∧ y=u ∧ u=v := by grind

-- Endpoint equality in the two scalar inequalities determines b,e,d.
theorem saturated_slice (A c b e : Rat)
    (h1 : b+e = A+c) (h2 : e-b = 2*(A-c)) :
    b = (3*c-A)/2 ∧ e=(3*A-c)/2 := by grind

-- Derivative of the phase of beta^4 at the interior cusp z=i,
-- after multiplying by 1-v. Vanishing forces v=0.
theorem interior_cusp (v e : Rat) (h : e=(3-v)/2) :
    4*e+4*v-6*(1-v)=8*v := by grind

-- Derivative of the phase of beta^4 after cancelling the (1+z)
-- boundary factor, at z=-1. Vanishing forces v=1/3.
theorem endpoint_cusp (v e : Rat) (h : e=(3-v)/2) :
    2*e+2*v-5*(1-v)=6*v-2 := by grind

-- Coefficient comparison in the explicit sharp construction.
theorem quartic_factor (y : Rat) :
    3+4*y+y^4 = (1+y)^2*(y*y-2*y+3) := by grind

#print axioms bound
#print axioms equality_data
#print axioms complementary
#print axioms saturated_slice
#print axioms interior_cusp
#print axioms endpoint_cusp
#print axioms quartic_factor
end MixedCorner87
