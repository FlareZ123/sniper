import Std

namespace AtomFive22

-- Homogeneous maximal-coordinate identity.
theorem maximal_coordinate (r a b c d : Int) :
    4*(5*(r*r+a*a+b*b+c*c+d*d)-(r+a+b+c+d)*(r+a+b+c+d))-
      (5*r-(r+a+b+c+d))*(5*r-(r+a+b+c+d)) =
    5*((a-b)*(a-b)+(a-c)*(a-c)+(a-d)*(a-d)+(b-c)*(b-c)+(b-d)*(b-d)+(c-d)*(c-d)) := by
  grind

theorem ratio_bound (z : Int) :
    5*(5*z*z-6*z+2) = (5*z-3)*(5*z-3)+1 := by
  grind

theorem central_completion (u b a t1 t2 t3 x1 x2 x3 : Int) :
    3*u*u+2*b*u+8*a*u+4*(a*a+x1*t1*t1+x2*t2*t2+x3*t3*t3) =
      4*((a+u)*(a+u)+x1*t1*t1+x2*t2*t2+x3*t3*t3)-u*u+2*b*u := by
  grind

theorem determinant (a c g r : Int) :
    ((a*g+4*c*c)*r)*(g+4*r)-((g-4*c)*r)*((g-4*c)*r) =
      r*g*(g*(a-r)+4*a*r+4*c*c+8*c*r) := by
  grind

theorem determinant_numerator (h i m : Int) :
    (h*i-16)*(16-h-h*(m-1)) + 4*(16-h)*(m-1)*h +
      4*(2*(4-h))*(2*(4-h)) + 8*(2*(4-h))*(m-1)*h =
    h*(i*(16-m*h)+(36-20*m)*h+144*m-256) := by
  grind

theorem large_h_reserve (m : Int) :
    4*(144*m*m-676*m+720) = 144*(2*m-7)*(2*m-7)+664*(2*m-7)+472 := by
  grind

theorem exact_cut : 4*90 < 19*19 := by decide

theorem six_atom_local_negative :
    (3*3+5*3*3 : Int) + 2*(4*(-1)+(-1+2+2-15))*3 + 4*(1+4+4) = -6 := by decide

theorem five_atom_local_positive :
    (3*3+4*3*3 : Int) + 2*(4*(-1)+(-1+2+2-12))*3 + 4*(1+4+4) = 3 := by decide

#print axioms maximal_coordinate
#print axioms ratio_bound
#print axioms central_completion
#print axioms determinant
#print axioms determinant_numerator
#print axioms large_h_reserve
#print axioms exact_cut
#print axioms six_atom_local_negative
#print axioms five_atom_local_positive
end AtomFive22
