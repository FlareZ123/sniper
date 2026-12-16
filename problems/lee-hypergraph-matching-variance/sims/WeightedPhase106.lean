import Std

/-! Finite integer certificate for the weighted bipartite phase envelope.
The real log-series remainder and entropy monotonicity are proved separately.
No external axioms or floating point computations are used below. -/
namespace WeightedPhase106
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def scale : Nat := 1000000000000
def grid : Nat := 25600
def ceilDiv (n d : Nat) : Nat := (n+d-1)/d

def unitLogUpper (p q : Nat) : Nat :=
  let a := p-q
  let b := p+q
  (List.range 12).foldl (fun t i =>
    let j := 2*i+1
    t + ceilDiv (2*scale*a^j) (j*b^j)) 0 +
  ceilDiv (2*scale*a^25*b^2) (25*b^25*(b^2-a^2))

def unitLogLower (p q : Nat) : Nat :=
  let a := p-q
  let b := p+q
  (List.range 12).foldl (fun t i =>
    let j := 2*i+1
    t + (2*scale*a^j)/(j*b^j)) 0

def logUpper : Nat → Nat → Nat → Nat
  | 0, p, q => unitLogUpper p q
  | n+1, p, q => if p ≤ 2*q then unitLogUpper p q
    else unitLogUpper 2 1 + logUpper n p (2*q)

def entropyUpper (a : Nat) : Nat :=
  if a = 0 ∨ a = grid then 0 else
    ceilDiv (a*logUpper 16 grid a + (grid-a)*logUpper 16 grid (grid-a)) grid

def minorityUpper (a : Nat) : Nat :=
  let den := 10000*(7*grid)^14
  let num := den + 5001*(7*grid-4*a)^14
  ceilDiv (7*unitLogUpper num den) 4

def envelopeUpper (a b : Nat) : Nat :=
  entropyUpper (min (max (grid/2) a) b) + minorityUpper a

def checkCover (bound : Nat) : List Nat → Bool
  | [] => false
  | [_] => true
  | a::b::cs => a < b && b ≤ grid && envelopeUpper a b < bound && checkCover bound (b::cs)

def badPoints : List Nat := [1792,1823,1854,1885,1916,1978,2040,2102,2164,2288,2412,2536,2660,2784,3032,3280,3528,3776,4272,4768,5264,5760,6256,6752,7248,7744,8240,8736,8984,9232,9356,9480,9542,9604,9666,9697,9728]
def allPoints : List Nat := [1792,1885,1978,2164,2350,2536,2908,3280,3652,4024,4768,5512,6256,7000,7744,8488,9232,9976,10348,10720,11092,11464,11836,12208,13696,25600]

theorem badCertificate : badPoints.head? = some 1792 ∧ badPoints.getLast? = some 9728 ∧ checkCover 692700000000 badPoints = true := by decide
theorem allCertificate : allPoints.head? = some 1792 ∧ allPoints.getLast? = some 25600 ∧ checkCover 705000000000 allPoints = true := by decide
theorem logTwoMargin : 693100000000 < unitLogLower 2 1 := by decide
theorem activeMargin : 4*709000000000 < 7*unitLogLower 3 2 := by decide
theorem slopeGap : (19:Nat)*600*100*24 - 7*600*50*24 - 7*600*50*100 = 11*50*100*24 := by decide
theorem totalVarianceIdentity (a b ma mb qa qb : Int) :
  a*b*((a+b)*(qa+qb)-(ma+mb)^2) =
  (a+b)*b*(a*qa-ma^2)+(a+b)*a*(b*qb-mb^2)+(b*ma-a*mb)^2 := by grind

#print axioms badCertificate
#print axioms allCertificate
#print axioms logTwoMargin
#print axioms activeMargin
#print axioms slopeGap
#print axioms totalVarianceIdentity
end WeightedPhase106
