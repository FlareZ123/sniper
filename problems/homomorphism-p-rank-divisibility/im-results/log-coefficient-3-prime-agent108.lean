import Lean

/-- The squarefree pqr coefficient of log(1+S), expressed in terms
    of cyclic-subgroup counts c_d. -/
def lambda3 (cp cq cr cpq cpr cqr cpqr : Int) : Int :=
  cpqr - cp * cqr - cq * cpr - cr * cpq + 2 * cp * cq * cr

/-- Original orientation: the unique r-subgroup and the q-vector-space
    contribute c_r=1, c_q=L_(pf), c_pq=n_p L_f. -/
theorem lambda3_original (np Lpf Lf : Int) :
    lambda3 np Lpf 1 (np * Lf) 0 0 0 = np * (2 * Lpf - Lf) := by
  simp [lambda3]
  ring

/-- Ascending-order role swap: the unique q-subgroup and the r-vector-space
    contribute c_q=1, c_r=L_(pf), c_pr=n_p L_f. -/
theorem lambda3_ordered (np Lpf Lf : Int) :
    lambda3 np 1 Lpf 0 (np * Lf) 0 0 = np * (2 * Lpf - Lf) := by
  simp [lambda3]
  ring

#print axioms lambda3_original
#print axioms lambda3_ordered
