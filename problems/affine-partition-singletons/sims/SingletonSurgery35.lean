import Std

namespace SingletonSurgery35

/-- Affine plane counting for the fixed-collineation surgery obstruction. -/
theorem surgeryGap (q a b s H : Int)
    (hq : 3 ≤ q) (hb : 1 ≤ b) (ha : a ≤ q-1)
    (hs : (a+b)*q-a*b ≤ s)
    (hH : q*s - q*((q-1)*a+b) ≤ H) :
    q*(q-1) ≤ H := by
  have h₀ : 0 ≤ (b-1)*(q-1-a) := Int.mul_nonneg (by omega) (by omega)
  have h₁ : 0 ≤ q*((b-1)*(q-1-a)) := Int.mul_nonneg (by omega) h₀
  have h₂ := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ q by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_one,
    Int.one_mul] at h₁ h₂ hH ⊢
  simp only [Int.mul_comm] at h₁ h₂ hH ⊢
  omega

/-- At equality the two family sizes are constrained. -/
theorem equalitySizes (q a b s H : Int)
    (hq : 3 ≤ q) (hb : 1 ≤ b) (ha : a ≤ q-1)
    (hs : (a+b)*q-a*b ≤ s)
    (hH : q*s - q*((q-1)*a+b) ≤ H)
    (heq : H = q*(q-1)) : b=1 ∨ a=q-1 := by
  by_cases hb0 : b=1
  · exact Or.inl hb0
  by_cases ha0 : a=q-1
  · exact Or.inr ha0
  exfalso
  have hb' : 0 < b-1 := by omega
  have ha' : 0 < q-1-a := by omega
  have h₀ : 0 < (b-1)*(q-1-a) := Int.mul_pos hb' ha'
  have h₁ : 0 < q*((b-1)*(q-1-a)) := Int.mul_pos (by omega) h₀
  have h₂ := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ q by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_one,
    Int.one_mul] at h₁ h₂ hH heq
  simp only [Int.mul_comm] at h₁ h₂ hH heq
  omega

/-- Boundary direction budget for q=2m and no projection collisions. -/
theorem boundaryBudget (m e T N D : Int) (hm : 2 ≤ m)
    (he : m*e ≤ m*(m-1)) (hT : T=m+(2*m+1)*e)
    (hN : N=2*(m*m)) (hD : D=4*(m*m)+2*m+1) :
    e ≤ m-1 ∧ T ≤ N-1 ∧ T+(N-1)+(2*m+3) ≤ D := by
  have hle : e ≤ m-1 := by
    by_cases h : e ≤ m-1
    · exact h
    exfalso
    have hpos : 0 < m*(e-(m-1)) := Int.mul_pos (by omega) (by omega)
    simp only [Int.mul_sub, Int.mul_one] at hpos he
    omega
  simp only [Int.add_mul, Int.mul_assoc, Int.one_mul] at hT
  simp only [Int.mul_sub, Int.mul_one] at he
  omega

#print axioms surgeryGap
#print axioms equalitySizes
#print axioms boundaryBudget
end SingletonSurgery35
