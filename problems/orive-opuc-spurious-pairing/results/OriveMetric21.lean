import Std

/-! Rational cores for the quartic metric-separation theorem. The actual
real-analytic implicit-chart and Hausdorff-covering proof is in the manuscript. -/
namespace OriveMetric21
set_option autoImplicit false

/-- At a real root away from zero, both phase directions cannot vanish.
The two complex summands are then real opposites, with squared moduli
reciprocal to the two node distances. This forces equal cosines. -/
theorem phaseTransverse (x c1 c2 u1 u2 v1 v2 : Rat)
    (hx : x ≠ 0) (hc : c1 ≠ c2) (hs : u1 + u2 = 0)
    (h1 : (x*x - 2*x*c1 + 1)*(u1*u1 + v1*v1) = 1)
    (h2 : (x*x - 2*x*c2 + 1)*(u2*u2 + v2*v2) = 1) :
    v1 ≠ 0 ∨ v2 ≠ 0 := by
  by_cases hv1 : v1 = 0
  · by_cases hv2 : v2 = 0
    · have hu : u2 = -u1 := by grind
      have hu0 : u1 ≠ 0 := by
        intro h
        rw [h,hv1] at h1
        grind
      have he : (2*x*(c2-c1))*(u1*u1) = 0 := by grind
      have hu2 : u1*u1 ≠ 0 := by grind
      grind
    · exact Or.inr hv2
  · exact Or.inl hv1

/-- Value of a real cubic at the midpoint of a conjugate or real pair. The
pair's half-gap squared e can have either sign. -/
theorem midpointValue (z x e a b : Rat) (h : z = x) :
    ((z-x)*(z-x)-e)*(a*z+b) = -e*(a*x+b) := by grind

/-- Derivative at that midpoint, after formal product-rule expansion. -/
theorem midpointDerivative (z x e a b : Rat) (h : z = x) :
    2*(z-x)*(a*z+b)+((z-x)*(z-x)-e)*a = -e*a := by grind

/-- Coefficient of z^2 identifies the quotient's constant term even when the
cubic leading coefficient vanishes. -/
theorem pairFactorExpansion (z x e a b : Rat) :
    ((z-x)*(z-x)-e)*(a*z+b) =
      a*z^3+(b-2*x*a)*z^2+((x*x-e)*a-2*x*b)*z+(x*x-e)*b := by grind

/-- Algebra for the single-root cluster's partner displacement. -/
theorem simpleCluster (t a r : Rat) : (t-a)-r = t-(a+r) := by grind

/-- At the origin, the derivative perturbation does not move any cluster. -/
theorem zeroCluster (p p' : Rat) : p-(0:Rat)*p' = p := by grind

/-- In a normalized cluster the prescribed displacement r cannot be an
actual partner in the exact double-root case. -/
theorem doubleClusterNoShift (r : Rat) (hr : r ≠ 0) :
    r*r-r*(2*r) ≠ 0 := by grind

/-- Area-cover scaling, for δ=L/M, on a chart: number O(M^4) and
square side O(M^-3), giving the dimension threshold 5/3. -/
theorem dimensionThreshold (s : Rat) (hs : 5/3 < s) : 4-3*s < -1 := by grind

/-- For gap δ=M^-α the exceptional exponent is summable exactly when
s>(3+2α)/(1+2α); cross-multiplied form avoids division. -/
theorem generalDimensionThreshold (a s : Rat)
    (h : 3+2*a < (1+2*a)*s) :
    2+2*a-(1+2*a)*s < -1 := by grind

/-- The isolated-root error exponent beats 1/M for α<1. -/
theorem rateImprovement (a : Rat) (ha : a < 1) : -2+a < -1 := by grind

/-- The two modulus equations for the explicitly constructed double root. -/
theorem interpolationEndpoints (u v c1 c2 r1 r2 : Rat)
    (h1 : u+v*c1 = r1) (h2 : u+v*c2 = r2) :
    (c1-c2)*(u+v) = (1-c2)*r1-(1-c1)*r2 ∧
    (c1-c2)*(u-v) = (1+c1)*r2-(1+c2)*r1 := by
  constructor <;> grind

/-- Reconstruct A,B from p=sqrt(U+V), q=sqrt(U−V). -/
theorem doubleRootReconstruct (p q a b u v : Rat)
    (hp : p*p = u+v) (hq : q*q = u-v)
    (ha : 2*a = p-q) (hb : 2*b = p+q) :
    a*a+b*b = u ∧ 2*a*b = v ∧ b*b-a*a = p*q := by
  constructor
  · grind
  constructor <;> grind

/-- Nonvanishing of the phase tangent determinant. -/
theorem phaseTangentDet (a b c1 c2 : Rat) :
    (a+b*c1)*(b+a*c2)-(a+b*c2)*(b+a*c1) =
      (c1-c2)*(b*b-a*a) := by grind

/-- A tangent direction preserving the double root must vanish. -/
theorem phaseTangentInjective (a b c1 c2 x y : Rat)
    (hc : c1 ≠ c2) (hab : b*b-a*a ≠ 0)
    (h1 : (a+b*c1)*x+(b+a*c1)*y = 0)
    (h2 : (a+b*c2)*x+(b+a*c2)*y = 0) : x = 0 ∧ y = 0 := by
  have hd : (c1-c2)*(b*b-a*a) ≠ 0 := by grind
  have hx : ((c1-c2)*(b*b-a*a))*x = 0 := by grind
  have hy : ((c1-c2)*(b*b-a*a))*y = 0 := by grind
  grind

/-- The derivative numerator of (1-c)/(1+r²−2rc)^2 is negative
on every node cosine when 6r<1+r², e.g. at r=1/10. -/
theorem globalSlopeNegative (r c : Rat) (hr : 0 < r) (hc : -1 <= c)
    (h : 6*r < 1+r*r) : -1-r*r+4*r-2*r*c < 0 := by
  have h0 := Rat.mul_nonneg (Rat.le_of_lt hr) (show 0 <= c+1 by grind)
  grind

theorem explicitCollisionRadius (c : Rat) (hc : -1 <= c) :
    -1-(1/10:Rat)*(1/10)+4*(1/10)-2*(1/10)*c < 0 := by
  exact globalSlopeNegative (1/10) c (by grind) hc (by grind)

/-- Norm squared of f'(a_i) at one of the conjugate-paired nodes. -/
theorem nodeDerivativeNorm (c s c1 c2 : Rat) (h : c*c+s*s=1) :
    (4*s*s)*(4*(c1-c2)^2)*(c*c+s*s) = 16*(1-c*c)*(c1-c2)^2 := by grind

end OriveMetric21

#print axioms OriveMetric21.phaseTransverse
#print axioms OriveMetric21.midpointValue
#print axioms OriveMetric21.midpointDerivative
#print axioms OriveMetric21.pairFactorExpansion
#print axioms OriveMetric21.simpleCluster
#print axioms OriveMetric21.zeroCluster
#print axioms OriveMetric21.doubleClusterNoShift
#print axioms OriveMetric21.dimensionThreshold
#print axioms OriveMetric21.generalDimensionThreshold
#print axioms OriveMetric21.rateImprovement
#print axioms OriveMetric21.interpolationEndpoints
#print axioms OriveMetric21.doubleRootReconstruct
#print axioms OriveMetric21.phaseTangentDet
#print axioms OriveMetric21.phaseTangentInjective
#print axioms OriveMetric21.globalSlopeNegative
#print axioms OriveMetric21.explicitCollisionRadius
#print axioms OriveMetric21.nodeDerivativeNorm
