import Std

namespace MarkedHalfCost36

/- v>=2N-T and q>=v-2+2r, with a clique on T vertices. -/
theorem generic_normal_count (N T q r : Nat)
    (cost : 2*N+2*r ≤ q+T+2)
    (clique : (T-1)*(T-2) ≤ 2*r) :
    2*N ≤ q+4 := by
  by_cases ht : T ≤ 2
  · omega
  · have h : 1 ≤ T-1 := by omega
    have hm := Nat.mul_le_mul_right (T-2) h
    simp only [Nat.one_mul] at hm
    omega

/- One extra reserved mark, joined to the T one-parity marks. -/
theorem reserved_one_joined (N T q r : Nat)
    (cost : 2*N+2*r ≤ q+T+1)
    (clique : T*(T-1) ≤ 2*r) :
    2*N ≤ q+2 := by
  by_cases ht : T=0
  · omega
  · have h : 1 ≤ T := by omega
    have hm := Nat.mul_le_mul_right (T-1) h
    simp only [Nat.one_mul] at hm
    omega

/- Two reserved root marks, retaining the clique on T normal marks. -/
theorem reserved_two (N T q r : Nat)
    (cost : 2*N+2*r ≤ q+T)
    (clique : (T-1)*(T-2) ≤ 2*r) :
    2*N ≤ q+2 := by
  by_cases ht : T ≤ 2
  · omega
  · have h : 1 ≤ T-1 := by omega
    have hm := Nat.mul_le_mul_right (T-2) h
    simp only [Nat.one_mul] at hm
    omega

/- Three reserved marks; the third joins all T one-parity marks. -/
theorem reserved_three_joined (N T q r : Nat)
    (cost : 2*N+2*r+1 ≤ q+T)
    (clique : T*(T-1) ≤ 2*r) :
    2*N ≤ q := by
  by_cases ht : T=0
  · omega
  · have h : 1 ≤ T := by omega
    have hm := Nat.mul_le_mul_right (T-1) h
    simp only [Nat.one_mul] at hm
    omega

theorem half_integer_counts (N E : Nat) :
    (2*N ≤ E+4 → N ≤ E/2+2) ∧
    (2*N ≤ E+2 → N ≤ E/2+1) ∧
    (2*N ≤ E → N ≤ E/2) := by omega

theorem positive_half_implies_three (E : Nat) (positive : 0<E) :
    E/2+4 ≤ E+3 := by omega

theorem half_rank_transfer (f rb rho S U p beta rm cost : Nat)
    (rankPayment : f+p+beta+rm+rb ≤ rho+S)
    (discarded : S ≤ U+p)
    (incidence : U ≤ beta+rm+cost/2+4) :
    f+rb ≤ rho+cost/2+4 := by omega

theorem mixed_half_remainder (fL fNonL rb rho cost E J : Nat)
    (selected : fL+rb ≤ rho+cost/2+4)
    (negative : rho+J+E ≤ fL+fNonL) :
    J+E+rb ≤ fNonL+cost/2+4 := by omega

end MarkedHalfCost36

#print axioms MarkedHalfCost36.generic_normal_count
#print axioms MarkedHalfCost36.reserved_one_joined
#print axioms MarkedHalfCost36.reserved_two
#print axioms MarkedHalfCost36.reserved_three_joined
#print axioms MarkedHalfCost36.half_integer_counts
#print axioms MarkedHalfCost36.positive_half_implies_three
#print axioms MarkedHalfCost36.half_rank_transfer
#print axioms MarkedHalfCost36.mixed_half_remainder
