import Std

/-! A kernel-checked endpoint/parity arithmetic bridge for prime-block
determinant pruning. This does not formalize the source matrix, primality
ranking, multiplicative-order theorem or determinant expansion. -/

theorem common_order_short_gap
    (p q d : Nat)
    (hpodd : p % 2 = 1) (hqodd : q % 2 = 1)
    (hpd : d ∣ p - 1) (hqd : d ∣ q - 1)
    (hqp : q ≤ p)
    (hshort : p - q < Nat.lcm 2 d) : p = q := by
  have heven : 2 ∣ p - q := by
    omega
  have hdiv : d ∣ p - q := by
    have h := Nat.dvd_sub hpd hqd
    have hsub : (p - 1) - (q - 1) = p - q := by omega
    simpa [hsub] using h
  have hlcm : Nat.lcm 2 d ∣ p - q := Nat.lcm_dvd heven hdiv
  by_cases heq : p = q
  · exact heq
  · have hpos : 0 < p - q := by omega
    have hlarge := Nat.le_of_dvd hpos hlcm
    omega

theorem endpoint_order_unique
    (L U p q d : Nat)
    (hLp : L ≤ p) (hLq : L ≤ q)
    (hpU : p ≤ U) (hqU : q ≤ U)
    (hpodd : p % 2 = 1) (hqodd : q % 2 = 1)
    (hpd : d ∣ p - 1) (hqd : d ∣ q - 1)
    (hmargin : max (p - L) (U - p) < Nat.lcm 2 d) : p = q := by
  rcases Nat.le_total q p with hqp | hpq
  · have hsmall : p - q < Nat.lcm 2 d := by
      have hleft := Nat.le_max_left (p - L) (U - p)
      omega
    exact common_order_short_gap p q d hpodd hqodd hpd hqd hqp hsmall
  · have hsmall : q - p < Nat.lcm 2 d := by
      have hright := Nat.le_max_right (p - L) (U - p)
      omega
    exact (common_order_short_gap q p d hqodd hpodd hqd hpd hpq hsmall).symm

#print axioms common_order_short_gap
#print axioms endpoint_order_unique
