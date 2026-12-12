import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace SigmaSparseExcess105

-- B = 52009/50000, A = 6399/3776.
-- C = A^2 (2/3)^4, D=(81/79)^2.
def bn : Nat := 52009
def bd : Nat := 50000
def an : Nat := 6399
def ad : Nat := 3776
def cn : Nat := an^2*2^4
def cd : Nat := ad^2*3^4
def dn : Nat := 81^2
def dd : Nat := 79^2

theorem isolate : 16*bn*an^3 ≤ 81*bd*ad^3 := by decide
theorem k33 : 25*bn^6 ≤ 441*bd^6 := by decide
theorem cSmall : cn < cd := by decide
theorem cDsmall : cn^2*dn^7 ≤ cd^2*dd^7 := by decide
theorem sparse28 : bn^28*an*2^4 > bd^28*ad*3^4 := by decide
theorem mean15 : bn^15*cn > bd^15*cd := by decide
theorem four27 : bn^27*an*2^4*dn > bd^27*ad*3^4*dd := by decide
theorem fourMean14 : bn^14*cn*dn > bd^14*cd*dd := by decide

#print axioms isolate
#print axioms k33
#print axioms cSmall
#print axioms cDsmall
#print axioms sparse28
#print axioms mean15
#print axioms four27
#print axioms fourMean14

end SigmaSparseExcess105
