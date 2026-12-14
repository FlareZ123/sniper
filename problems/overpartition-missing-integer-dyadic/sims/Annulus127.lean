import Std

namespace Annulus127

theorem determinant_chart (x y a b X : Int)
    (h : (x+b)*(y+4*a)=X+a*b) :
    (2*x+b)*(y+2*a)+(2*x+b)*(2*a)+(y+2*a)*b=2*X := by
  grind

theorem annulus_gap (x y a b X : Int)
    (h : (x+b)*(y+4*a)=X+a*b) :
    (2*x+b)*(y+2*a)-X=x*y-a*b := by
  grind

theorem determinant_to_linear (x y a b X : Int)
    (h : (x+b)*(y+4*a)=X+a*b) :
    (x*y>a*b) = (4*a*(x+b)+b*(y+4*a)<X+4*a*b) := by
  grind

theorem product_square_identity (s H T w z : Int)
    (h : w*z=T*(H+T)) :
    (2*T+H-4*s*w)^2-H*(H-4*s*w)
      = 4*w*(z+4*s^2*w-s*(H+4*T)) := by
  grind

theorem scaled_square_identity (s L w T : Int) :
    (2*T+4*s*L-4*s*w)^2-(4*s*L)*(4*s*L-4*s*w)
      = 4*((T+2*s*(L-w))^2-4*s^2*L*(L-w)) := by
  grind

theorem t_bound_identity (x y a b : Int) :
    (4*a*x+b*y)^2-16*a*b*(x*y)=(4*a*x-b*y)^2 := by
  grind

theorem even_top_one_identity (H T : Int) :
    (8*T+3*H)^2-12*H^2=64*T^2+48*H*T-3*H^2 := by
  grind

theorem even_top_three_identity (H T : Int) :
    (8*T+H)^2-4*H^2=(8*T-H)*(8*T+3*H) := by
  grind

theorem odd_top_identity (H T : Int) :
    (4*T+H)^2-2*H^2=16*T^2+8*H*T-H^2 := by
  grind

#print axioms determinant_chart
#print axioms annulus_gap
#print axioms determinant_to_linear
#print axioms product_square_identity
#print axioms scaled_square_identity
#print axioms t_bound_identity
#print axioms even_top_one_identity
#print axioms even_top_three_identity
#print axioms odd_top_identity
end Annulus127
