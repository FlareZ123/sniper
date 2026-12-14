import Std

namespace NBCapLinearCutDensityAgent57

/- Scalar corollary of the variable-C electrical tail in the accompanying
   manuscript. C counts unordered essential eight-cut partitions, N=n-1.
   No graph-to-scalar reduction is formalized here. Rational identities use
   kernel decision; universal cleared-denominator inequalities use omega. -/

def aTarget : Rat := 1674427/8769900
def mTarget : Rat := -4172173/26309700
def leafStar : Rat := (559/630)^7
def cutProbability : Rat := (13/15)^7
def tailSlope : Rat := 8/15+leafStar/20-11/2160
def coefficientGap : Rat := 3*aTarget-tailSlope
def cutCost : Rat := cutProbability/20
def commonDenominator : Rat := 23029644204953782200000000

def alpha : Nat := 527270430083104357300673
def beta : Nat := 422884615169198028083328
def gamma : Nat := 104385814913906329217345
def offset2 : Nat := 16535785626123508269000000
def offset4 : Nat := 11548805001444531198000000
def offset6 : Nat := 17372962906313301882000000

theorem affineCoefficientIdentities :
    tailSlope=433202224859366478319/787796127833400000000 ∧
    commonDenominator*coefficientGap=(alpha:Rat) ∧
    commonDenominator*cutCost=(beta:Rat) ∧
    commonDenominator*(157/648-3*mTarget)=(offset2:Rat) ∧
    commonDenominator*(-9/20-6*mTarget)=(offset4:Rat) ∧
    commonDenominator*(-109/162-9*mTarget)=(offset6:Rat) ∧
    0<commonDenominator := by decide +kernel

theorem positiveLinearDensityGap :
    coefficientGap-cutCost=
      20877162982781265843469/4605928840990756440000000 ∧
    0<coefficientGap-cutCost ∧
    alpha=beta+gamma ∧
    0<gamma := by decide +kernel

theorem exactFirstThresholds :
    gamma*158<=offset2 ∧ offset2<gamma*159 ∧
    gamma*110<=offset4 ∧ offset4<gamma*111 ∧
    gamma*166<=offset6 ∧ offset6<gamma*167 ∧
    gamma*159-offset2=61558945187598076557855 ∧
    gamma*111-offset4=38020453999071345125295 ∧
    gamma*167-offset6=59468184309055097296615 := by decide +kernel

theorem degreeTwoLinearDensityTail (N C : Nat)
    (hN : 159<=N) (hC : C<=N) :
    beta*C+offset2<alpha*N := by
  unfold alpha beta offset2
  omega

theorem degreeFourLinearDensityTail (N C : Nat)
    (hN : 111<=N) (hC : C<=N) :
    beta*C+offset4<alpha*N := by
  unfold alpha beta offset4
  omega

theorem degreeSixLinearDensityTail (N C : Nat)
    (hN : 167<=N) (hC : C<=N) :
    beta*C+offset6<alpha*N := by
  unfold alpha beta offset6
  omega

theorem exactFirstMargins :
    (coefficientGap-cutCost)*159-(157/648-3*mTarget)=
      4103929679173205103857/1535309613663585480000000 ∧
    (coefficientGap-cutCost)*111-(-9/20-6*mTarget)=
      2534696933271423008353/1535309613663585480000000 ∧
    (coefficientGap-cutCost)*167-(-109/162-9*mTarget)=
      11893636861811019459323/4605928840990756440000000 := by decide +kernel

#print axioms affineCoefficientIdentities
#print axioms positiveLinearDensityGap
#print axioms exactFirstThresholds
#print axioms degreeTwoLinearDensityTail
#print axioms degreeFourLinearDensityTail
#print axioms degreeSixLinearDensityTail
#print axioms exactFirstMargins

end NBCapLinearCutDensityAgent57
