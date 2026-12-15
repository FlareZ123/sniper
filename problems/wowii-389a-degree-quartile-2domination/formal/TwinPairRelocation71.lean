import TwinPairCapture71
open TwinPairCapture71

namespace TwinPairRelocation71

-- Both degree sequences decrease on every adjacent bin 7..30. The
-- scaled expression f(d)-2*w(d) represents f(D)-w(D) in the manuscript.
theorem weight_monotone : forall i : Fin 23, w (8+i.val) <= w (7+i.val) := by decide

theorem difference_monotone : forall i : Fin 23,
    f (8+i.val) + 2*w (7+i.val) <= f (7+i.val) + 2*w (8+i.val) := by decide

theorem relocation_price : 100*(f 7+2*w 30) <= 100*(f 30+2*w 7)+41*denom := by decide

theorem joint_budget (M J K : Nat) (h : 41*J+81*K <= 7*M) :
    893*M+41*J+81*K <= 900*M := by omega

#print axioms weight_monotone
#print axioms difference_monotone
#print axioms relocation_price
#print axioms joint_budget
end TwinPairRelocation71
