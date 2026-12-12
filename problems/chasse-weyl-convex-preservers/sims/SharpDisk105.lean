import Std

set_option autoImplicit false

namespace SharpDisk105

-- Squared degree-two boundary expression, multiplied by 2x.
def B (M x : Rat) : Rat := 2*x*(1-2*M)+(2*M-1)*x*x+M*M

theorem boundary_norm (M a b x : Rat)
    (hc : a*a+b*b=1) (hx : x=1-a) :
    (1-a*a+b*b-2*M)^2+4*a*a*b*b=4*B M x := by
  unfold B
  grind

theorem interior_square (M x y : Rat) (hy : y*y=2*M-1) :
    B M x-2*x*(1-2*M+M*y)=(y*x-M)^2 := by
  unfold B
  grind

theorem endpoint_factor (M x : Rat) :
    2*B M x-x*M*M=(2-x)*(M*M-(4*M-2)*x) := by
  unfold B
  grind

theorem example_five (x : Rat) : B 5 x-8*x=(3*x-5)^2+4*x := by
  unfold B
  grind

theorem example_four : B 4 (3/2)<8*(3/2) := by unfold B; grind

#print axioms boundary_norm
#print axioms interior_square
#print axioms endpoint_factor
#print axioms example_five
#print axioms example_four

end SharpDisk105
