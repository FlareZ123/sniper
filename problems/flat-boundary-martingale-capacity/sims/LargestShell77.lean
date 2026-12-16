import Std
set_option maxHeartbeats 1000000
namespace LargestShell77

def Q (a b : Rat) := a+2*b-2*a*b
def N (a b : Rat) := 3*a*a*b-2*a*a-6*a*b+3*a+3*b
def U (a b : Rat) := b*(1-a)*(1-a)+2*a-a*a

theorem sigma_margin (a b : Rat) :
  2*N a b*b-2*Q a b*(b-a)-2*a*Q a b*(1-b) = 2*b*U a b := by
  unfold Q N U
  grind

theorem zero_b_params (a : Rat) :
  Q a 0=a ∧ 2*N a 0=a*(6-4*a) := by
  unfold Q N
  grind

-- High triangle decomposition. Barycentric density and edge fluxes.
theorem triangle_density (r t x y : Rat) :
  r*(1-t)*(4*y-2)+t*(1-r)*(4*x-2)+r*t*(4*x+4*y-10/3)=
  4*r*y+4*t*x-2*(r+t)+2*r*t/3 := by
  grind

theorem triangle_flux (r t z : Rat) :
  r*(1-t)/3+r*t*(1-z)/3=r*(1-t*z)/3 := by
  grind

-- The one-dimensional high-triangle radial stress s(1-s)^3/3 has
-- second derivative (4s-2)(1-s).
theorem radial_second (s : Rat) :
  -2+6*s-4*s*s=(4*s-2)*(1-s) := by
  grind

-- Low shell at the inner cut: q-4ab=2(U+V)+2rt/3.
theorem low_shell_reserve (a b : Rat) :
  let U := b*(1-a)
  let V := a*(1-b)
  let q := 2*(1+2*a+2*b+a*b)/3
  q-4*a*b = 2*(U+V)+2*(1-a)*(1-b)/3 := by
  grind

theorem low_shell_bulk (U d p e : Rat) :
  (2*(2*U+d)+e-4*(U+d*p))*(U+d*p) =
  2*U*d*(1-2*p)+d*d*(2-4*p)*p+e*(U+d*p) := by
  grind

theorem low_shell_atom (U d : Rat) :
  (U+d)*(U+d)/3=U*U/3+2*U*d/3+d*d/3 := by
  grind

#print axioms sigma_margin
#print axioms zero_b_params
#print axioms triangle_density
#print axioms triangle_flux
#print axioms radial_second
#print axioms low_shell_reserve
#print axioms low_shell_bulk
#print axioms low_shell_atom
end LargestShell77
