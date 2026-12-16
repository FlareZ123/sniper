import Order4Scalar110
open Order4Scalar110
namespace Order4MultiplierScalar110
set_option maxHeartbeats 0
set_option maxRecDepth 200000
def d1 : Q := q 4 101 + q 1540 (250^2)
def d2 : Q := q 4 101 + q 3220 (250^2)
def d3 : Q := q 8 101 + q 6720 (250^2)
theorem bulk_margin :
  2*(d1+d3+d1*d3)+2*d2+d2^2 < q 72 100 ∧
  -- |tan arg(M/M0)| < 1/50: use repeated tangent addition with slope 1/10000.
  q 6 (250^2) < q 1 10000 ∧
  q 3 (2*101) < q 15 1000 ∧
  let a := q 1 10000
  let b := 2*a/(1-a*a)
  let c := (a+b)/(1-a*b)
  (c+q 15 1000)/(1-c*q 15 1000) < q 1 50 := by decide
-- After combining the reference sector slope 5/6 and multiplier correction
-- 1/50, its real part still exceeds 3/4 of its modulus.
theorem phase_margin :
  (q 5 6+q 1 50)/(1-q 5 6*q 1 50) < q 256 294 ∧
  q 3 4 ^ 2 * (1+q 256 295 ^ 2) < 1 ∧ q 72 100 < q 3 4 := by decide
-- Direct far-field margins via sector estimates. We use pi>3.14 and pi<22/7.
theorem far_margin :
  q (4*101+8) 101 / q 13 4 ^ 2 < q 2 5 ∧
  q (4*101+8) (101*20) < q 21 100 ∧
  q 18 (101^2) / q 13 4 ^ 2 + q 3 (2*101) < q 1 50 ∧
  -- tan(.04)>.04, so |arg H/S4|<.04 when its unit disk radius is .03
  q 3 100 / (1-q 3 100) < q 4 100 ∧
  -- lower bound atan(u/20) >= atan(169/320) > .4 (integral bound)
  q 169 320 / (1+q 169 320 ^ 2) > q 4 10 ∧
  -- far-field upper phase for u<=20: -pi/4+4*.4, and for u>=20: 4*.21
  q 22 14-q 4 10+q 1 50+q 4 100 < q 314 200 ∧
  4*q 2 5-q 314 400+q 1 50+q 4 100 < q 314 200 ∧
  4*q 21 100+q 1 50+q 4 100 < q 314 200 := by decide
#print axioms bulk_margin
#print axioms phase_margin
#print axioms far_margin
end Order4MultiplierScalar110
