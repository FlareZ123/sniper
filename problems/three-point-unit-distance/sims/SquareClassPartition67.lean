import Std

-- The planar three-row cofactor for collinear distinct a,b,c on the x axis.
theorem sqclass67_collinear_cofactor (a b c x y : Rat) :
    (a-x)*((-y)*((c-x)^2+y^2)-(-y)*((b-x)^2+y^2))
    -(-y)*((b-x)*((c-x)^2+y^2)-(c-x)*((b-x)^2+y^2))
    +((a-x)^2+y^2)*((b-x)*(-y)-(c-x)*(-y))
    = -y*(a-b)*(a-c)*(b-c) := by grind

-- For x=a+ib and z real, these are the real and imaginary parts
-- of q_z(x) in a single coordinate. Summation gives the plane formula.
theorem sqclass67_complex_sq (a b z : Rat) :
    (a-z)^2-b^2=(z-a)^2-b^2 ∧
    2*(a-z)*b = -2*(z-a)*b := by grind

-- On the sphere q_z(x)=2r-2 z·x: real q_z(x)=0 or 1
-- gives the two affine conditions, after taking dot products.
theorem sqclass67_sphere_level (r za zb q : Rat)
    (hr : q = 2*r-2*za) (hi : 0 = -2*zb) :
    zb=0 ∧ za=r-q/2 := by grind

-- Radical norm identity, pairing the first two terms and last two terms.
theorem sqclass67_signed_norm (a b c d : Rat) (h : a+b+c+d=0) :
    let A := a^2; let B := b^2; let C := c^2; let D := d^2
    let U := A+B-C-D; let E := 4*A*B; let F := 4*C*D
    (U^2+E-F)^2-4*U^2*E=0 := by
  dsimp
  grind

-- The three active balances, and strict gain over the previous exponent.
theorem sqclass67_balances :
    (12:Rat)/5+2/5*(56/269)=668/269 ∧
    (4:Rat)+96/269-9*(56/269)=668/269 ∧
    (4:Rat)-3/7*(56/269)-4*(96/269)=668/269 ∧
    (77:Rat)/31-668/269=5/8339 := by grind

-- Stereographic anchor family dimension 8: the rich tail m^8/M^17.
theorem sqclass67_rich_tail :
    (4:Rat)/9/(1-17/18)=8 ∧
    (1:Rat)/(1-17/18)-1=17 ∧
    (2:Rat)/3/(1-2/3)=2 ∧
    (1:Rat)/(1-2/3)-1=2 := by grind

-- Rich-support distributions, per-cell second moments.
theorem sqclass67_second_moment :
    (4:Rat)*2/7=8/7 ∧ (1:Rat)-2/7=5/7 ∧
    (3:Rat)*2/5=6/5 ∧ (1:Rat)-2/5=3/5 ∧
    (3:Rat)-3*(8/7) = -3/7 ∧ (3:Rat)-3*(6/5) = -3/5 := by grind

-- Terms from rich D's planar incidence theorem, excluding its linear term.
theorem sqclass67_superlinear_exponents :
    (5:Rat)-3*(56/269)+2*(7/10)-17*(96/269) < 668/269 ∧
    (4:Rat)-3*(56/269)+4*(7/10)-17*(96/269) < 668/269 ∧
    (2:Rat)-3*(56/269)+8*(7/10)-17*(96/269) < 668/269 ∧
    (5:Rat)-3*(56/269)-6*(96/269) < 668/269 ∧
    (4:Rat)-3*(56/269)-4*(96/269) < 668/269 ∧
    (2:Rat)-3*(56/269)+2*(7/10)-2*(96/269) < 668/269 := by grind

-- Linear anchor-incidence term, after local support second moments.
theorem sqclass67_linear_exponents :
    (13:Rat)/7-3/7*(56/269)+2/7*(7/10) < 668/269 ∧
    (3:Rat)-3/5*(56/269)-2*(96/269) < 668/269 ∧
    (9:Rat)/5-3/5*(56/269)+2/5*(7/10) < 668/269 ∧
    (2:Rat)+7/10-3*(56/269) < 668/269 := by grind

-- Greedy rich-support deletion and all remaining link costs.
theorem sqclass67_other_exponents :
    (37:Rat)/13-7/13*(7/10) < 668/269 ∧
    (7:Rat)/3-(7/10)/3 < 668/269 ∧
    (3:Rat)-7/10 < 668/269 ∧
    (34:Rat)/15+14/15*(56/269) < 668/269 ∧
    (2:Rat)+56/269 < 668/269 ∧
    (12:Rat)/5 < 668/269 ∧ (369:Rat)/197 < 668/269 ∧
    (56:Rat)/269 < 1/4 := by grind

#print axioms sqclass67_collinear_cofactor
#print axioms sqclass67_complex_sq
#print axioms sqclass67_sphere_level
#print axioms sqclass67_signed_norm
#print axioms sqclass67_balances
#print axioms sqclass67_rich_tail
#print axioms sqclass67_second_moment
#print axioms sqclass67_superlinear_exponents
#print axioms sqclass67_linear_exponents
#print axioms sqclass67_other_exponents
