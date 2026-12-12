import Std
namespace ZigzagSublinear12

-- The central-factorial odd difference.
theorem oddCentral (y m : Int) :
    y*y + (2*m)*(2*m) - (2*m)*(2*m+1) = y*y-2*m := by grind

-- The strict interior normalized-ratio inequality after square-root comparison.
theorem interiorGap (x y : Int) :
    y-(2*x-x*x) = (1-x)*(1-x)-(1-y) := by grind

-- Adjacent coefficients of the endpoint alternating sum telescope.
theorem indexFactor (d i k : Int) :
    d-(i-k)+1 = d-i+k+1 := by omega

-- The adjacent binomial ratio used in the high-deficit tail bound.
theorem deficitFactor (d i k : Int) :
    (d-2*k)-(i-1) = (d-i+1)-2*k := by omega

-- Classical covariance identity for two independent copies (algebraic integrand).
theorem covariancePair (x y f g : Int) :
    (x-y)*(f-g) = x*f+y*g-x*g-y*f := by grind

#print axioms oddCentral
#print axioms interiorGap
#print axioms indexFactor
#print axioms deficitFactor
#print axioms covariancePair
end ZigzagSublinear12
