import Std

/- Scalar algebra used in the exact hinge and two-term perturbation theorem.
   No measure-theoretic or convexity formalization is claimed. -/
namespace SimplexHingeAgent18

-- Multiplying the normalized source/top-facet beta ratio by k*h.
theorem betaRatioNumerator (n k h R : Rat)
    (hr : R * (k*h) = n*(n+1)) :
    k * h * R = n*(n+1) := by grind

-- The exact moment formulas for largest and smaller facets.
theorem momentDifference (n P c a : Rat) :
    (c*(P-a)-n) - (c*(P-1)-n) = c*(1-a) := by grind

-- The radial change of barycentric group fractions is a contraction about the mean.
theorem contractionNumerator (z u t U m : Rat)
    (hz : z=t*u+(1-t)*m) :
    t*u*U+(1-t)*m = t*u*U+z-t*u := by grind

-- The primitive beta hinge coefficient identity after clearing denominators.
theorem betaSecondCoefficient (a b C : Rat) :
    C*a*(a+2)+C*a*(b-1) = C*a*(a+b+1) := by grind

-- Combining the top-facet and volume second coefficients.
theorem combineSecond (n k h B : Rat) :
    k*h*B*(n+1) + n*B*(n+1) = (n+1)*B*(h*k+n) := by grind

-- At the leading optimizer the affine and top-facet terms simplify.
theorem hOneCorrection (k K S A : Rat)
    (hs : S=2*k*K) (ha : A=S/2) :
    -k*K-S+A = -2*k*K := by grind

-- The p=1, n=k=2 example: v=D/4, K=D^2/32, second coefficient.
theorem triangleSecond (D : Rat) :
    ((D^2/32)*(D/4) + 2*(D/4)^3 + 2*2*(D^2/32)*(D/2))/2
      = 13*D^3/256 := by grind

-- For the anisotropic tetrahedral p=k=2, h=1 density on [0,1].
-- Integrating g(w)=A+B*w against 1,w gives the target moments.
theorem tetraDensity (b : Rat) :
    (4-6*b)+(12*b-6)/2=1 ∧
    (4-6*b)/2+(12*b-6)/3=b := by grind

theorem tetraObjective (b : Rat) :
    (4-6*b)^2+(4-6*b)*(12*b-6)+(12*b-6)^2/3 = 1+12*(b-1/2)^2 := by grind

theorem tetraJoin : (1:Rat)+12*(1/3-1/2)^2=4/(9*(1/3)) := by grind

#print axioms betaRatioNumerator
#print axioms momentDifference
#print axioms contractionNumerator
#print axioms betaSecondCoefficient
#print axioms combineSecond
#print axioms hOneCorrection
#print axioms triangleSecond
#print axioms tetraDensity
#print axioms tetraObjective
#print axioms tetraJoin
end SimplexHingeAgent18
