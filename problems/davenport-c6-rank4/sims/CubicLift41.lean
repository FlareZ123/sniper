import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace CubicLift41
variable {R : Type} [CommRing R]

-- Exact centered double difference, before reduction mod 5.
theorem doubleDifference (x : R) :
    (x+2)^4-2*x^4+(x-2)^4=48*x^2+32 := by grind

-- Clearing denominators in the central difference of a polynomial in k.
theorem centeredLinear (a b c d k : R) :
    (a*(2*k+1)^3+b*(2*k+1)^2+c*(2*k+1)+d)-
    (a*(2*k-1)^3+b*(2*k-1)^2+c*(2*k-1)+d)=
    24*a*k^2+2*a+8*b*k+2*c := by grind

theorem factorFromTwoZeros (a b c d : R)
    (h1 : a+b+c+d=0) (h2 : -a+b-c+d=0) :
    2*(a+c)=0 ∧ 2*(b+d)=0 := by grind

-- The rank-two leading cubic has just two independent linear arguments.
theorem rankTwoShape (a b c d k s x y : R) :
    (x^2-1)*(a*k+b*s+c*x+d*y) =
      x^2*(a*k+b*s+c*x+d*y)-(a*k+b*s+c*x+d*y) := by grind

-- Reduced scalar checks for the F5 difference and parity support.
theorem scalarDifference : (List.range 5).all (fun x =>
    ((x+2)^4+3*x^4+(x+3)^4)%5 == 3*(x^2+4)%5) = true := by decide

theorem xSlice : (List.range 5).all (fun x => ((x^2+4)%5==0)==(x==1||x==4)) = true := by decide

def negCount (n : Nat) : Nat := n%2 + n/2%2 + n/4%2 + n/8%2 + n/16%2 + n/32%2

def halfSum (n : Nat) : Nat := ((6+15-2*negCount n)*3)%5

theorem evenSix : ((List.range 64).filter (fun n => negCount n%2==0)).all
    (fun n => ([1,2,3,4] : List Nat).contains (halfSum n)) = true := by decide

theorem oneDeletionCapacity (a b c d : Nat) (ha:a>=2) (hb:b>=3) (hc:c>=4) (hd:d>=5) :
    a-1>=1 ∧ b-1>=2 ∧ c-1>=3 ∧ d-1>=4 := by omega

#print axioms doubleDifference
#print axioms centeredLinear
#print axioms factorFromTwoZeros
#print axioms rankTwoShape
#print axioms scalarDifference
#print axioms xSlice
#print axioms evenSix
#print axioms oneDeletionCapacity
end CubicLift41
