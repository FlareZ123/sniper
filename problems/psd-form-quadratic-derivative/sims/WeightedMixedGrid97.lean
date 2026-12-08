import Lean

namespace WeightedMixedGrid97

-- The manuscript handles real positivity, the ideal argument and cone duality.
-- Here the polynomial identities are checked without additional axioms.
def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def det4 (a b c d e f g h i j k l m n o p : Int) : Int :=
  a*det3 f g h j k l n o p-b*det3 e g h i k l m o p+
  c*det3 e f h i j l m n p-d*det3 e f g i j k m n o

-- Squarefree cubic map Jacobian, with rows indexed by omitted variables.
theorem jacobianDet (a b c d : Int) :
  det4 0 (c*d) (b*d) (b*c) (c*d) 0 (a*d) (a*c)
    (b*d) (a*d) 0 (a*b) (b*c) (a*c) (a*b) 0 = -3*(a*b*c*d)^2 := by
  grind [det4, det3]

-- Derivative of the three active entries of the i-th Jacobian column.
theorem columnJacobianDet (b c d : Int) :
  det3 0 d c d 0 b c b 0 = 2*b*c*d := by grind [det3]

-- Denominator-cleared formula for J(x)^(-T) * (1,1,1,1).
def normNumerator (s a : Int) : Int := a*(s-3*a)

theorem normalFirst (a b c d : Int) :
  c*d*normNumerator (a+b+c+d) b + b*d*normNumerator (a+b+c+d) c +
  b*c*normNumerator (a+b+c+d) d = 3*a*b*c*d := by
  grind [normNumerator]

theorem normalSecond (a b c d : Int) :
  c*d*normNumerator (a+b+c+d) a + a*d*normNumerator (a+b+c+d) c +
  a*c*normNumerator (a+b+c+d) d = 3*a*b*c*d := by
  grind [normNumerator]

theorem normalThird (a b c d : Int) :
  b*d*normNumerator (a+b+c+d) a + a*d*normNumerator (a+b+c+d) b +
  a*b*normNumerator (a+b+c+d) d = 3*a*b*c*d := by
  grind [normNumerator]

theorem normalFourth (a b c d : Int) :
  b*c*normNumerator (a+b+c+d) a + a*c*normNumerator (a+b+c+d) b +
  a*b*normNumerator (a+b+c+d) c = 3*a*b*c*d := by
  grind [normNumerator]

-- Euler identities J(x) x = 3 G(x), one for each omitted variable.
theorem eulerFirst (a b c d : Int) : c*d*b+b*d*c+b*c*d = 3*(b*c*d) := by grind
theorem eulerSecond (a b c d : Int) : c*d*a+a*d*c+a*c*d = 3*(a*c*d) := by grind
theorem eulerThird (a b c d : Int) : b*d*a+a*d*b+a*b*d = 3*(a*b*d) := by grind
theorem eulerFourth (a b c d : Int) : b*c*a+a*c*b+a*b*c = 3*(a*b*c) := by grind

-- Every node direction changes just one variable in each cubic block.
theorem affineCubic (a b c t : Int) : (a+t)*b*c = a*b*c+t*(b*c) := by grind

-- In the uniform block the Jacobian on the sum-zero subspace is -t^2 I.
theorem uniformTangent (t a b c d : Int) (h : a+b+c+d=0) :
  t^2*(b+c+d) = -(t^2*a) := by grind

-- For the quadratic Q along an affine cubic-map line, the leading coefficient
-- and first-order variation are the exact expressions used in the proof.
theorem quadraticAlong (A B C t u v : Int) :
  A*(u+t*v)^2+2*B*(u+t*v)+C =
  A*u^2+2*B*u+C+t*(2*A*u*v+2*B*v)+t^2*(A*v^2) := by grind
theorem thirdVariation (A B C a b u v t : Int) :
  A*(a+t*u)^2+2*B*(a+t*u)*(b+t*v)+C*(b+t*v)^2 =
  A*a^2+2*B*a*b+C*b^2+2*t*(A*a*u+B*(a*v+b*u)+C*b*v)+
  t^2*(A*u^2+2*B*u*v+C*v^2) := by grind

-- At the two explicit full-support nodes, compare normalized gradient normals:
-- (1,1,1,1;1,1,1,1) and (2,2,2,2;1,1,3,3).
-- For the first normal every numerator is 1. In the second the column
-- numerators are 5,5,-3,-3 with the same nonzero denominator 27.
theorem exampleNormals :
  normNumerator 4 1 = 1 ∧ normNumerator 8 2 = 4 ∧
  normNumerator 8 1 = 5 ∧ normNumerator 8 3 = -3 := by decide

theorem exampleIndependentRank :
  (1 : Int)*1 - 4*1 ≠ 0 := by decide

-- Symmetric matrices force all row coefficients to agree when the indicated
-- complementary product is nonzero (the common nonzero entry J_ik = J_ki).
theorem commonCoefficient (a b l m : Int) (ha : a ≠ 0) (hb : b ≠ 0)
    (h : l*(a*b)=m*(a*b)) : l=m := by
  exact Int.eq_of_mul_eq_mul_right (Int.mul_ne_zero ha hb) h

#print axioms jacobianDet
#print axioms columnJacobianDet
#print axioms normalFirst
#print axioms normalSecond
#print axioms normalThird
#print axioms normalFourth
#print axioms eulerFirst
#print axioms eulerSecond
#print axioms eulerThird
#print axioms eulerFourth
#print axioms affineCubic
#print axioms uniformTangent
#print axioms quadraticAlong
#print axioms thirdVariation
#print axioms exampleNormals
#print axioms exampleIndependentRank
#print axioms commonCoefficient

end WeightedMixedGrid97
