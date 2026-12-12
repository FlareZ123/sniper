import Init
import Std.Tactic

namespace SquarefreeCubic19

-- Four times the determinant of the homogenized conic matrix.
def det4 (A B C D E F : Int) : Int :=
  4*A*C*F + B*D*E - A*E^2 - C*D^2 - B^2*F

-- Rank-one leading binary quadratic; c is the other degree-two
-- coefficient of the linear-in-(x,y) part of f(t,x,y).
theorem rankOneTop5 (a A B C b e f c g i d j k l t : Int) :
  det4 (a*t+A) B C (b*t^2+e*t+f) (c*t^2+g*t+i)
    (d*t^3+j*t^2+k*t+l) =
  (-a*c^2)*t^5 +
  (4*a*C*d-C*b^2-A*c^2-2*a*c*g+B*b*c)*t^4 +
  (4*a*C*j+4*A*C*d+B*b*g+B*e*c-a*g^2-2*a*c*i-2*A*c*g-2*C*b*e-B^2*d)*t^3 +
  (4*a*C*k+4*A*C*j+B*b*i+B*e*g+B*f*c-2*a*g*i-A*g^2-2*A*c*i-C*e^2-2*C*b*f-B^2*j)*t^2 +
  (4*a*C*l+4*A*C*k+B*e*i+B*f*g-a*i^2-2*A*g*i-2*C*e*f-B^2*k)*t +
  4*A*C*l+B*f*i-A*i^2-C*f^2-B^2*l := by
  unfold det4
  grind

theorem rankOneLast (a A g i t d j k l b e f : Int) :
  det4 (a*t+A) 0 0 (b*t^2+e*t+f) (g*t+i)
    (d*t^3+j*t^2+k*t+l) = -(a*t+A)*(g*t+i)^2 := by
  unfold det4
  grind

theorem conicNorm (a b c t s : Int) (h : s*s = a*t*t+b*t+c) :
    (2*a*t+b)^2 - a*(2*s)^2 = b*b-4*a*c := by
  have h' : (4*a)*(s*s) = (4*a)*(a*t*t+b*t+c) := congrArg (fun z => 4*a*z) h
  grind

-- Uniform norm count needs the nonzero right side, not a Pell
-- equation with vanishing norm.
theorem normNonzero (a b c t s : Int) (h : s*s = a*t*t+b*t+c)
    (hn : b*b-4*a*c ≠ 0) : (2*a*t+b)^2-a*(2*s)^2 ≠ 0 := by
  rw [conicNorm a b c t s h]
  exact hn

#print axioms rankOneTop5
#print axioms rankOneLast
#print axioms conicNorm
#print axioms normNonzero
end SquarefreeCubic19
