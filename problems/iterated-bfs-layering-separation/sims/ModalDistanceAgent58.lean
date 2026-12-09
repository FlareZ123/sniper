import Std

namespace ModalDistanceAgent58

-- All quantities are integer edge counts; use signed arithmetic to avoid truncation.
theorem common_predecessor_collision
    (X K near c z tauU tauV both commonDegree commonToTwo : Int)
    (hX : X = c + near + K)
    (hnear : tauU + tauV ≤ near + 2*c + z)
    (hK : both ≤ K + commonToTwo)
    (hcommon : commonToTwo + 2*c + 2*z ≤ commonDegree) :
    both + tauU + tauV + c + z ≤ X + commonDegree := by omega

theorem cancel_triangle_sum (sumX sumCommon sumTau sumBoth sumC sumZ : Int)
    (hcharge : sumBoth + sumTau + sumC + sumZ ≤ sumX + sumCommon)
    (hcancel : sumTau = sumCommon) : sumBoth + sumC + sumZ ≤ sumX := by omega

theorem two_sphere_charge (X D near c n1 n2 : Int)
    (hD : D = X + near + n1 + n2)
    (hX : c + near ≤ X) : D + c ≤ 2*X + n1 + n2 := by omega

theorem far_modal_budget (M low err prod Z T C D endpoint : Int)
    (hD : D = 2*prod - endpoint - T + C)
    (hnear : D ≤ 2*M + low + err)
    (hT : T ≤ M + C + Z)
    (hZ : Z ≤ M) : 2*prod ≤ 4*M + low + err + endpoint := by omega

theorem cubic_amgm_factor (t : Int) :
    2*(t+2)^3 - 27*t^2 = (t-4)^2*(2*t+1) := by grind

theorem cubic_amgm_nonnegative (t : Int) (ht : 0 ≤ t) :
    27*t^2 ≤ 2*(t+2)^3 := by
  have h : 0 ≤ (t-4)^2*(2*t+1) := by
    apply Int.mul_nonneg
    · exact Int.sq_nonneg (t-4)
    · omega
  rw [← cubic_amgm_factor] at h
  omega

theorem near_case_gap : (27 : Nat) * 4 < 125 := by decide

#print axioms common_predecessor_collision
#print axioms cancel_triangle_sum
#print axioms two_sphere_charge
#print axioms far_modal_budget
#print axioms cubic_amgm_factor
#print axioms cubic_amgm_nonnegative
#print axioms near_case_gap

end ModalDistanceAgent58
