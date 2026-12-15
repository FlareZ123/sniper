import Lean

namespace QuotientRounding140

theorem first_coefficient (e s a C L T : Int)
    (hC : C=4*e-2*s) (hL : L=2*s-e)
    (hT : T=2*s*s-8*e*s+8*a) :
    21*C*s*L+161*C*a+42*L*a-18*C*T =
      3*C*s*(2*s+41*e)+a*(50*s+26*e) := by
  grind

theorem quotient_expanded (r ell e s a C L T Q F : Int)
    (hC : C=4*e-2*s) (hL : L=2*s-e)
    (hT : T=2*s*s-8*e*s+8*a)
    (hF : F=r*r-ell*Q) (ha : a=F-s*(r-ell)) :
    ((4*r-ell)*e-2*F)*(7*s*ell-T) =
      7*C*s*r*ell + 7*L*s*ell^2-C*r*T
        -14*a*s*ell-L*ell*T+2*a*T := by
  grind

theorem forced_resonance (s e a C : Int)
    (hC : C=4*e-2*s)
    (h : 3*C*s*(2*s+41*e)+a*(50*s+26*e)=0) :
    a*(25*s+13*e)=3*s*(s-2*e)*(2*s+41*e) := by
  grind

theorem zero_four_difference (e : Int) :
    (28*e^2)*(25*(4*e)+13*e) -
       3*(4*e)*(4*e-2*e)*(2*(4*e)+41*e) = 1988*e^3 := by
  grind

theorem zero_nine_difference (e : Int) :
    (36*e^2)*(25*(9*e)+13*e) -
       3*(9*e)*(9*e-2*e)*(2*(9*e)+41*e) = -2583*e^3 := by
  grind

#print axioms first_coefficient
#print axioms quotient_expanded
#print axioms forced_resonance
#print axioms zero_four_difference
#print axioms zero_nine_difference

end QuotientRounding140
