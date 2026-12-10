import Std
open Lean.Grind Std
namespace ConicPolar25
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

section Field
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Compare the two mixed coefficients at the opposite-pair point U.
theorem pairEquality (p q x y : R) (hn : p+q ≠ 0)
    (h : 2*(p*x-q*y)=(p-q)*(x+y)) : x=y := by
  grind

-- Exact symmetric/antisymmetric coordinate change in an opposite pair.
theorem symmetricPairCube (h r : R) :
    (h+r)^3+(h-r)^3=2*h^3+6*h*r^2 := by grind

theorem symmetricPairPolar (h r b : R) :
    b*(h+r)^2+b*(h-r)^2=2*b*(h^2+r^2) := by grind

theorem pairedSumPolar (h r b d : R) :
    (b+d)*(h+r)^2+(b-d)*(h-r)^2=2*(b*(h^2+r^2)+2*d*h*r) := by grind

-- A zero pair is a radical direction of the cubic on its tangent hyperplane.
theorem cancellingPair (x y : R) (h : x+y=0) : x^3+y^3=0 /\ x^2-y^2=0 := by grind

-- The tangent-residual-line form in the complementary two-dimensional
-- quotient: h_b=0 gives the perpendicular direction, and a nonzero h_b
-- supplies an independent component of nonzero norm.
theorem tangentBinaryRank (A B C l : R) (hA : A ≠ 0) (hC : C ≠ 0)
    (hB : B=l*A) : A*(C+l^2*A)-B^2 ≠ 0 := by
  have he : A*(C+l^2*A)-B^2=A*C := by grind
  rw [he]
  grind

-- If the denominator were a square binary quadratic, its discriminant
-- would vanish. The proof uses a nonzero determinant of the Gram matrix.
theorem squareBinaryRankOne (c a b : R) : (c*a^2)*(c*b^2)-(c*a*b)^2=0 := by grind

-- Determinant square class of two hyperbolic planes and coordinate product.
theorem secantDeterminantSquare (a b : R) : (-(a*a))*(-(b*b))=(a*b)*(a*b) := by grind
theorem secantPairProduct (r z1 z2 z3 z4 : R) :
    -(r*(-r)*z1*z2*z3*z4)=r^2*(z1*z2*z3*z4) := by grind

-- Two distinct opposite sign vectors with the same coordinate squares
-- split into disjoint zero-cubic directions (coordinatewise identity).
theorem disjointCubes (p q : R) (h : p^2=q^2) :
    (p+q)*(p-q)=0 /\ (p+q)^3=4*(p^3+q^3) /\ (p-q)^3=4*(p^3-q^3) := by grind

end Field

-- Integer identity used for the residue-field obstruction. A paired first
-- block contributes nothing to the cubic divided by three modulo three.
theorem outerCube (h r s : Int) :
    (h+r)^3+(h-r)^3+(-h+s)^3+(-h-s)^3=6*h*(r^2-s^2) := by grind

theorem outerNorm (h r s : Int) :
    (h+r)^2+(h-r)^2+(-h+s)^2+(-h-s)^2=4*h^2+2*r^2+2*s^2 := by grind

theorem outerDifference (h r s : Int) :
    2*h*(r^2-s^2)-h*(4*h^2+2*r^2+2*s^2) = -4*h*(h^2+s^2) := by grind

-- The only possible h in the primitive mod-three equation is zero.
theorem outerResidueGate (h s : Int) (he : (h*(h^2+s^2))%3=0) : h%3=0 := by
  have hh : h%3=0 \/ h%3=1 \/ h%3=2 := by omega
  have hs : s%3=0 \/ s%3=1 \/ s%3=2 := by omega
  simp only [Int.mul_emod,Int.add_emod,Int.pow_succ,Int.pow_zero,Int.one_mul,Int.emod_emod] at he
  rcases hh with hh|hh|hh <;> rcases hs with hs|hs|hs <;> simp [hh,hs] at he ⊢

#print axioms pairEquality
#print axioms symmetricPairCube
#print axioms symmetricPairPolar
#print axioms pairedSumPolar
#print axioms cancellingPair
#print axioms tangentBinaryRank
#print axioms squareBinaryRankOne
#print axioms secantDeterminantSquare
#print axioms secantPairProduct
#print axioms disjointCubes
#print axioms outerCube
#print axioms outerNorm
#print axioms outerDifference
#print axioms outerResidueGate
end ConicPolar25
