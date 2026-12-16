import Std

/- Scalar algebra for the exact ambient insertion kernel and its saddle limit.
   The canonical product, measure Fubini bounds and asymptotic gluing are analytic. -/
namespace AmbientSaddle96

theorem productPhase (m f x : Rat) (hx : x=m+f) :
    2*(m+1)*x-m*(m+1)=x^2+x+f*(1-f) := by grind

theorem kernelExponent (x k j d : Rat) :
    -(x-d)^2+(k-d)^2+2*(x^2+x)-4*x-2*k*(k-1)+4*j*(k-x)
      = -(k-x)^2+(4*j-2*x-2*d)*(k-x)+2*(k-x) := by grind

theorem gaussianEnvelope (z : Rat) :
    -z^2/4+z/2 ≤ -z^2/8+1/2 := by
  have h : 0 ≤ (z-2)*(z-2) := by
    by_cases hz : 0 ≤ z-2
    · exact Rat.mul_nonneg hz hz
    · have hp : 0 ≤ 2-z := by grind
      have hh := Rat.mul_nonneg hp hp
      grind
  grind

theorem localAmplitude (y d n : Rat) :
    (y-d)^2-4*n*y = (y-d-2*n)^2-4*(n^2+d*n) := by grind

theorem biasShift (x d n m : Rat) :
    -(2*n+x-d)^2+4*(n+m)*(2*n+x)-4*(n+m)^2-4*d*(n+m)
      = -(x-d-2*m)^2 := by grind

theorem exponentMaxLeft (x k j d : Rat) (_h : k≤x) :
    -(x-d)^2+(k-d)^2+2*(x^2+x)-4*x-2*k*(k-1)+4*j*(k-x)
      = -(k-x)^2+(4*j-2*x-2*d)*(k-x)-2*(x-k) := by grind

theorem exponentMaxRight (x k j d : Rat) (_h : x≤k) :
    -(x-d)^2+(k-d)^2+2*(x^2+x)-4*k-2*k*(k-1)+4*j*(k-x)
      = -(k-x)^2+(4*j-2*x-2*d)*(k-x)-2*(k-x) := by grind

#print axioms productPhase
#print axioms kernelExponent
#print axioms gaussianEnvelope
#print axioms localAmplitude
#print axioms biasShift
#print axioms exponentMaxLeft
#print axioms exponentMaxRight
end AmbientSaddle96
