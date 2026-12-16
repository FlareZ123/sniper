import Std

namespace PolymatroidPerturbation
set_option exponentiation.threshold 2000

-- The correction polynomial for adding one element to a three-element
-- parallel class in the base-polytope model, with total 1165 elements.
-- Coefficients C(4,j) C(1160,j-1), j=1,2,3,4.
def delta1 : Nat := 4
def delta2 : Nat := 6 * 1160
def delta3 : Nat := 4 * (1160 * 1159 / 2)
def delta4 : Nat := 1160 * 1159 * 1158 / 6

def d : Nat := 564
def p : Nat := 481
def q : Nat := d*d

-- The unnormalized absolute correction (no alternating signs), evaluated
-- at x=481, and multiplied by q^d.  The r-th derivative with respect to
-- x supplies falling-factorial factors.  The normalization by the positive
-- leading binomial coefficient can only decrease this upper bound.
def scaledCorrection (r : Nat) : Nat :=
  let term (j c : Nat) :=
    let k := d-j
    let fall := if r = 0 then 1 else if r = 1 then k else k*(k-1)
    c*fall*p^(k-r)*q^j
  term 1 delta1 + term 2 delta2 + term 3 delta3 + term 4 delta4

-- q^d is the common denominator for all three derivatives.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem correction_value_bound : scaledCorrection 0 * 10^13 < q^d := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem correction_first_bound : scaledCorrection 1 * 10^13 < q^d := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem correction_second_bound : scaledCorrection 2 * 10^13 < q^d := by decide

-- After subtracting/adding 0.1 in units 10^(-12), Fu's strict
-- bounds (3,5,10) become (2.9,5.1,9.9). Cross-multiply by 100.
theorem finite_margin : (51 : Nat)^2 < 29*99 := by decide

-- The infinite-family limiting strict bounds (60,21,8) in units 10^-10.
theorem limiting_margin : (21 : Nat)^2 < 60*8 := by decide

#print axioms correction_value_bound
#print axioms correction_first_bound
#print axioms correction_second_bound
#print axioms finite_margin
#print axioms limiting_margin
end PolymatroidPerturbation
