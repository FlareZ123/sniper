import Std

/-! Algebraic checks for the exact Reuleaux half-angle kernel.
The two vertices opposite the common corner are (1,0) and (1/2,r/2),
where r^2=3. The adjacent arc points are parametrized by p=tan(s/2)
and q=tan(t/2). Clearing positive denominators gives these identities.
The analytic derivation of the circular differential operator and the
restriction 0 <= p,q <= 1/r are given in the review manuscript. -/
namespace ReuleauxGeometry
open Lean.Grind Std

variable {R : Type} [CommRing R]

def B (p q r : R) : R := p^2*(1-r*q+q^2)+p*q*(1-r*q)+q^2

def X (p q r : R) : R := 2*p^2*(1+q^2)-(q^2+r*q)*(1+p^2)
def Y (p q r : R) : R := 2*p*(1+q^2)-(r*q^2-q)*(1+p^2)

/-- The squared Euclidean distance of the actual adjacent circular arcs,
    after multiplication by (1+p^2)^2(1+q^2)^2. -/
theorem distance_identity (p q r : R) (hr : r^2 = 3) :
    X p q r ^ 2 + Y p q r ^ 2 = 4*B p q r*(1+p^2)*(1+q^2) := by
  unfold X Y B
  grind

/-- Slack 1-|y-(1,0)|^2 after multiplication by (1+q^2)^2. -/
theorem slack_identity (q r : R) (hr : r^2 = 3) :
    (1+q^2)^2 - (q^2+r*q-(1+q^2))^2 - (r*q^2-q)^2 =
      2*q*(r-q)*(1+q^2) := by grind

/-- The second arc point lies on the unit circle centered at (1/2,r/2),
    with denominators cleared (including a factor 4). -/
theorem second_circle (q r : R) (hr : r^2 = 3) :
    (2*(q^2+r*q)-(1+q^2))^2+(2*(r*q^2-q)-r*(1+q^2))^2 =
       4*(1+q^2)^2 := by grind

theorem first_circle (p : R) : (2*p^2-(1+p^2))^2+(2*p)^2 = (1+p^2)^2 := by grind

/-- The homogeneous denominator is exactly the quadratic part at the common corner. -/
theorem model_remainder (p q r : R) :
    B p q r = p^2+p*q+q^2-r*p*q*(p+q)+p^2*q^2 := by unfold B; grind

#print axioms distance_identity
#print axioms slack_identity
#print axioms second_circle
end ReuleauxGeometry
