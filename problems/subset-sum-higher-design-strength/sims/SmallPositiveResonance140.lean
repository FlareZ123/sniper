import Lean

namespace SmallPositiveResonance140

theorem affine_resonance (j e a : Int)
    (h : 14*a=e^2*(96*j-327)) :
    3*j*(e^2*(128*j-244))-(56*j+84)*a=1962*e^2 := by
  grind

theorem quotient_resonance (j e a k u : Int)
    (ha : 14*a=e^2*(96*j-327))
    (hu : 2*u=-981*e^3)
    (hk : e*(j*(k-6*a)+4*a)=3*u) :
    e*j*(14*(k-6*a)+384*e^2)=-19293*e^3 := by
  grind

theorem full_W2_constant (s e : Int) :
    (186*s*s-669*e*s+99*e*e)
      -9*(26*s*s+331*e*s-361*e*e)
      = -48*s*s-3648*e*s+3348*e*e := by
  grind

#print axioms affine_resonance
#print axioms quotient_resonance
#print axioms full_W2_constant

end SmallPositiveResonance140
