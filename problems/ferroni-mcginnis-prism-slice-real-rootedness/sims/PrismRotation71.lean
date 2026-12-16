import Std
open Lean.Grind

section
variable {R : Type} [CommRing R]

-- (Re,Im) of a complex coordinate after multiplication by 1 - i*l.
theorem real_rotation (a b l : R) :
  a*1 - (-b)*(-l) = a-l*b := by grind

-- The square-root radicand after rotating by conjugate(-m)/|m|.
theorem phase_radicand (a c s u : R) (h : c^2+s^2=1) :
  (a-2*c*u)^2+4*u^2*s^2 = a^2-4*a*c*u+4*u^2 := by grind

-- Clear a^2 from the comparison proving A_a^2 <= u^2.
theorem rotation_square_compare (a c u : R) :
  (a*(a-2*c*u)+2*u^2)^2-a^2*(a^2-4*a*c*u+4*u^2) =
  4*u^2*(a*c-u)^2 := by grind

-- Algebra of the additional gamma transfer disk, cleared by u^2.
theorem reflected_transfer_disk (a b c u g G : R)
  (h1 : a*u=c) (h2 : (a^2+b^2)*u^2=1) :
  ((a-g)^2+b^2-G)*u^2 = 1-2*g*c*u+(g^2-G)*u^2 := by grind

-- Universal deficit-two ellipse implies the reciprocal-radius envelope.
theorem deficit_two_ellipse (a b c u : R)
  (h1 : a*u=c) (h2 : (a^2+b^2)*u^2=1) :
  (2*((a-1)^2+3*b^2)-3)*u^2 = 6-(u+2*c)^2 := by grind

-- Rationalized A^2 identity, before division by the nonzero denominator.
theorem rationalize_radical (D a c u s : R)
  (h : D^2=(a-2*c*u)^2+4*u^2*s^2) :
  (D-a+2*c*u)*(D+a-2*c*u)=4*u^2*s^2 := by grind

end
#print axioms real_rotation
#print axioms phase_radicand
#print axioms rotation_square_compare
#print axioms reflected_transfer_disk
#print axioms deficit_two_ellipse
#print axioms rationalize_radical
