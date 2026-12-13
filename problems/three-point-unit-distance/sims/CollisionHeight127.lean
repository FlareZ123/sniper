import Std

namespace CollisionHeight127

variable {R : Type} [Lean.Grind.CommRing R]

-- Norm multiplicativity for the two-coordinate product rotations.
theorem rotationNorm (a b c d : R) :
    (a*c-b*d)^2+(a*d+b*c)^2=(a^2+b^2)*(c^2+d^2) := by
  grind

-- A two-class square coefficient is twice their product.
theorem twoClassSquare (x y : R) :
    (x+y)^2=x^2+y^2+2*x*y := by grind

-- Four labels in an affine binary plane have three collision pairings.
-- If the sum of each paired coefficient is zero, every character norm
-- of the four-term vector sum has the same diagonal expression.
theorem fourCharacterNorm
    (a b c d ab ac ad bc bd cd : R)
    (h1 : ab+cd=0) (h2 : ac+bd=0) (h3 : ad+bc=0) :
    a+b+c+d+2*(ab+ac+ad+bc+bd+cd)=a+b+c+d ∧
    a+b+c+d+2*(-ab+ac-ad-bc+bd-cd)=a+b+c+d ∧
    a+b+c+d+2*(ab-ac-ad-bc-bd+cd)=a+b+c+d ∧
    a+b+c+d+2*(-ab-ac+ad+bc-bd-cd)=a+b+c+d := by
  grind

-- Relative norm of the integral element au+v sqrt(-ab).
theorem relativeNorm (a b u v N r : R)
    (hr : r^2= -a*b) (h : a*u^2+b*v^2=N) :
    (a*u+v*r)*(a*u-v*r)=a*N := by grind

-- Weighted component norm under orthogonal rank-two plus singleton split.
theorem rankTwoPlusOne (a b c d e f g h i : R)
    (h1 : a*g+b*h+c*i=0) (h2 : d*g+e*h+f*i=0) :
    (a+d+g)^2+(b+e+h)^2+(c+f+i)^2=
      (a+d)^2+(b+e)^2+(c+f)^2+g^2+h^2+i^2 := by grind

-- Exact arithmetic of the critical thresholds in the height and circle
-- concentration estimates.  Each equality is denominator-cleared.
theorem exponentThresholds :
    3*98=294 ∧ 294<295 ∧ 3*147=441 ∧
    3*147*295=295*441 ∧
    3*9<4*7 ∧ 3*35<4*27 ∧
    3*(27*9+3*7)=4*22*9 ∧
    3*(54*11+6*47-2*42)=4*11*54 ∧
    47*9<8*54 ∧ 47*9<10*54 := by decide

end CollisionHeight127

#print axioms CollisionHeight127.rotationNorm
#print axioms CollisionHeight127.twoClassSquare
#print axioms CollisionHeight127.fourCharacterNorm
#print axioms CollisionHeight127.relativeNorm
#print axioms CollisionHeight127.rankTwoPlusOne
#print axioms CollisionHeight127.exponentThresholds
