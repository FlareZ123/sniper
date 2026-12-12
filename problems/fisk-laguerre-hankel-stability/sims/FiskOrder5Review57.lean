import Std
import Lean

/-! Independent algebraic audit of the order-five multiplier proof.
The analytic derivations and mapping of these identities to the exact
Laguerre determinant are in the companion signed review. -/
namespace FiskOrder5Review57

-- Each quotient-rule numerator after clearing the denominator.
theorem kernel3r (t : Rat) :
  (4*t^3-6*t)*(1+t^2)-6*t*(t^4-3*t^2) =
  -2*t*(t^4-8*t^2+3) := by grind

theorem kernel3i (t : Rat) :
  (1-9*t^2)*(1+t^2)-6*t*(t-3*t^3) =
  9*t^4-14*t^2+1 := by grind

theorem kernel4r (t : Rat) :
  (5*t^4-18*t^2+1)*(1+t^2)-8*t*(t^5-6*t^3+t) =
  -(3*t^6-35*t^4+25*t^2-1) := by grind

theorem kernel4i (t : Rat) :
  (8*t-16*t^3)*(1+t^2)-8*t*(4*t^2-4*t^4) =
  8*t*(2*t^4-5*t^2+1) := by grind

theorem kernel5r (t : Rat) :
  (6*t^5-40*t^3+10*t)*(1+t^2)-10*t*(t^6-10*t^4+5*t^2) =
  -2*t*(2*t^6-33*t^4+40*t^2-5) := by grind

theorem kernel5i (t : Rat) :
  (-25*t^4+30*t^2-1)*(1+t^2)-10*t*(-5*t^5+10*t^3-t) =
  25*t^6-95*t^4+39*t^2-1 := by grind

-- Cleared Riccati remainder identity. Inputs are w0, its derivative w0p,
-- e=w-w0, ep=e', and D=2*w0+x. The semicircle relation is D^2=x*(x+C).
theorem riccati_remainder (x D w0 w0p e ep nu : Rat)
    (hD : D=2*w0+x) (hw : w0*w0+x*w0=nu*x)
    (hR : x*(w0p+ep)=(nu-5/2)*x-(x+4)*(w0+e)-(w0+e)^2) :
    D*(e+2) + x*(w0p+1/2) = -((e+2)^2-4+x*ep) := by grind

-- The exact continuum cancellation: denominator factors are kept explicit
-- in the manuscript; this is the numerator identity at the heart of it.
theorem cross_cancellation (x C : Rat) :
  (x*(x+C)-(x+C)*(x+C/2))^2 + (x+C)^2*C^2/16 =
  5*C^2*(x+C)^2/16 := by grind

theorem square_modulus_bound (z : Rat) :
  (z^2+5/16)^2-(z^4+(3/8)*z^2+25/256)=z^2/4 := by grind

-- Newton sum normalization and error constants, exactly.
theorem moment_normalization (N B : Rat) :
  B*(B*(5*N^2+14*N+6))-(B*(2*N+3))^2=(N-1)*(N+3)*B^2 := by grind

theorem remainder_constants :
  (76 : Rat)*304+152^2=46208 ∧ (361 : Rat)/6400*819200=46208 ∧
  (19 : Rat)/80*20=76/16 ∧ (19 : Rat)/80*80=304/16 ∧
  (19 : Rat)/80*40=2*152/32 := by decide +kernel

theorem far_sector_join : (7 : Rat)/2 * (2*449+5)^2 < 2853932 := by decide +kernel

#print axioms kernel3r
#print axioms kernel3i
#print axioms kernel4r
#print axioms kernel4i
#print axioms kernel5r
#print axioms kernel5i
#print axioms riccati_remainder
#print axioms cross_cancellation
#print axioms square_modulus_bound
#print axioms moment_normalization
#print axioms remainder_constants
#print axioms far_sector_join
end FiskOrder5Review57
