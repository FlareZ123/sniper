import Std

namespace CofactorBound22

theorem positive_odd_quotient
    (e V t : Int)
    (he : e >= 3)
    (heOdd : e % 2 = 1)
    (hVpos : V > 0)
    (hVeven : V % 2 = 0)
    (ht : t = 1 \/ t = -1)
    (hcong : e ∣ V - t) :
    ∃ m : Int, m > 0 ∧ m % 2 = 1 ∧ V = e * m + t := by
  rcases hcong with ⟨m, hm⟩
  have hEq : V = e * m + t := by omega
  have hVge2 : V >= 2 := by omega
  have hmpos : m > 0 := by
    by_cases hpos : m > 0
    · exact hpos
    · have hmle : m <= 0 := by omega
      have hprod : e * m <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hmle
      rcases ht with h | h <;> rw [h] at hEq <;> omega
  have htOdd : t % 2 = 1 := by
    rcases ht with h | h <;> omega
  have hsum : (e * m + t) % 2 = 0 := by simpa [hEq] using hVeven
  rw [Int.add_emod, Int.mul_emod, heOdd, htOdd] at hsum
  simp at hsum
  have hmrem_nonneg : 0 <= m % 2 := Int.emod_nonneg _ (by omega)
  have hmrem_lt : m % 2 < 2 := Int.emod_lt_of_pos _ (by omega)
  refine ⟨m, hmpos, ?_, hEq⟩
  omega

theorem V_lower_bound
    (e t m V : Int)
    (he : e >= 3)
    (hm : m > 0)
    (ht : t = 1 \/ t = -1)
    (hV : V = e * m + t) :
    e + t <= V := by
  have hmge : 1 <= m := by omega
  have ht_le1 : t <= 1 := by rcases ht with h | h <;> omega
  have hmul : e <= e * m := by
    have h := Int.mul_le_mul_of_nonneg_left hmge (by omega : 0 <= e)
    simpa using h
  omega

theorem W_parameterization
    (e r U V W t m : Int)
    (hU : U = 1 + e * r)
    (hdet : U * V - e * W = t)
    (hV : V = e * m + t) :
    W = U * m + t * r := by
  have hmul : e * W = e * (U * m + t * r) := by
    calc
      e * W = U * V - t := by omega
      _ = U * (e * m + t) - t := by rw [hV]
      _ = e * (U * m + t * r) := by
        rw [hU]
        simp [mul_add, add_mul, mul_assoc, mul_comm, mul_left_comm]
  have hz : e * (W - (U * m + t * r)) = 0 := by omega
  have hne : e ≠ 0 := by
    intro hz0
    rw [hz0] at hU
    omega
  rcases Int.mul_eq_zero.mp hz with h | h
  · omega
  · omega

theorem pointwise_bound
    (p q e U V t P T : Int)
    (hpq : 0 <= p * q)
    (hnum : p * q * V = e * P + t * U)
    (hmin1 : e + t <= V)
    (hmin2 : T <= V) :
    p * q * (e + t) <= e * P + t * U /\
    p * q * T <= e * P + t * U := by
  constructor
  · have h := Int.mul_le_mul_of_nonneg_left hmin1 hpq
    rw [hnum] at h
    exact h
  · have h := Int.mul_le_mul_of_nonneg_left hmin2 hpq
    rw [hnum] at h
    exact h

theorem plus_sign_bound
    (p q e U V P : Int)
    (hpq : 0 <= p * q)
    (hnum : p * q * V = e * P + U)
    (hmin : e + 1 <= V)
    (hU : U <= P) :
    p * q * (e + 1) <= e * P + P := by
  have h := Int.mul_le_mul_of_nonneg_left hmin hpq
  rw [hnum] at h
  omega

theorem minus_sign_bound
    (p q e U V P : Int)
    (hpq : 0 <= p * q)
    (hnum : p * q * V = e * P - U)
    (hmin : e - 1 <= V)
    (hU : 1 <= U) :
    p * q * (e - 1) <= e * P - 1 := by
  have h := Int.mul_le_mul_of_nonneg_left hmin hpq
  rw [hnum] at h
  omega

#print axioms positive_odd_quotient
#print axioms V_lower_bound
#print axioms W_parameterization
#print axioms pointwise_bound
#print axioms plus_sign_bound
#print axioms minus_sign_bound

end CofactorBound22
