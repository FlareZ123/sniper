import Std

namespace IntervalCone

theorem divStepThreshold (K q j r r0 tau : Nat)
    (hr : r > 0) (hj : j ≤ tau) (h : r ≤ r0) :
    K*q ≥ j+1+(tau-j) ↔ K*q ≥ tau+1 := by omega

theorem divStepThresholdZero (K q j tau : Nat)
    (hj : j ≤ tau) : K*q ≥ j+(tau-j) ↔ K*q ≥ tau := by omega

theorem divStepThresholdHigh (K q j tau : Nat)
    (hj : j < tau) : K*q ≥ j+1+(tau-j-1) ↔ K*q ≥ tau := by omega

theorem residueNoCarry (k rj rh rOther : Nat)
    (hk : k > 0) (hj : rj < k) (hh : rh < k) (ho : rOther < k)
    (h : rj+rOther = rh ∨ rj+rOther = rh+k) :
    rj+rOther = rh ↔ rj ≤ rh := by omega

theorem splitBudget (B C1 C2 m : Nat) (hb : B < m)
    (h : B ≤ C1+C2) : ∃ B1 B2 : Nat,
    B1+B2=B ∧ B1≤C1 ∧ B2≤C2 ∧ B1<m ∧ B2<m := by
  refine ⟨min B C1, B-min B C1, ?_⟩
  omega

theorem heightAllocation (Q K V h : Nat)
    (hlo : Q+1 ≤ h-1) (hhi : h-1+V ≤ K*Q) :
    V+Q+1 ≤ K*Q := by omega

theorem finiteSplitBound (d A A1 A2 h1 h2 : Nat)
    (h1b : d*h1 ≤ A1) (h2b : d*h2 ≤ A2) (ha : A1+A2 ≤ A) :
    d*(h1+h2) ≤ A := by
  rw [Nat.mul_add]
  omega

theorem lightCount (m L B c J : Nat) (hL : m < 2*L) (hb : B < m)
    (h : L*J ≤ B + m*c) : J ≤ (if B ≥ L then 1 else 0)+2*c := by
  by_cases hbl : B ≥ L
  · simp [hbl]
    by_cases hj : J ≤ 1+2*c
    · exact hj
    · have hJ : 2+2*c ≤ J := by omega
      have hMul := Nat.mul_le_mul_left L hJ
      rw [Nat.mul_add, Nat.mul_left_comm L 2 c] at hMul
      have hm := Nat.mul_le_mul_right c (Nat.le_of_lt hL)
      rw [Nat.mul_assoc] at hm
      have hm' : m*c ≤ 2*(L*c) := hm
      omega
  · simp [hbl]
    by_cases hj : J ≤ 2*c
    · exact hj
    · have hJ : 1+2*c ≤ J := by omega
      have hMul := Nat.mul_le_mul_left L hJ
      rw [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm L 2 c] at hMul
      have hm := Nat.mul_le_mul_right c (Nat.le_of_lt hL)
      rw [Nat.mul_assoc] at hm
      have hm' : m*c ≤ 2*(L*c) := hm
      omega

end IntervalCone

#print axioms IntervalCone.divStepThreshold
#print axioms IntervalCone.divStepThresholdZero
#print axioms IntervalCone.divStepThresholdHigh
#print axioms IntervalCone.residueNoCarry
#print axioms IntervalCone.splitBudget
#print axioms IntervalCone.heightAllocation
#print axioms IntervalCone.finiteSplitBound
#print axioms IntervalCone.lightCount
