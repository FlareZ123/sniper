import Std

/- Exact integer certificate for the rational sextic in the companion manuscript.
   All inequalities use Nat arithmetic. Analytic interpretation is separate. -/
namespace HurwitzSixCertificate

def A : Nat := 1048577
def Bn : Nat := 26203920484951
def Bd : Nat := 24990000
def Cn : Nat := 262039142399
def Cd : Nat := 1000000
def Q : Nat := 100000000000000
def al : Nat := 1677723520000183105422
def bh : Nat := 1677722079804169898140
def cl : Nat := 317716231965931852534
def rl : Nat := 25377577588286
def rh : Nat := 25377577588287

def positiveTerms (j : Nat) : Nat :=
  A * j^2 * 100 * Bd * Cd + Cn * 100^3 * Bd
def negativeTerms (j : Nat) : Nat :=
  j^3 * Bd * Cd + Bn * j * 100^2 * Cd

theorem inputSmallSign : positiveTerms 49 < negativeTerms 49 := by decide
theorem inputLargeSign : negativeTerms 51 < positiveTerms 51 := by decide
theorem rootBounds : 0 < rl ∧ rl < rh ∧ 2 * rh < Q := by decide

theorem rootLower :
  (rl * (Q - rl))^5 * (10000 : Nat)^6 < (2499 : Nat)^6 * Q^10 := by decide
theorem rootUpper :
  (2499 : Nat)^6 * Q^10 < (rh * (Q - rh))^5 * (10000 : Nat)^6 := by decide

theorem aLower : al^5 < A^6 * Q^5 := by decide
theorem bUpper : Bn^6 * Q^5 < bh^5 * Bd^6 := by decide
theorem cLower : cl^5 * Cd^6 < Cn^6 * Q^5 := by decide
theorem poweredWrongSign : rh^3 + bh*rh*Q < al*rl^2 + cl*Q^2 := by decide
theorem exponentBelowThreshold : 4 * (3 : Nat)^5 < 4^5 := by decide

#print axioms inputSmallSign
#print axioms inputLargeSign
#print axioms rootBounds
#print axioms rootLower
#print axioms rootUpper
#print axioms aLower
#print axioms bUpper
#print axioms cLower
#print axioms poweredWrongSign
#print axioms exponentBelowThreshold
end HurwitzSixCertificate
