import Std
namespace Cap7Review

def F (m : Nat) : Nat := 1+(m+1)*(m+1)/4

def Q7 (c : Nat) : Nat :=
  1+(7-c%7)*(F (c/7)-1)+(c%7)*(F (c/7+1)-1)

theorem f_add2 (m : Nat) : F (m+2) = F m + m+2 := by
  unfold F
  have he : (m+2+1)*(m+2+1)=(m+1)*(m+1)+4*(m+2) := by
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  rw [he,Nat.add_mul_div_left _ _ (by decide : 0<4)]
  omega

theorem f_add14 (m : Nat) : F (m+14)=F m+7*m+56 := by
  unfold F
  have he : (m+14+1)*(m+14+1)=(m+1)*(m+1)+4*(7*m+56) := by
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega
  rw [he,Nat.add_mul_div_left _ _ (by decide : 0<4)]
  omega

theorem q7_add14 (c : Nat) : Q7 (c+14)=Q7 c+c+14 := by
  unfold Q7
  have hdiv : (c+14)/7=c/7+2 := by omega
  have hmod : (c+14)%7=c%7 := by omega
  rw [hdiv,hmod]
  have he : c/7+2+1=c/7+1+2 := by omega
  rw [he,f_add2,f_add2]
  have hF (a : Nat) : 1≤F a := by unfold F; omega
  have h1 : F (c/7)+(c/7)+2-1=F (c/7)-1+(c/7+2) := by
    have := hF (c/7); omega
  have h2 : F (c/7+1)+(c/7+1)+2-1=F (c/7+1)-1+(c/7+1+2) := by
    have := hF (c/7+1); omega
  rw [h1,h2]
  simp only [Nat.mul_add]
  have hr : c%7≤7 := by omega
  have he1 : (7-c%7)*(c/7+2) + c%7*(c/7+1+2)=c+14 := by
    simp only [Nat.mul_add,Nat.mul_sub_right_distrib,Nat.mul_one]
    have hb := Nat.div_add_mod c 7
    have hmul := Nat.mul_le_mul_right (c/7) hr
    omega
  simp only [Nat.mul_add] at he1
  omega

/- All 14 base cases are kernel-reduced and the periodic extension is
   unbounded. It exactly certifies the six-point adjacent-slice credit. -/
theorem adjacent_base : ∀ c : Fin 14, F (c.val+6) ≤ 7*Q7 c.val+6 := by decide

theorem adjacent_credit (c : Nat) : F (c+6) ≤ 7*Q7 c+6 := by
  induction c using Nat.strongRecOn with
  | ind c ih =>
    by_cases h : c<14
    · exact adjacent_base ⟨c,h⟩
    · have h' : c-14<c := by omega
      have hh := ih (c-14) h'
      have hc : c=(c-14)+14 := by omega
      rw [hc]
      have hf : c-14+14+6=(c-14+6)+14 := by omega
      rw [hf,f_add14,q7_add14]
      omega

#print axioms f_add2
#print axioms f_add14
#print axioms q7_add14
#print axioms adjacent_base
#print axioms adjacent_credit
end Cap7Review
