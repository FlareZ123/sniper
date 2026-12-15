import Std

namespace GapLocal22
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- All four signs share a single cleared-denominator discriminant.
theorem unified_discriminant (e r K s t a : Int)
    (gamma : Int) (hg : 2*gamma = t-s)
    (ha : a=(r*(1+2*e*K)+(t-s)*K)*(1+2*e*(K+1))+t) :
    let D := 2*e*r+t-s
    let Y := 1+2*e*K+e
    let z := e*D
    (D*Y-gamma)*(D*Y-gamma) = z*z+z*(2*a-s-t)+gamma*gamma := by
  dsimp
  grind

-- A quadratic in K is locally equivalent to a discriminant square.
theorem quadratic_expansion (r d delta K C : Int) :
    (r*(1+d*K)+delta*K)*(1+d*(K+1))-C =
    d*(r*d+delta)*K*K + (r*d+(r*d+delta)*(1+d))*K + (r*(1+d)-C) := by
  grind

theorem discriminant_expansion (r d delta C : Int) :
    (r*d+(r*d+delta)*(1+d))^2 - 4*d*(r*d+delta)*(r*(1+d)-C) =
    (r*d*d+delta*d+delta+2*C)^2 - 4*C*(C+delta) := by
  grind

theorem derivative_identity (r d delta K : Int) :
    2*d*(r*d+delta)*K + r*d+(r*d+delta)*(1+d) =
    (r*d+delta)*(1+d*(K+1))+d*(r*(1+d*K)+delta*K) := by
  grind

-- Special case r=-delta, C=r: d=1/2, K=1, P=3/2, Q=2.
-- Cleared-denominator identities used over odd prime fields.
theorem exceptional_simple (r delta d : Int) (_hr : delta = -r) (hd : 2*d=1) :
    (r*(1+d)+delta)*(1+2*d)=r ∧
    4*((r*d+delta)*(1+2*d)+d*(r*(1+d)+delta)) = -3*r := by
  grind

-- Finite witness existence over the small fields, including a nonzero
-- exponent residue and a simple root in K. Signs are represented mod p.
def good (p r A t E K : Nat) : Bool :=
  let delta := (2*t)%p
  let d := (2*E)%p
  let P := (1+d*K)%p
  let Q := (P+d)%p
  let n := (r*P+delta*K)%p
  P != 0 && Q != 0 && (n*Q+t)%p == A &&
    ((r*d+delta)*Q+d*n)%p != 0

def localOK (p : Nat) : Bool :=
  (List.range p).all fun r =>
    (List.range (p-1)).all fun a =>
      [1,p-1].all fun t =>
        (List.range (p-1)).any fun e =>
          (List.range p).any fun k => good p r (a+1) t (e+1) k

theorem local5 : localOK 5 = true := by decide
theorem local7 : localOK 7 = true := by decide
theorem local11 : localOK 11 = true := by decide
theorem local13 : localOK 13 = true := by decide
theorem local17 : localOK 17 = true := by decide
theorem local19 : localOK 19 = true := by decide
theorem local23 : localOK 23 = true := by decide

-- Wheel classes and nonsingularity at 3, with t=1 or 23 mod 24.
def chiPositive (x : Nat) : Bool := x % 8 == 1 || x % 8 == 7

def wheelGood (e r t k : Nat) : Bool :=
  let h := 2*e
  let P := (1+h*k)%24
  let Q := (P+h)%24
  e%2 == 1 && e%3 != 0 && r%2 == 1 &&
  Nat.gcd P 24 == 1 && Nat.gcd Q 24 == 1 &&
  chiPositive P == (t==23 || k%2==0) &&
  chiPositive Q == (t==1 || k%2==1) &&
  ((r*P+2*t*k)*Q+t)%24 == 8

def wheelExists (r t : Nat) : Bool :=
  (List.range 24).any fun e => (List.range 24).any fun k => wheelGood e r t k

theorem wheel_classes :
  ((List.range 12).all fun j => [1,23].all fun t =>
    wheelExists (2*j+1) t == ([3,9,11,17].contains (2*j+1))) = true := by decide

def wheelSimple3 (e r t k : Nat) : Bool :=
  if wheelGood e r t k then
    let h := 2*e
    let P := 1+h*k
    let Q := P+h
    let n := r*P+2*t*k
    ((r*h+2*t)*Q+h*n)%3 != 0
  else true

theorem wheel_simple3 :
  ((List.range 24).all fun e => (List.range 12).all fun j =>
    [1,23].all fun t => (List.range 24).all fun k => wheelSimple3 e (2*j+1) t k) = true := by decide

#print axioms unified_discriminant
#print axioms quadratic_expansion
#print axioms discriminant_expansion
#print axioms derivative_identity
#print axioms exceptional_simple
#print axioms local5
#print axioms local7
#print axioms local11
#print axioms local13
#print axioms local17
#print axioms local19
#print axioms local23
#print axioms wheel_classes
#print axioms wheel_simple3
end GapLocal22
