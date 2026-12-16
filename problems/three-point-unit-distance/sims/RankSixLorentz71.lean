import Std
open Lean.Grind

section
variable {R : Type} [CommRing R]

theorem horizontal_block (t D x y : R) :
  t*(x+t*y)^2 = t*x^2+2*D*x*y+D*t*y^2 + (t^2-D)*(2*x*y+t*y^2) := by grind

theorem rank_six_det (t D : R) :
  (D*t^2-D^2)^2*(D-t^2) = -(D^2)*(t^2-D)^3 := by grind

theorem stereo_quadric (a u v : R) :
  a*((2*u)^2+(2*v)^2)+(a*(u^2+v^2)-1)^2 = (1+a*(u^2+v^2))^2 := by grind

theorem spherical_lift (a n1 n2 n3 p1 p2 p3 d N : R)
  (hp : a*(p1^2+p2^2)+p3^2=1) (hn : N=a*(n1^2+n2^2)+n3^2) :
  a*((N*p1+2*d*n1)^2+(N*p2+2*d*n2)^2)+(N*p3+2*d*n3)^2 =
  N^2+4*d*N*(d+a*(p1*n1+p2*n2)+p3*n3) := by grind

end
#print axioms horizontal_block
#print axioms rank_six_det
#print axioms stereo_quadric
#print axioms spherical_lift
