import Std

namespace Adjacent113

/-- The parity-sensitive modular invariant does not wrap in a half-period. -/
theorem narrowParity (h x y c z : Int) (hh : 0 < h)
    (hx : 0 ≤ x ∧ x < h) (hy : 0 ≤ y ∧ y < h)
    (he : x-y = h*(c+2*z)) : x=y ∧ c%2=0 := by
  have hd : h ∣ x-y := ⟨c+2*z, he⟩
  have hn : (x-y).natAbs < h.natAbs := by omega
  have hz : x-y = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd hn
  have hm : h*(c+2*z)=0 := by omega
  rcases Int.mul_eq_zero.mp hm with h0|h1
  · omega
  · omega

/-- An interior positive count in each private/carry row requires the next multiple. -/
theorem minimumBlock (r n c b : Int) (hr : 1 ≤ r)
    (hn : 0 ≤ n) (hc : 2 ≤ c) (hb : 1 ≤ b)
    (hrel : n = b+r*c) (hdiv : 2*r ∣ n) : 4*r ≤ n := by
  obtain ⟨t, ht⟩ := hdiv
  have hc' := Int.mul_le_mul_of_nonneg_left hc (by omega : 0 ≤ r)
  have ht' : 2 ≤ t := by
    by_cases h : 2 ≤ t
    · exact h
    · have ht1 : t ≤ 1 := by omega
      have hbnd := Int.mul_le_mul_of_nonneg_left ht1 (by omega : 0 ≤ 2*r)
      simp only [Int.mul_one, Int.mul_assoc] at hbnd ht
      omega
  have h := Int.mul_le_mul_of_nonneg_left ht' (by omega : 0 ≤ 2*r)
  have e : (2*r)*2=4*r := by omega
  omega

/-- Two interval endpoints with integral spacing force the exact minimum budget.
    a is the private count at the fourth hit, in the unscaled coordinates. -/
theorem exactBudget (P Q r a M : Int) (hr : 1 ≤ r) (hP : P=Q+1)
    (hbig : P>4*r) (ha : 1 ≤ a)
    (hM : M=2*P*a+(4*r+2)*Q)
    (hl : 2*P+8*r*Q+1 ≤ M) (hu : M ≤ 4*r*P+(4*r+2)*Q) :
    a=2*r ∧ M=4*r*P+(4*r+2)*Q := by
  have hp : 0 < P := by omega
  have hPR : P*r = Q*r+r := by rw [hP, Int.add_mul, Int.one_mul]
  have hM' : M=2*(P*a)+4*(Q*r)+2*Q := by
    rw [hM]
    simp only [Int.mul_add,Int.add_mul]
    ac_rfl
  have hl' : 2*P+8*(Q*r)+1 ≤ M := by
    have e : 8*r*Q = 8*(Q*r) := by ac_rfl
    omega
  have hu' : M ≤ 4*(P*r)+4*(Q*r)+2*Q := by
    have e1 : 4*r*P = 4*(P*r) := by ac_rfl
    have e2 : (4*r+2)*Q = 4*(Q*r)+2*Q := by
      rw [Int.add_mul]
      ac_rfl
    omega
  have ha2 : a ≤ 2*r := by
    by_cases h : a ≤ 2*r
    · exact h
    · have hb := Int.mul_lt_mul_of_pos_left (by omega : 2*r < a) hp
      have e : P*(2*r)=2*(P*r) := by ac_rfl
      omega
  have ha1 : 2*r ≤ a := by
    by_cases h : 2*r ≤ a
    · exact h
    · have hb := Int.mul_le_mul_of_nonneg_left (by omega : a ≤ 2*r-1) (by omega : 0≤P)
      have e : P*(2*r-1)=2*(P*r)-P := by
        rw [Int.mul_sub,Int.mul_one]
        congr 1 <;> ac_rfl
      omega
  have he : a=2*r := by omega
  subst a
  exact ⟨rfl, by rw [hM]; congr 1 <;> ac_rfl⟩

/-- A nonzero high class has two reduced representations; the lower envelope
    length from the second high arm is the sharp value used in the theorem. -/
theorem exactOnset (P Q r i j eps eta : Int)
    (hP : P=Q+1) (he : 0≤eps) (hh : 0≤eta)
    (hi : i=P-2+eps) (hj : j=Q-4*r+2+eta) :
    i+j+Q-2 = P+2*Q-4*r-2+eps+eta ∧
    P+2*Q-4*r-2 ≤ i+j+P-2 := by omega

#print axioms narrowParity
#print axioms minimumBlock
#print axioms exactBudget
#print axioms exactOnset

end Adjacent113
