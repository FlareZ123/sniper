import Lean
set_option maxHeartbeats 4000000
namespace AffinePlaneConvex55

-- Coefficients of an affine shifted fourth power.
theorem affine_expand (a c t : Int) :
    (a*t+c)^4-10*(a*t+c)^2 =
    a^4*t^4+4*a^3*c*t^3+(6*a^2*c^2-10*a^2)*t^2+
      (4*a*c^3-20*a*c)*t+c^4-10*c^2 := by grind

theorem quartic_difference (u v : Int) :
    (u^4-10*u^2)-(v^4-10*v^2) =
    (u^2-v^2)*(u^2+v^2-10) := by grind

-- Scalar building block for the weighted intercept-variance calculation.
theorem variance_term (w A B b : Int) :
    w*A*(b-B)^2 = w*A*b^2-2*B*(w*A*b)+B^2*(w*A) := by grind

-- Scalar building block for the weighted slope-count calculation.
theorem slope_square_term (w a x : Int) :
    w*(x^2-a^2)^2 = w*x^4-2*a^2*(w*x^2)+w*a^4 := by grind

theorem slope_four_term (w1 w2 w3 w4 a x1 x2 x3 x4 : Int) :
    w1*(x1^2-a^2)^2+w2*(x2^2-a^2)^2+w3*(x3^2-a^2)^2+w4*(x4^2-a^2)^2 =
    (w1*x1^4+w2*x2^4+w3*x3^4+w4*x4^4)-
      2*a^2*(w1*x1^2+w2*x2^2+w3*x3^2+w4*x4^2)+a^4*(w1+w2+w3+w4) := by grind

theorem variance_four_term (w1 w2 w3 w4 A1 A2 A3 A4 b1 b2 b3 b4 B : Int) :
    w1*A1*(b1-B)^2+w2*A2*(b2-B)^2+w3*A3*(b3-B)^2+w4*A4*(b4-B)^2 =
    (w1*A1*b1^2+w2*A2*b2^2+w3*A3*b3^2+w4*A4*b4^2)-
      2*B*(w1*A1*b1+w2*A2*b2+w3*A3*b3+w4*A4*b4)+
      B^2*(w1*A1+w2*A2+w3*A3+w4*A4) := by grind

theorem moment_square (a b u v w : Int) :
    (a^2*u+a*b*v+b^2*w)^2 =
      a^4*u^2+2*a^3*b*u*v+a^2*b^2*(v^2+2*u*w)+2*a*b^3*v*w+b^4*w^2 := by grind

#print axioms affine_expand
#print axioms quartic_difference
#print axioms variance_term
#print axioms slope_square_term
#print axioms slope_four_term
#print axioms variance_four_term
#print axioms moment_square
end AffinePlaneConvex55
