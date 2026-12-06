import Std
namespace TwoPlaneArithmetic83

-- Algebraic form of the direction-variance identity, with q = p*m
-- and a the smallest line count in a nonconstant direction.
-- The analytic geometric proof gives precisely the hypothesis eqn.
theorem classify (p m a s : Int) (hp : 2 ≤ p) (hm : 0 < m)
    (ha : 0 ≤ a) (ham : a < m) (hs : 0 ≤ s)
    (eqn : (s-3)*(p*p-1)*(m*m) = 12*a*(m-a)) :
    (s=3 ∧ a=0) ∨ (p=2 ∧ s=4 ∧ 2*a=m) := by
  have hpp : 4 ≤ p*p := Int.mul_self_le_mul_self (by decide : (0:Int) ≤ 2) hp
  have hmm : 0 < m*m := Int.mul_pos hm hm
  have hcoef : 0 < (p*p-1)*(m*m) := Int.mul_pos (by omega) hmm
  have hr : 0 ≤ 12*a*(m-a) := Int.mul_nonneg (Int.mul_nonneg (by decide) ha) (by omega)
  have heq' : (s-3)*((p*p-1)*(m*m)) = 12*a*(m-a) := by simpa [Int.mul_assoc] using eqn
  have h3 : 3 ≤ s := by
    by_cases h : 3 ≤ s
    · exact h
    · have hh := Int.mul_neg_of_neg_of_pos (by omega : s-3 < 0) hcoef
      omega
  have hsq : 0 ≤ (m-2*a)*(m-2*a) := by
    by_cases h : 0 ≤ m-2*a
    · exact Int.mul_nonneg h h
    · have h' : 0 ≤ -(m-2*a) := by omega
      have hh := Int.mul_nonneg h' h'
      have ee : -(m-2*a) * -(m-2*a) = (m-2*a)*(m-2*a) := by grind
      rwa [ee] at hh
  have expand : 3*((m-2*a)*(m-2*a)) = 3*m*m-12*a*(m-a) := by grind
  have h4 : 12*a*(m-a) ≤ 3*m*m := by
    have hh := Int.mul_nonneg (by decide : (0:Int) ≤ 3) hsq
    omega
  have hbound : 3*(m*m) ≤ (p*p-1)*(m*m) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have hsmall : (s-3)*((p*p-1)*(m*m)) ≤ (p*p-1)*(m*m) := by
    rw [heq']
    exact Int.le_trans (by simpa [Int.mul_assoc] using h4) hbound
  have hs4' : s-3 ≤ 1 := Int.le_of_mul_le_mul_right (by simpa using hsmall) hcoef
  have hs4 : s ≤ 4 := by omega
  by_cases he : s=3
  · left
    refine ⟨he, ?_⟩
    have hz : 12*a*(m-a) = 0 := by rw [he] at eqn; simpa using eqn.symm
    rcases Int.mul_eq_zero.mp hz with h | h
    · rcases Int.mul_eq_zero.mp h with h | h
      · omega
      · exact h
    · omega
  · right
    have he4 : s=4 := by omega
    have hcmp : (p*p-1)*(m*m) ≤ 3*(m*m) := by
      rw [he4] at heq'
      simp at heq'
      exact Int.le_trans (Int.le_of_eq heq') (by simpa [Int.mul_assoc] using h4)
    have hpp4 : p*p-1 ≤ 3 := Int.le_of_mul_le_mul_right hcmp hmm
    have hp2 : p=2 := by
      by_cases h : p = 2
      · exact h
      · have hh := Int.mul_self_lt_mul_self (by decide : (0:Int) ≤ 2) (by omega : 2 < p)
        omega
    have hprod : 12*a*(m-a) = 3*m*m := by
      rw [he4,hp2] at eqn
      change 3 * (m*m) = 12*a*(m-a) at eqn
      simpa [Int.mul_assoc] using eqn.symm
    have heq : (m-2*a)*(m-2*a)=0 := by omega
    have hz : m-2*a=0 := by rcases Int.mul_eq_zero.mp heq with h | h <;> exact h
    exact ⟨hp2,he4,by omega⟩

#print axioms classify
end TwoPlaneArithmetic83
