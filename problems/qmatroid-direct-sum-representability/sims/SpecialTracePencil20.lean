import Std

namespace SpecialTracePencil20

-- The two normal 2x2 pencils and their exact Schur complement identities.
theorem split_det (x y f1 f2 g1 g2 z : Int) :
    x * y * z - g1 * y * f1 - g2 * x * f2 =
    x * (y * z - g2 * f2) - g1 * y * f1 := by grind

theorem split_cancel (x y a b c d : Int) :
    x*y*(a*b+c*d) - a*x*y*b - c*x*d*y = 0 := by grind

theorem repeated_cancel (x y a b c d e f : Int) :
    x*x*(d*(a*x+b*y)+c*(e*x+f*y)-d*c*y)
      - (d*x)*(x*(a*x+b*y)-y*(c*x)) - (e*x+f*y)*x*(c*x) = 0 := by grind

theorem repeated_rank_residual (b c d f : Int) :
    d*b+c*f-d*c-f*b=(d-f)*(b-c) := by grind

-- Exact coefficients of the cyclic 3x3 determinant in the split coordinates.
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem cyclic_det (x y z a b c d a1 b1 c1 d1 a2 b2 c2 d2 : Int) :
    det3 (x*a+z*d2) (x*b) (z*c2) (x*c) (y*a1+x*d) (y*b1) (z*b2) (y*c1) (z*a2+y*d1) =
    (a*d-b*c)*d1*x*x*y+(a1*d1-b1*c1)*a*x*y*y+
    (a1*d1-b1*c1)*d2*y*y*z+(a2*d2-b2*c2)*a1*y*z*z+
    (a2*d2-b2*c2)*d*z*z*x+(a*d-b*c)*a2*z*x*x+
    (a*a1*a2+d*d1*d2+b*b1*b2+c*c1*c2)*x*y*z := by
  unfold det3
  grind

theorem root_type_totals : 10+6+15=31 := by decide

theorem residual_core_counts : 820+480+1200+3704+2280+5700=14184 := by decide

theorem constant_counts : (480+2*1200)*(5*5-5)=57600 ∧
    (2280+2*5700)*(5*5-5)=273600 ∧ 57600+273600=331200 := by decide

theorem phase_counts : 2500*5^5*(5-1)=31250000 ∧
    11684*5^5*(5-1)=146050000 ∧ 331200*217000=71870400000 := by decide

#print axioms split_det
#print axioms split_cancel
#print axioms repeated_cancel
#print axioms repeated_rank_residual
#print axioms cyclic_det
#print axioms root_type_totals
#print axioms residual_core_counts
#print axioms constant_counts
#print axioms phase_counts
end SpecialTracePencil20
