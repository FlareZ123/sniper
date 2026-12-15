import Lean

namespace ComplementaryKinkCaps15

/-- The central row contribution in the sum of the two complementary kink
    caps is exactly the square difference across the skipped row. -/
theorem central_kink_cap_cancellation
    (qprev q qnext c : Int) (hc : c = q-qnext) :
    q*q-qprev*qprev-q*c-c*q+c*c = qnext*qnext-qprev*qprev := by
  have hqc : q-c=qnext := by omega
  have hsq : (q-c)*(q-c) = q*q-q*c-c*q+c*c := by
    calc
      (q-c)*(q-c) = q*(q-c)-c*(q-c) := by rw [Int.sub_mul]
      _ = (q*q-q*c)-(c*q-c*c) := by rw [Int.mul_sub, Int.mul_sub]
      _ = q*q-q*c-c*q+c*c := by omega
  rw [hqc] at hsq
  omega

/-- The seam terms in the two kink caps cancel to the adjacent-row square
    difference. This is the local V-G-V connector identity. -/
theorem kink_pair_middle_term
    (qprev q qnext c X : Int) (hc : c = q-qnext) :
    (q*X-q*c+X*q-c*q) + (q*q-qprev*qprev-q*X-X*q+c*c)
      = qnext*qnext-qprev*qprev := by
  have h := central_kink_cap_cancellation qprev q qnext c hc
  have hcomm : c*q=q*c := Int.mul_comm c q
  omega

end ComplementaryKinkCaps15
