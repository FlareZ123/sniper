import Std

/-! Rational algebra for simultaneous area/perimeter extremal triangle constructions.
The real square roots, support functions, geometric and compactness arguments are
proved in the accompanying manuscript, not asserted as Lean theorems here. -/
namespace SimultaneousTriangle22

theorem semiperimeter (x y z : Rat) (h : x+y+z=3) :
    (3-x)+(3-y)+(3-z)=6 := by grind

theorem discriminant_numerator (t d : Rat) :
    (2-t)*(2-t)*(1+t)-4*(1-d*d)=4*d*d-3*t*t+t*t*t := by grind

theorem root_pair_sum (t w : Rat) :
    (2-t+w)/2 + (2-t-w)/2 = 2-t := by grind

theorem root_pair_product (t w : Rat) :
    ((2-t+w)/2)*((2-t-w)/2) = ((2-t)*(2-t)-w*w)/4 := by grind

theorem common_product (t d w : Rat)
    (h : (1+t)*w*w=4*d*d-3*t*t+t*t*t) :
    (1+t)*((2-t+w)/2)*((2-t-w)/2)=1-d*d := by grind

theorem ordered_middle (t d w : Rat) (hd : 0<d) (ht : 0<t)
    (ht' : 4*t<d) (hw : 3*d<2*w) :
    (2-t-w)/2 < 1 ∧ 1 < 1+t ∧ 1+t < 1+d/4 ∧
      1+d/4 < (2-t+w)/2 := by grind

theorem positive_triangle_inequalities (x y z : Rat)
    (hs : x+y+z=3) (hx : x>0) (hy : y>0) (hz : z>0) :
    0 < 3-x ∧ 0 < 3-y ∧ 0 < 3-z ∧
    3-x < (3-y)+(3-z) ∧ 3-y < (3-z)+(3-x) ∧
    3-z < (3-x)+(3-y) := by grind

theorem scalar_three_point_identity (x y z : Rat) :
    (x-y)*(x-y)+(y-z)*(y-z)+(z-x)*(z-x) =
      3*(x*x+y*y+z*z)-(x+y+z)*(x+y+z) := by grind

theorem cauchy_defect (a b c : Rat) :
    3*(a*a+b*b+c*c)-(a+b+c)*(a+b+c) =
      (a-b)*(a-b)+(b-c)*(b-c)+(c-a)*(c-a) := by grind

-- Dot product of the perimeter gradient at p with the opposite side q-r;
-- multiply by a*b to avoid division. Here g is the cosine of the angle at p.
theorem inscribed_gradient_dot (a b g : Rat) :
    (-a)*a*b+a*b*g*b-a*b*g*a+b*a*b = a*b*(b-a)*(1+g) := by grind

theorem base_area_variation (L t : Rat) :
    L*t-L*L/2=L*(t-L/2) := by grind

theorem base_perimeter_midpoint (L t A B : Rat) (h : 2*t=L) :
    t*A-(L-t)*B = (L/2)*(A-B) := by grind

#print axioms semiperimeter
#print axioms discriminant_numerator
#print axioms root_pair_sum
#print axioms root_pair_product
#print axioms common_product
#print axioms ordered_middle
#print axioms positive_triangle_inequalities
#print axioms scalar_three_point_identity
#print axioms cauchy_defect
#print axioms inscribed_gradient_dot
#print axioms base_area_variation
#print axioms base_perimeter_midpoint
end SimultaneousTriangle22
