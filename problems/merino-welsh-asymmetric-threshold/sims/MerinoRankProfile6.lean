import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option linter.unusedSimpArgs false

namespace MerinoRankProfile6

-- The intersection of the two h=2 bounds lies in the saturated interval.
theorem saturationPolynomial (v : Int) :
    v*(v+2)*(v+2)*(v+1)-2*(1+2*v)*(1+2*v) =
      (v-1)*(v*v*v+6*v*v+6*v+2) := by grind

-- The rank-balanced optimum differs strictly from the geometric mean
-- of the two orientations when the scaled tilt c is not 1.
theorem balancedPenalty (c : Int) :
    (1+2*c)*(c+2)-9*c = 2*(c-1)*(c-1) := by grind

-- Exceptional-family comparison after the Bernoulli lower bounds.
theorem exceptionIdentity (x y : Int) :
    x*y*(1+x)*(1+y)-(1+x*y)*(1+x*y) =
      x*y*(x+y-1)-1 := by grind

-- Exact self-dual threshold passes at a=2,b=49/20.
-- (ab)^3 > 81(a-1)(b-1).
theorem selfDualPass : 98^3 > 81*29*20^2 := by decide +kernel

-- In the construction the two parallel-double cores have equal corank.
theorem balancedSizes (l : Nat) :
    2*(25*l+(60*l-19*l)) = 72*l+60*l := by omega
theorem corankEquality (l : Nat) : 36*l-25*l=30*l-19*l := by omega

-- In any 2-sum, opposite sides of the one-half inclusion threshold give
-- at least half the product base count. Cleared integer denominators.
theorem glueOpposite (p q r s : Int) :
    2*(p*s+q*r)-(p+q)*(r+s) = (q-p)*(r-s) := by grind

-- Independent exact binomial coefficient recurrence; m and k are fixed
-- by the finite-field separating construction.
def choose (m k : Nat) : Nat := Id.run do
  let mut a := 1
  for j in [:k] do
    a := a*(m-j)/(j+1)
  return a

def finiteCheck : Bool :=
  let l := 150
  let B := choose (36*l) (25*l) * choose (30*l) (19*l)
  decide (256000*2^(8*l)*49^(102*l) < 49*20^(66*l)*29^(36*l)*B^2)

#eval finiteCheck

#print axioms saturationPolynomial
#print axioms balancedPenalty
#print axioms exceptionIdentity
#print axioms selfDualPass
#print axioms balancedSizes
#print axioms corankEquality
#print axioms glueOpposite

end MerinoRankProfile6
