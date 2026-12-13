import Std

-- L = A(1-4B)/(16B) for 0 < k = 1-4B < 1.
theorem angular67_scale (A B L : Rat)
    (h : 16*B*L = A*(1-4*B)) : 16*B*(L+A/4) = A := by
  grind

-- Eliminating the product in the planar fiber.
theorem angular67_planar (x y a m n : Rat)
    (h : x^2+a*y^2=m) (hn : x*y=n) : a*y^4-m*y^2+n^2=0 := by
  grind

-- Real and imaginary parts of the spherical equation after lambda=s+it.
theorem angular67_complex (s t ar ai C : Rat) :
    2*(ai*s+ar*t-C*s*t/2) = 2*ai*s+2*ar*t-C*s*t := by grind

-- Squared norm of the imaginary part of lambda times a complex vector,
-- checked coordinatewise.
theorem angular67_norm (s t u v : Rat) :
    2*(s*v+t*u)^2 = (s^2+t^2)*(u^2+v^2)-((s^2-t^2)*(u^2-v^2)-4*s*t*u*v) := by grind

-- Complementary-sphere weighted occupancy splits.
theorem angular67_sphere_exponents :
    (2:Rat)+(4/3)*(1/3)=22/9 ∧
    (4:Rat)+(4/3-6)*(1/3)=22/9 ∧
    (2:Rat)+2/3=8/3 ∧
    (4:Rat)+(2-6)*(1/3)=8/3 ∧
    (4:Rat)+(1-6)*(1/3)=7/3 ∧
    (10:Rat)/7+4/3-6/7=40/21 ∧
    (8:Rat)/3-2*(8/47)<7/3 := by grind

-- Weighted reflection-plane splits and comparison to the Critic exponents.
theorem angular67_plane_exponents :
    (2:Rat)+1/3=7/3 ∧
    (4:Rat)-5/3=7/3 ∧
    (7:Rat)/3+5/12=11/4 ∧
    (4:Rat)-3*(5/12)=11/4 ∧
    (4:Rat)-4*(5/12)=7/3 ∧
    (11:Rat)/4-2*(13/62)<7/3 ∧
    (11:Rat)/4-2*(8/47)<116/47 := by grind

#print axioms angular67_scale
#print axioms angular67_planar
#print axioms angular67_complex
#print axioms angular67_norm
#print axioms angular67_sphere_exponents
#print axioms angular67_plane_exponents
