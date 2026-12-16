import Std
open Lean.Grind

-- Scalar algebra kernels for the proof, not a formalization of incidence geometry.
namespace Motion59

theorem oddEven [Field R] (a b c : R) (h2 : (2:R) ≠ 0)
    (hp : a+b+c=0) (hm : a-b+c=0) : b=0 ∧ a+c=0 := by
  have hb : 2*b=0 := by grind
  constructor <;> grind

theorem quarticDerivative [CommRing R] (q a b l l1 l2 : R)
    (h : 2*a*(3*l)+4*b*(2*l1)+q*l2-2*l2*q-4*l1*b=12*a*l) :
    4*b*l1-q*l2=6*a*l := by grind

theorem quarticSubstitution [CommRing R] (q a b l m : R)
    (h : 4*b*(2*b*l+q*m)-q*(2*a*l+4*b*m)=6*a*(q*l)) :
    8*l*(b*b-a*q)=0 := by grind

theorem quarticTrace [CommRing R] (q delta l : R)
    (h : 4*(3*l)-q*delta=6*(3*l)) : q*delta= -6*l := by grind

theorem radicalDerivative [Field R] (r l : R) (hr : r ≠ 0)
    (h6 : (6:R) ≠ 0) (h : 2*r*l+4*r*l=0) : l=0 := by
  have h' : (6:R)*r*l=0 := by grind
  grind

theorem symmetricProduct [Field R] (hp hu lp lu : R) (hne : hp ≠ 0)
    (h : hp*lu=hu*lp) : lu=hu*(lp/hp) := by
  have hz : hp*(lu-hu*(lp/hp))=0 := by grind
  grind

def det3 [CommRing R] (a b c d e f g h i : R) : R :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem det3Odd [CommRing R] (a b c d e f g h i : R) :
    det3 (-a) (-b) (-c) (-d) (-e) (-f) (-g) (-h) (-i)
      = -det3 a b c d e f g h i := by
  simp [det3]
  grind

-- Expansion along the last row in the repeated-root pencil, where the
-- bottom-right diagonal is zero and only the first entry of the last row
-- is nonzero. The remaining 3x3 minor is expanded along its last column.
theorem repeatedRootPencil [CommRing R] (s b a c d e f g : R) :
    -(s*b)*det3 (s*c) (s*d) (s*b) (1+s*e) (s*f) 0 (s*f) (1+s*g) 0
      = -(s*s*b*b)*((1+s*e)*(1+s*g)-(s*f)^2) := by
  simp [det3]
  grind

-- Completing the square in the kernel coordinate for a simple root.
theorem simpleRootShear [Field R] (s a z b c : R) (ha : a ≠ 0) :
    c+s*(a*z*z+2*b*z)=c+s*(a*(z+b/a)^2-b*b/a) := by
  have h : a*(b/a)=b := by grind
  have h' : a*(b/a)^2=b*b/a := by grind
  grind

#print axioms oddEven
#print axioms quarticDerivative
#print axioms quarticSubstitution
#print axioms quarticTrace
#print axioms radicalDerivative
#print axioms symmetricProduct
#print axioms det3Odd
#print axioms repeatedRootPencil
#print axioms simpleRootShear
end Motion59
