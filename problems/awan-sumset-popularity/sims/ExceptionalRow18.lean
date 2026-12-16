import Std.Tactic
namespace ExceptionalRow18

-- Six times the cubic binomial, and six times its derivative.
def B6 (x : Int) : Int := (x+1)*(x+2)*(x+3)
def B6prime (x : Int) : Int := 3*x*x+12*x+11

theorem centeredDifference (x : Int) :
    B6 (x+1)-B6 (x-1)=2*B6prime x+2 := by
  unfold B6 B6prime
  grind

theorem negativeRoots : B6 (-1)=0 ∧ B6 (-2)=0 ∧ B6 (-3)=0 := by decide

-- Signed count of included inclusion-exclusion endpoints is at most 1.
theorem endpointBound (p q r s : Int)
    (hp : 0<=p ∧ p<=1) (hq : 0<=q ∧ q<=p)
    (hr : 0<=r ∧ r<=p) (hs : 0<=s ∧ s<=q ∧ s<=r) :
    p-q-r+s<=1 := by omega

-- Literal central first difference at least 1/2, minus correction C/6.
theorem derivativePositive (diff C : Int) (hd : 1<=diff) (hC : C<=1) :
    2<=3*diff-C := by omega

-- Competing bounds V^3+h and h^3/V.
theorem lowScale (v h : Int) (hv : 4*v<=3*h) : 12*v<=9*h := by omega
theorem highScale (v h : Int) (hv : 3*h<=4*v) : 4*(3*h-v)<=9*h := by omega

#print axioms centeredDifference
#print axioms negativeRoots
#print axioms endpointBound
#print axioms derivativePositive
#print axioms lowScale
#print axioms highScale
end ExceptionalRow18
