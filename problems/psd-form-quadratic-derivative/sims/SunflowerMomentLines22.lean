import Std

/-! Rational/integer core of the common-separator moment-line threshold.
Real linear spaces, Gram gluing, Cauchy-Schwarz and equality geometry,
and the polynomial interpretation are proved in the companion manuscript. -/
namespace SunflowerMomentLines22

theorem pairDiag (a b : Rat) (h : a != 0) :
    a - b*b/(15*a) = (15*a*a-b*b)/(15*a) := by grind

theorem groupBudget (n H s : Rat) :
    n + 2*(H-s)*s+(H-s)*(H-s) = n+H*H-s*s := by grind

theorem groupRestriction (h s : Rat) : h*s+(1-h*s)=1 := by grind

theorem countBudget (n p : Rat) : n+(p-1)*(n-p) = p*(n-p+1) := by grind

theorem boundFromCounts (n p Hsq ss : Rat)
    (hp : 1 <= p) (hH : Hsq <= n-p+1) (hs : Hsq+p-1 <= ss) :
    n+p*Hsq-ss <= p*(n-p+1) := by
  have hm := Rat.mul_le_mul_of_nonneg_left hH (show 0 <= p-1 by grind)
  grind

def budget (p n : Nat) : Nat := p*(n-p+1)

def smallCases : List (Nat × Nat) := (List.range 8).flatMap fun n =>
  (List.range (n+1)).filterMap fun p => if p>0 then some (p,n) else none

theorem allSeven : (smallCases.all fun z => budget z.1 z.2 <= 16)=true := by decide +kernel

theorem onlyBoundarySeven :
    (smallCases.filter fun z => budget z.1 z.2 == 16) = [(4,7)] := by decide +kernel

def pCases : List Nat := (List.range 17).filter fun p => p>=2

theorem sharpIntegers : (pCases.all fun p =>
    let t := 16/p+1
    p*(t-1)<=16 && 16<p*t && budget p (p-1+t-1)<=16 && 16<budget p (p-1+t))=true := by decide +kernel

theorem pureMargin (m t p delta : Rat) :
    (48*(m-t)-(p-1)*delta)-24*(16+m-2*t)=24*(m-16)-(p-1)*delta := by grind

theorem outgoingMargin (t delta : Rat) : - (48*t-delta) - (-48*t)=delta := by grind

def eps : Rat := 1/1000000000000
def a : Rat := 1/100
def b (C e : Rat) : Rat := C/(24*(1+e)*a)
def pureCost (C e : Rat) : Rat := 360*(1+e)*a*a + 8*e*b C e*b C e

theorem cross516 : 48*(1+eps)*a*b 516 eps=1032 := by decide +kernel

theorem cross564 : 48*(1+eps)*a*b 564 eps=1128 := by decide +kernel

theorem margins516 : 0<12-3128*eps-15*(360*(1+eps)*a*a+24*eps*b 516 eps*b 516 eps) := by decide +kernel

theorem margins564 : 0<12-3048*eps-10*(360*(1+eps)*a*a+24*eps*b 564 eps*b 564 eps) := by decide +kernel

theorem sharedMargins : 0<6-2400*eps ∧ 0<6-2208*eps ∧ 0<6-2000*eps := by decide +kernel

theorem globalCancel (x y z : Rat) :
    (516*x*x-282*(y*y+z*z))+(516*y*y-282*(x*x+z*z))+
      (564*z*z-234*(x*x+y*y))=0 := by grind

#print axioms pairDiag
#print axioms groupBudget
#print axioms groupRestriction
#print axioms countBudget
#print axioms boundFromCounts
#print axioms allSeven
#print axioms onlyBoundarySeven
#print axioms sharpIntegers
#print axioms pureMargin
#print axioms outgoingMargin
#print axioms cross516
#print axioms cross564
#print axioms margins516
#print axioms margins564
#print axioms sharedMargins
#print axioms globalCancel
end SunflowerMomentLines22
