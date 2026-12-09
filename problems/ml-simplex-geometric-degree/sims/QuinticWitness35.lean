import Std

-- The rational identities are polynomial identities and hence also hold
-- over R and C. Geometry and exhaustive support enumeration are separate.
theorem quintic10 (x y z : Rat) (h : x+y+z=1) :
  z^4+3*y*z^2+y*z^4+y^2*z^3+x*y*z^3+3*y^2*z+y^3+3*x*z+x*z^3+3*x*y+x^3=1 := by
  grind

theorem quintic11 (x y z : Rat) (h : x+y+z=1) :
  x^5+(y+z)^5+5*x^3*(y+z)+5*x*(y+z)^2=1 := by
  grind

theorem quintic11_expanded (x y z : Rat) :
  x^5+(y+z)^5+5*x^3*(y+z)+5*x*(y+z)^2 =
  x^5+y^5+5*y^4*z+10*y^3*z^2+10*y^2*z^3+5*y*z^4+z^5+
  5*x^3*y+5*x^3*z+5*x*y^2+10*x*y*z+5*x*z^2 := by
  grind

-- Exact Hadamard bound used for the augmented integer matrices.
theorem quintic_minor_bound : 4653 * 639^3 * 93^6 * 15^2 < (2:Nat)^88 := by decide

#print axioms quintic10
#print axioms quintic11
#print axioms quintic11_expanded
#print axioms quintic_minor_bound
